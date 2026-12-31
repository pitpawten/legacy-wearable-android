package com.legacywearable.logexport;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.Toast;

import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * About-screen support log bundle: LongLife dumpstate files, GearLog / SAP file logs,
 * optional non-destructive logcat snapshot. Does not call logcat -c.
 */
public final class LwLogExport {
    private static final String TAG = "LwLogExport";
    private static final String FILE_PROVIDER_AUTH = "com.legacywearable.gearoplugin.fileprovider";
    private static final int BTN_PERMISSION_ID = 0x7f0901dc;

    private static volatile boolean exportRunning;

    private LwLogExport() {}

    public static void attachAboutButton(Fragment fragment, View root) {
        if (fragment == null || root == null) {
            return;
        }
        View anchor = root.findViewById(BTN_PERMISSION_ID);
        if (!(anchor instanceof Button)) {
            return;
        }
        ViewGroup parent = (ViewGroup) anchor.getParent();
        if (parent == null) {
            return;
        }
        Context ctx = fragment.requireContext();
        Button btn = new Button(ctx);
        btn.setText("Export logs");
        btn.setAllCaps(false);
        Button perm = (Button) anchor;
        btn.setTextSize(perm.getTextSize() / ctx.getResources().getDisplayMetrics().scaledDensity);
        btn.setTypeface(perm.getTypeface());
        btn.setTextColor(perm.getTextColors());
        btn.setBackground(perm.getBackground());
        int padL = perm.getPaddingLeft();
        int padT = perm.getPaddingTop();
        int padR = perm.getPaddingRight();
        int padB = perm.getPaddingBottom();
        btn.setPadding(padL, padT, padR, padB);
        btn.setMinWidth(perm.getMinWidth());
        btn.setMinHeight(perm.getMinHeight());
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.gravity = android.view.Gravity.CENTER_HORIZONTAL;
        lp.bottomMargin = (int) (15 * ctx.getResources().getDisplayMetrics().density);
        btn.setLayoutParams(lp);
        btn.setOnClickListener(v -> onExportClicked(fragment));
        int idx = parent.indexOfChild(anchor);
        parent.addView(btn, idx + 1);
    }

    public static void onExportClicked(Fragment fragment) {
        if (fragment == null || exportRunning) {
            return;
        }
        FragmentActivity activity = fragment.getActivity();
        if (activity == null) {
            return;
        }
        Context app = activity.getApplicationContext();
        exportRunning = true;
        Toast.makeText(app, "Collecting support logs…", Toast.LENGTH_SHORT).show();
        new Thread(() -> {
            String err = null;
            File zip = null;
            try {
                zip = collectSupportZip(app);
            } catch (Exception e) {
                Log.e(TAG, "export failed", e);
                err = e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName();
            }
            final String errF = err;
            final File zipF = zip;
            new Handler(Looper.getMainLooper()).post(() -> {
                exportRunning = false;
                FragmentActivity act = fragment.getActivity();
                if (act == null || act.isFinishing()) {
                    return;
                }
                if (errF != null) {
                    Toast.makeText(app, "Export failed: " + errF, Toast.LENGTH_LONG).show();
                    return;
                }
                if (zipF == null) {
                    Toast.makeText(app, "No log files found to export", Toast.LENGTH_LONG).show();
                    return;
                }
                shareZip(act, zipF);
            });
        }, "lw-log-export").start();
    }

    /** Plugin-process support bundle (About export and Manager-triggered diagnostics). */
    public static File collectSupportZip(Context app) throws Exception {
        // Phone-only: LongLife dumpstate files. Do not call HostManagerInterface.requestGearLog()
        // (it sends MGR_SAMSUNGMEMBERS_DUMPFILE_REQ to the watch and can crash SAFileTransfer).
        refreshPhoneLongLifeDump(app);
        Thread.sleep(4_000L);

        File stage = new File(app.getCacheDir(), "lw-log-export/stage");
        deleteTree(stage);
        if (!stage.mkdirs()) {
            throw new IllegalStateException("cannot create staging dir");
        }

        int files = 0;
        files += copyTree(new File(app.getFilesDir(), "dumpstate"), new File(stage, "dumpstate"));
        files += copyTree(externalDir("log/GearLog"), new File(stage, "sdcard-log-GearLog"));
        files += copyTree(externalDir("Android/SAPLog"), new File(stage, "sdcard-Android-SAPLog"));
        File dlGear = new File(
                Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS),
                "log/GearLog");
        files += copyTree(dlGear, new File(stage, "download-log-GearLog"));

