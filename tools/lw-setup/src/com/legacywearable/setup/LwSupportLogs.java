package com.legacywearable.setup;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.util.Log;
import android.widget.Toast;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/** Manager-side support log export (works before Legacy Wearable home). */
public final class LwSupportLogs {
    static final int REQUEST_PLUGIN_DIAG = 0x4c53; // 'LS'

    private static final String TAG = "LwSupportLogs";
    private static final String PKG_PLUGIN = "com.legacywearable.gearoplugin";
    private static final String DIAG_ACTIVITY = "com.legacywearable.logexport.LwDiagnosticsActivity";

    private static final String EXTRA_DIAG_ERROR =
            "com.legacywearable.logexport.EXTRA_ERROR_MESSAGE";
    private static final long PLUGIN_TIMEOUT_MS = 60_000L;

    private static volatile boolean running;
    private static File pendingStage;
    private static MainActivity pendingActivity;
    private static final android.os.Handler mainHandler =
            new android.os.Handler(android.os.Looper.getMainLooper());
    private static Runnable pluginTimeoutRunnable;

    private LwSupportLogs() {}

    public static void start(MainActivity activity) {
        if (running || activity == null) {
            return;
        }
        running = true;
        Toast.makeText(activity, "Collecting logs…", Toast.LENGTH_SHORT).show();
        new Thread(() -> {
            try {
                pendingStage = buildManagerStage(activity);
                if (isPluginInstalled(activity)) {
                    activity.runOnUiThread(() -> {
                        try {
                            Intent i = new Intent();
                            i.setComponent(new ComponentName(PKG_PLUGIN, DIAG_ACTIVITY));
                            pendingActivity = activity;
                            activity.startActivityForResult(i, REQUEST_PLUGIN_DIAG);
                            schedulePluginTimeout(activity);
                        } catch (Exception e) {
                            Log.w(TAG, "plugin diag launch: " + e.getMessage());
                            finishExport(activity, pendingStage, null, null);
                        }
                    });
                } else {
                    finishExport(activity, pendingStage, null, null);
                }
            } catch (Exception e) {
                Log.e(TAG, "start failed", e);
                activity.runOnUiThread(() -> {
                    running = false;
                    pendingStage = null;
                    Toast.makeText(activity, "Export failed: " + e.getMessage(), Toast.LENGTH_LONG).show();
                });
            }
        }, "lw-support-logs").start();
    }

    public static void onPluginDiagResult(MainActivity activity, int resultCode, Intent data) {
        if (!running || pendingStage == null) {
            return;
        }
        cancelPluginTimeout();
        pendingActivity = null;
        new Thread(() -> {
            String note = null;
            try {
                Uri pluginUri = null;
                if (resultCode == Activity.RESULT_OK && data != null) {
                    pluginUri = data.getParcelableExtra(Intent.EXTRA_STREAM);
                    if (pluginUri == null) {
                        pluginUri = data.getData();
                    }
                }
                if (pluginUri != null) {
                    mergePluginZip(activity, pendingStage, pluginUri);
                } else {
                    note = data != null ? data.getStringExtra(EXTRA_DIAG_ERROR) : "plugin export canceled";
                    if (note == null) {
                        note = "plugin export failed (code " + resultCode + ")";
                    }
                    appendNote(pendingStage, note);
                }
            } catch (Exception e) {
                Log.w(TAG, "plugin merge: " + e.getMessage());
                appendNote(pendingStage, "plugin merge: " + e.getMessage());
            }
            finishExport(activity, pendingStage, null, null);
        }, "lw-support-logs-finish").start();
    }

    private static void finishExport(MainActivity activity, File stage, File ignored, String ignoredNote) {
        try {
            File zip = zipStage(activity, stage);
            activity.runOnUiThread(() -> {
                running = false;
                pendingStage = null;
                shareZip(activity, zip);
            });
        } catch (Exception e) {
            Log.e(TAG, "finishExport", e);
            activity.runOnUiThread(() -> {
                running = false;
                pendingStage = null;
                Toast.makeText(activity, "Export failed: " + e.getMessage(), Toast.LENGTH_LONG).show();
            });
        }
    }

    private static File buildManagerStage(MainActivity activity) throws Exception {
        File stage = new File(activity.getCacheDir(), "lw-support-logs/stage");
        deleteTree(stage);
        if (!stage.mkdirs()) {
            throw new IllegalStateException("cannot create staging dir");
        }
        writeManagerReport(activity, new File(stage, "manager-report.txt"));
        File logcat = captureLogcat(stage);
        if (logcat == null) {
            appendNote(stage, "manager logcat empty or unavailable");
        }
        return stage;
    }

    private static void writeManagerReport(MainActivity activity, File out) throws Exception {
        StringBuilder sb = new StringBuilder();
        sb.append("device.model=").append(Build.MODEL).append('\n');
        sb.append("device.sdk=").append(Build.VERSION.SDK_INT).append('\n');
        sb.append("device.release=").append(Build.VERSION.RELEASE).append('\n');
        sb.append("collectedAt=").append(new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssZ", Locale.US).format(new Date())).append('\n');
        String[] pkgs = new String[] {
                "com.legacywearable.setup",
                "com.legacywearable.accessory",
                "com.legacywearable.watchmanager",
                PKG_PLUGIN
        };
        PackageManager pm = activity.getPackageManager();
        for (String pkg : pkgs) {
            sb.append('\n').append('[').append(pkg).append("]\n");
            try {
                PackageInfo pi = pm.getPackageInfo(pkg, 0);
                sb.append("versionName=").append(pi.versionName).append('\n');
                sb.append("versionCode=").append(pi.versionCode).append('\n');
            } catch (PackageManager.NameNotFoundException e) {
                sb.append("status=not_installed\n");
                continue;
            }
            appendPermLine(sb, pm, pkg, "android.permission.BLUETOOTH_CONNECT");
            appendPermLine(sb, pm, pkg, "android.permission.BLUETOOTH_SCAN");
            appendPermLine(sb, pm, pkg, "android.permission.ACCESS_FINE_LOCATION");
            appendPermLine(sb, pm, pkg, "android.permission.ACCESS_COARSE_LOCATION");
            appendPermLine(sb, pm, pkg, "android.permission.POST_NOTIFICATIONS");
            appendPermLine(sb, pm, pkg, "android.permission.READ_PHONE_STATE");
            appendPermLine(sb, pm, pkg, "android.permission.READ_SMS");
            appendPermLine(sb, pm, pkg, "android.permission.RECEIVE_SMS");
            appendPermLine(sb, pm, pkg, "android.permission.SEND_SMS");
            appendPermLine(sb, pm, pkg, "android.permission.READ_CONTACTS");
            appendPermLine(sb, pm, pkg, "android.permission.WRITE_CONTACTS");
        }
        sb.append("\n[embedded_suite_assets]\n");
        String[] suiteAssets = new String[] {
                "accessory-signed.apk", "wearable-signed.apk", "gearoplugin-signed.apk"
        };
        for (String asset : suiteAssets) {
            long v = MainActivity.readEmbeddedVersionCodeForReport(activity, asset);
            sb.append(asset).append('=').append(v).append('\n');
        }
        String fails = MainActivity.formatInstallFailuresForReport();
        if (fails != null && fails.length() > 0) {
            sb.append("\n[install_failures]\n").append(fails);
        }
        try (FileOutputStream fos = new FileOutputStream(out)) {
            fos.write(sb.toString().getBytes("UTF-8"));
        }
    }

    private static void appendPermLine(StringBuilder sb, PackageManager pm, String pkg, String perm) {
        int g = pm.checkPermission(perm, pkg);
        sb.append(perm).append('=').append(g == PackageManager.PERMISSION_GRANTED ? "granted" : "denied").append('\n');
    }

    private static File captureLogcat(File stage) {
        Process proc = null;
        try {
            proc = Runtime.getRuntime().exec(new String[] {
                    "logcat", "-d", "-v", "threadtime",
                    "SetupWizardConnectFragment:V", "HMLaunchActivity:V",
                    "ConnectionManager:V", "HostManagerInterface:V", "BluetoothDeviceUtil:V",
                    "LwPermsActivity:V", "LwRuntimePerms:V",
                    "LwLogExport:V", "LwDiagnosticsActivity:V", "LwSupportLogs:V",
                    "com.legacywearable:V", "AndroidRuntime:E", "*:S"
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
            File f = new File(stage, "manager-logcat-filtered.txt");
            try (FileOutputStream fos = new FileOutputStream(f)) {
                fos.write(sb.toString().getBytes("UTF-8"));
            }
            return f;
        } catch (Exception e) {
            Log.w(TAG, "logcat: " + e.getMessage());
            return null;
        } finally {
            if (proc != null) {
                proc.destroy();
            }
        }
    }

    private static void mergePluginZip(Activity activity, File stage, Uri uri) throws Exception {
        File nest = new File(stage, "plugin-export.zip");
        try (InputStream in = activity.getContentResolver().openInputStream(uri);
             FileOutputStream fos = new FileOutputStream(nest)) {
            if (in == null) {
                throw new IllegalStateException("cannot open plugin uri");
            }
            byte[] buf = new byte[64 * 1024];
            int r;
            while ((r = in.read(buf)) >= 0) {
                fos.write(buf, 0, r);
            }
        }
        File pluginDir = new File(stage, "plugin-export");
        if (!pluginDir.mkdirs()) {
            return;
        }
        try (ZipInputStream zis = new ZipInputStream(new BufferedInputStream(new FileInputStream(nest)))) {
            ZipEntry e;
            byte[] buf = new byte[64 * 1024];
            while ((e = zis.getNextEntry()) != null) {
                if (e.isDirectory()) {
                    continue;
                }
                File out = new File(pluginDir, e.getName().replace('\\', '/'));
                File parent = out.getParentFile();
                if (parent != null && !parent.exists()) {
                    //noinspection ResultOfMethodCallIgnored
                    parent.mkdirs();
                }
                try (FileOutputStream fos = new FileOutputStream(out)) {
                    int r;
                    while ((r = zis.read(buf)) >= 0) {
                        fos.write(buf, 0, r);
                    }
                }
            }
        }
    }

    private static void appendNote(File stage, String note) {
        try (FileOutputStream fos = new FileOutputStream(new File(stage, "notes.txt"), true)) {
            fos.write((note + "\n").getBytes("UTF-8"));
        } catch (Exception ignored) {
        }
    }

    private static File zipStage(Activity activity, File stage) throws Exception {
        File outDir = new File(activity.getCacheDir(), "lw-support-logs");
        if (!outDir.exists() && !outDir.mkdirs()) {
            throw new IllegalStateException("cannot create export dir");
        }
        String stamp = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
        File zip = new File(outDir, "lw-support-logs-" + stamp + ".zip");
        if (zip.exists()) {
            //noinspection ResultOfMethodCallIgnored
            zip.delete();
        }
        try (ZipOutputStream zos = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(zip)))) {
            zipTree(stage, stage, zos, new byte[64 * 1024]);
        }
        return zip;
    }

    private static void zipTree(File root, File cur, ZipOutputStream zos, byte[] buf) throws Exception {
        File[] kids = cur.listFiles();
        if (kids == null) {
            return;
        }
        for (File f : kids) {
            if (f.isDirectory()) {
                zipTree(root, f, zos, buf);
            } else if (f.isFile() && f.length() > 0) {
                String rel = relativize(root, f).replace('\\', '/');
                zos.putNextEntry(new ZipEntry(rel));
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

    private static void shareZip(Activity activity, File zip) {
        try {
            Uri uri = LwShareProvider.uriForFile(zip);
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("application/zip");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.putExtra(Intent.EXTRA_SUBJECT, zip.getName());
            send.putExtra(Intent.EXTRA_TEXT, "Legacy Wearable logs");
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            activity.startActivity(Intent.createChooser(send, "Export logs"));
        } catch (Exception e) {
            Log.e(TAG, "share", e);
            Toast.makeText(activity, "Couldn't share: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private static void schedulePluginTimeout(final MainActivity activity) {
        cancelPluginTimeout();
        pluginTimeoutRunnable = new Runnable() {
            @Override public void run() {
                if (running && pendingStage != null && pendingActivity == activity) {
                    Log.w(TAG, "plugin diagnostics timed out");
                    appendNote(pendingStage, "plugin diagnostics timed out after "
                            + (PLUGIN_TIMEOUT_MS / 1000) + "s");
                    onPluginDiagResult(activity, Activity.RESULT_CANCELED, null);
                }
            }
        };
        mainHandler.postDelayed(pluginTimeoutRunnable, PLUGIN_TIMEOUT_MS);
    }

    private static void cancelPluginTimeout() {
        if (pluginTimeoutRunnable != null) {
            mainHandler.removeCallbacks(pluginTimeoutRunnable);
            pluginTimeoutRunnable = null;
        }
    }

    private static boolean isPluginInstalled(Activity activity) {
        try {
            activity.getPackageManager().getPackageInfo(PKG_PLUGIN, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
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