        File logcat = captureLogcat(app, stage);
        if (logcat != null) {
            files++;
        }

        if (files == 0) {
            throw new IllegalStateException("no log files on device");
        }

        File outDir = new File(app.getCacheDir(), "lw-log-export");
        if (!outDir.exists() && !outDir.mkdirs()) {
            throw new IllegalStateException("cannot create export dir");
        }
        String stamp = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
        File zip = new File(outDir, "lw-support-logs-" + stamp + ".zip");
        zipFromDir(stage, zip);
        return zip;
    }

    private static File externalDir(String rel) {
        File root = Environment.getExternalStorageDirectory();
        if (root == null) {
            return null;
        }
        return new File(root, rel);
    }

    private static int copyTree(File src, File dst) {
        if (src == null || !src.exists()) {
            return 0;
        }
        int n = 0;
        if (src.isFile()) {
            if (copyOne(src, new File(dst, src.getName()))) {
                n++;
            }
            return n;
        }
        File[] kids = src.listFiles();
        if (kids == null) {
            return 0;
        }
        for (File f : kids) {
            if (f.isDirectory()) {
                n += copyTree(f, new File(dst, f.getName()));
            } else if (copyOne(f, new File(dst, f.getName()))) {
                n++;
            }
        }
        return n;
    }

    private static boolean copyOne(File src, File dst) {
        if (!src.isFile() || src.length() == 0) {
            return false;
        }
        File parent = dst.getParentFile();
        if (parent != null && !parent.exists() && !parent.mkdirs()) {
            return false;
        }
        try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(src));
             BufferedOutputStream out = new BufferedOutputStream(new FileOutputStream(dst))) {
            byte[] buf = new byte[64 * 1024];
            int r;
            while ((r = in.read(buf)) >= 0) {
                out.write(buf, 0, r);
            }
            return true;
        } catch (Exception e) {
            Log.w(TAG, "copy " + src + ": " + e.getMessage());
            return false;
        }
    }

    private static void refreshPhoneLongLifeDump(Context app) {
        try {
            Class<?> ll = Class.forName("com.samsung.android.hostmanager.log.LongLifeLogger");
            ll.getMethod("generateLongLifeLog", Context.class).invoke(null, app);
            Log.i(TAG, "refreshPhoneLongLifeDump requested");
        } catch (Exception e) {
            Log.w(TAG, "refreshPhoneLongLifeDump: " + e.getMessage());
        }
    }

    private static File captureLogcat(Context app, File stageDir) {
        Process proc = null;
        try {
            proc = Runtime.getRuntime().exec(new String[] {
                    "logcat", "-d", "-v", "threadtime",
                    "SetupWizardConnectFragment:V", "HMLaunchActivity:V",
                    "ConnectionManager:V", "HostManagerInterface:V", "BluetoothDeviceUtil:V",
                    "LwPermsActivity:V", "LwRuntimePerms:V",
                    "HostManager:V", "ConnectionPresenter:V", "LongLifeLogger:V",
                    "MLogger:V", "SASPLog:V", "CollectDump:V", "LwLogExport:V",
                    "LwDiagnosticsActivity:V",
                    "LwSupportLogs:V", "com.legacywearable:V", "AndroidRuntime:E", "*:S"
            });
            StringBuilder sb = new StringBuilder();
            try (BufferedReader r = new BufferedReader(new InputStreamReader(proc.getInputStream()))) {
                String line;
                while ((line = r.readLine()) != null) {
                    sb.append(line).append('\n');
                }
            }
            proc.waitFor();
            if (sb.length() == 0) {
                return null;
            }
            File f = new File(stageDir, "logcat-filtered.txt");
            try (FileOutputStream fos = new FileOutputStream(f)) {
                fos.write(sb.toString().getBytes("UTF-8"));
            }
            return f;
        } catch (Exception e) {
            Log.w(TAG, "logcat capture: " + e.getMessage());
            return null;
        } finally {
            if (proc != null) {
                proc.destroy();
            }
        }
    }

    private static void zipFromDir(File dir, File zip) throws Exception {
        if (zip.exists()) {
            //noinspection ResultOfMethodCallIgnored
            zip.delete();
        }
        List<File> files = new ArrayList<>();
        collectFiles(dir, dir, files);
        try (ZipOutputStream zos = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(zip)))) {
            byte[] buf = new byte[64 * 1024];
            Set<String> names = new LinkedHashSet<>();
            for (File f : files) {
                String rel = relativize(dir, f).replace('\\', '/');
                if (!names.add(rel)) {
                    continue;
                }
                ZipEntry e = new ZipEntry(rel);
                zos.putNextEntry(e);
                try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(f))) {
                    int r;
                    while ((r = in.read(buf)) >= 0) {
                        zos.write(buf, 0, r);
                    }
                }
                zos.closeEntry();
            }
        }
    }

    private static void collectFiles(File root, File cur, List<File> out) {
        File[] kids = cur.listFiles();
        if (kids == null) {
            return;
        }
        for (File f : kids) {
            if (f.isDirectory()) {
                collectFiles(root, f, out);
            } else if (f.isFile() && f.length() > 0) {
                out.add(f);
            }
        }
    }

    private static String relativize(File root, File file) {
        String rp = root.getAbsolutePath();
        String fp = file.getAbsolutePath();
        if (fp.startsWith(rp)) {
            String s = fp.substring(rp.length());
            if (s.startsWith(File.separator)) {
                s = s.substring(1);
            }
            return s.isEmpty() ? file.getName() : s;
        }
        return file.getName();
    }

    private static void shareZip(FragmentActivity activity, File zip) {
        try {
            Uri uri = getFileUri(activity, zip);
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("application/zip");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.putExtra(Intent.EXTRA_SUBJECT, zip.getName());
            send.putExtra(Intent.EXTRA_TEXT, "Legacy Wearable support logs");
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            activity.startActivity(Intent.createChooser(send, "Export logs"));
        } catch (Exception e) {
            Log.e(TAG, "share failed", e);
            Toast.makeText(activity, "Couldn't share: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    public static Uri uriForZip(Context context, File file) throws Exception {
        return getFileUri(context, file);
    }

    public static void shareZipFromActivity(Activity activity, File zip) {
        if (activity == null || zip == null) {
            return;
        }
        try {
            Uri uri = getFileUri(activity, zip);
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("application/zip");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.putExtra(Intent.EXTRA_SUBJECT, zip.getName());
            send.putExtra(Intent.EXTRA_TEXT, "Legacy Wearable support logs");
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            activity.startActivity(Intent.createChooser(send, "Export logs"));
        } catch (Exception e) {
            Log.e(TAG, "share failed", e);
            Toast.makeText(activity, "Couldn't share: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    public static Uri uriForExportedZip(Context context, File file) throws Exception {
        return getFileUri(context, file);
    }

    private static Uri getFileUri(Context context, File file) throws Exception {
        Class<?> fp = Class.forName("androidx.core.content.FileProvider");
        Method m = fp.getMethod("getUriForFile", Context.class, String.class, File.class);
        return (Uri) m.invoke(null, context, FILE_PROVIDER_AUTH, file);
    }

    private static void deleteTree(File dir) {
        if (dir == null || !dir.exists()) {
            return;
        }
        if (dir.isDirectory()) {
            File[] kids = dir.listFiles();
            if (kids != null) {
                for (File f : kids) {
                    deleteTree(f);
                }
            }
        }
        //noinspection ResultOfMethodCallIgnored
        dir.delete();
    }
}