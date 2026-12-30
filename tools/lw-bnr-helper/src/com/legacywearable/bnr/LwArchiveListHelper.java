package com.legacywearable.bnr;

import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TimeZone;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * Backup and Restore UI: LW archives only. Selection list + top Back up / Restore.
 */
public final class LwArchiveListHelper {
    private static final String TAG = "LwArchiveListHelper";
    private static final String ROOT_DIR = "lw-backup";
    private static final String FILE_PROVIDER_AUTH = "com.legacywearable.gearoplugin.fileprovider";
    private static final String ACTION_RESTORE_COMPLETE =
            "com.samsung.android.hostmanager.SYSTEM_RESTORE_COMPLETE";
    private static final String ACTION_WATCH_RESTORE =
            "android.intent.watchmanager.action.RESTORE";
    private static final String HM_BROADCAST_PERM =
            "com.legacywearable.android.hostmanager.permission.ACCESS_UNIFIED_HOST_MANAGER";
    /** HostManagerInterface.RESTORE_COMPLETE — stock local BnR completion. */
    private static final int MSG_RESTORE_COMPLETE = 0x1003;

    private static final Set<String> SELECTED = new HashSet<String>();
    private static volatile boolean sRestoreFinishShown = false;
    private static BroadcastReceiver sRestoreReceiver = null;
    private static Handler sRestoreListenerHandler = null;

    private LwArchiveListHelper() {}

    public static void bind(Context context, View root) {
        if (context == null || root == null) {
            return;
        }
        wireTopActions(context, root);
        refreshList(context, root);
    }

    /** Entry from stubbed HMBackupRestoreActivity click handlers. */
    public static void onBackupClicked(Context context, View root) {
        if (context != null && root != null) {
            confirmAndBackup(context, root);
        }
    }

    public static void onRestoreClicked(Context context, View root) {
        if (context != null && root != null) {
            beginRestoreFromTop(context, root);
        }
    }

    private static void wireTopActions(final Context context, final View root) {
        View backup = root.findViewById(id(context, "BackupRestoreBackupNowLayout"));
        if (backup != null) {
            backup.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    confirmAndBackup(context, root);
                }
            });
            backup.setEnabled(true);
            backup.setAlpha(1f);
        }
        View restore = root.findViewById(id(context, "BackupRestoreRestoreNowLayout"));
        if (restore != null) {
            restore.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    beginRestoreFromTop(context, root);
                }
            });
            restore.setEnabled(true);
            restore.setAlpha(1f);
        }
        View backupText = root.findViewById(id(context, "tv_backup"));
        if (backupText instanceof TextView) {
            ((TextView) backupText).setAlpha(1f);
        }
        View restoreText = root.findViewById(id(context, "tv_restore"));
        if (restoreText instanceof TextView) {
            ((TextView) restoreText).setAlpha(1f);
        }
    }

    private static void refreshList(final Context context, final View root) {
        View listView = root.findViewById(id(context, "lw_archive_list"));
        View emptyView = root.findViewById(id(context, "lw_archive_empty"));
        View actions = ensureActionBar(context, root);
        if (!(listView instanceof LinearLayout)) {
            Log.w(TAG, "lw_archive_list missing");
            return;
        }
        LinearLayout list = (LinearLayout) listView;
        list.removeAllViews();

        List<Archive> archives = scan(context);
        // drop selections that no longer exist
        Set<String> valid = new HashSet<String>();
        for (int i = 0; i < archives.size(); i++) {
            valid.add(archives.get(i).dir.getAbsolutePath());
        }
        SELECTED.retainAll(valid);

        if (emptyView != null) {
            emptyView.setVisibility(archives.isEmpty() ? View.VISIBLE : View.GONE);
            if (emptyView instanceof TextView) {
                ((TextView) emptyView).setText(
                        "No backups on this phone yet. Tap Back up to this phone to create one.");
            }
        }
        Log.i(TAG, "bound archives=" + archives.size() + " selected=" + SELECTED.size());
        for (int i = 0; i < archives.size(); i++) {
            list.addView(buildRow(context, archives.get(i), root));
        }
        updateActionBar(context, root, archives);
    }

    private static View ensureActionBar(Context context, View root) {
        View existing = root.findViewById(id(context, "lw_archive_actions"));
        if (existing != null) {
            return existing;
        }
        View list = root.findViewById(id(context, "lw_archive_list"));
        if (list == null || !(list.getParent() instanceof ViewGroup)) {
            return null;
        }
        ViewGroup parent = (ViewGroup) list.getParent();
        LinearLayout bar = new LinearLayout(context);
        bar.setId(id(context, "lw_archive_actions") != 0
                ? id(context, "lw_archive_actions")
                : View.generateViewId());
        // store via tag if id missing from resources
        bar.setTag("lw_archive_actions");
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        int pad = dp(context, 12);
        bar.setPadding(pad, pad, pad, pad);
        bar.setVisibility(View.GONE);

        bar.addView(makeActionButton(context, "Restore", new View.OnClickListener() {
            public void onClick(View v) {
                beginRestoreFromSelection(context, root);
            }
        }));
        bar.addView(makeActionButton(context, "Share", new View.OnClickListener() {
            public void onClick(View v) {
                shareSelected(context, root);
            }
        }));
        bar.addView(makeActionButton(context, "Delete", new View.OnClickListener() {
            public void onClick(View v) {
                confirmDeleteSelected(context, root);
            }
        }));

        int idx = parent.indexOfChild(list);
        parent.addView(bar, idx);
        return bar;
    }

    private static Button makeActionButton(Context context, String label, View.OnClickListener listener) {
        Button b = new Button(context, null, android.R.attr.borderlessButtonStyle);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextColor(0xFF4FC3F7);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.setMargins(dp(context, 4), 0, dp(context, 4), 0);
        b.setLayoutParams(lp);
        b.setOnClickListener(listener);
        b.setTag(label);
        return b;
    }

    private static void updateActionBar(Context context, View root, List<Archive> archives) {
        View barView = findActionBar(root);
        if (!(barView instanceof LinearLayout)) {
            return;
        }
        LinearLayout bar = (LinearLayout) barView;
        int n = SELECTED.size();
        if (n == 0 || archives.isEmpty()) {
            bar.setVisibility(View.GONE);
            return;
        }
        bar.setVisibility(View.VISIBLE);
        for (int i = 0; i < bar.getChildCount(); i++) {
            View child = bar.getChildAt(i);
            Object tag = child.getTag();
            if ("Restore".equals(tag)) {
                child.setVisibility(n == 1 ? View.VISIBLE : View.GONE);
                child.setEnabled(n == 1);
            } else {
                child.setVisibility(View.VISIBLE);
                child.setEnabled(n >= 1);
            }
        }
    }

    private static View findActionBar(View root) {
        View byId = root.findViewById(id(root.getContext(), "lw_archive_actions"));
        if (byId != null) {
            return byId;
        }
        if (root instanceof ViewGroup) {
            return findByTag((ViewGroup) root, "lw_archive_actions");
        }
        return null;
    }

    private static View findByTag(ViewGroup parent, String tag) {
        for (int i = 0; i < parent.getChildCount(); i++) {
            View c = parent.getChildAt(i);
            if (tag.equals(c.getTag())) {
                return c;
            }
            if (c instanceof ViewGroup) {
                View nested = findByTag((ViewGroup) c, tag);
                if (nested != null) {
                    return nested;
                }
            }
        }
        return null;
    }

    private static void confirmAndBackup(final Context context, final View root) {
        new AlertDialog.Builder(context)
                .setTitle("Back up to this phone?")
                .setMessage("This saves a backup of your watch data on this phone. You can restore or share it later.")
                .setPositiveButton("Back up", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        runBackup(context, root);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private static void runBackup(final Context context, final View root) {
        final ProgressDialog progress = ProgressDialog.show(context, null, "Backing up…", true, false);
        new AsyncTask<Void, Void, LwArchivePacker.Result>() {
            protected LwArchivePacker.Result doInBackground(Void... voids) {
                return LwArchivePacker.pack(context);
            }

            protected void onPostExecute(LwArchivePacker.Result result) {
                try {
                    progress.dismiss();
                } catch (Exception ignored) {
                }
                if (result == null || result.archiveDir == null) {
                    Toast.makeText(context,
                            "Backup failed" + (result != null && result.error != null ? ": " + result.error : ""),
                            Toast.LENGTH_LONG).show();
                    return;
                }
                if (!result.requiredOk) {
                    Toast.makeText(context,
                            "Backup saved, but some watch layout files were missing. Check the watch connection and try again if restore looks incomplete.",
                            Toast.LENGTH_LONG).show();
                } else {
                    Toast.makeText(context, "Backup saved on this phone", Toast.LENGTH_SHORT).show();
                }
                // Update subtitle time
                View time = root.findViewById(id(context, "tv_backup_time"));
                if (time instanceof TextView) {
                    ((TextView) time).setText(DateFormat.getDateTimeInstance(
                            DateFormat.SHORT, DateFormat.SHORT, Locale.getDefault()).format(new Date()));
                }
                SELECTED.clear();
                if (result.archiveDir != null) {
                    SELECTED.add(result.archiveDir.getAbsolutePath());
                }
                refreshList(context, root);
            }
        }.execute();
    }

    private static void beginRestoreFromTop(Context context, View root) {
        List<Archive> archives = scan(context);
        if (archives.isEmpty()) {
            Toast.makeText(context, "No backups on this phone yet. Create one with Back up to this phone.",
                    Toast.LENGTH_LONG).show();
            return;
        }
        List<Archive> selected = selectedArchives(archives);
        if (selected.size() == 1) {
            confirmRestore(context, root, selected.get(0));
            return;
        }
        if (archives.size() == 1) {
            confirmRestore(context, root, archives.get(0));
            return;
        }
        // Multiple backups and none/ambiguous selection → picker
        showArchivePicker(context, root, archives, "Restore from this phone");
    }

    private static void beginRestoreFromSelection(Context context, View root) {
        List<Archive> selected = selectedArchives(scan(context));
        if (selected.size() != 1) {
            Toast.makeText(context, "Select one backup to restore", Toast.LENGTH_SHORT).show();
            return;
        }
        confirmRestore(context, root, selected.get(0));
    }

    private static void showArchivePicker(final Context context, final View root,
                                          final List<Archive> archives, String title) {
        final String[] labels = new String[archives.size()];
        for (int i = 0; i < archives.size(); i++) {
            labels[i] = formatTitle(archives.get(i)) + "\n" + formatSubtitle(archives.get(i));
        }
        new AlertDialog.Builder(context)
                .setTitle(title)
                .setItems(labels, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialog, int which) {
                        confirmRestore(context, root, archives.get(which));
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private static void confirmRestore(final Context context, final View root, final Archive archive) {
        String name = formatTitle(archive);
        new AlertDialog.Builder(context)
                .setTitle("Restore backup?")
                .setMessage("Are you sure you want to restore from \"" + name
                        + "\"? This will overwrite what is currently on your watch.")
                .setPositiveButton("Restore", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        runRestore(context, root, archive);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private static void runRestore(final Context context, final View root, final Archive archive) {
        final ProgressDialog progress = ProgressDialog.show(context, null, "Preparing restore…", true, false);
        new AsyncTask<Void, Void, String>() {
            protected String doInBackground(Void... voids) {
                String err = LwArchivePacker.seedForRestore(context, archive.dir);
                if (err != null) {
                    return err;
                }
                try {
                    LwArchivePacker.startSystemRestore(context);
                    // Push face order/active immediately so watch sees archive values
                    // before a later sync can overwrite the phone list.
                    LwArchivePacker.applyLayoutToWatch(context);
                    return null;
                } catch (Exception e) {
                    return e.getMessage();
                }
            }

            protected void onPostExecute(String error) {
                try {
                    progress.dismiss();
                } catch (Exception ignored) {
                }
                if (error != null) {
                    Toast.makeText(context, "Couldn't restore: " + error, Toast.LENGTH_LONG).show();
                    return;
                }
                View time = root.findViewById(id(context, "tv_restore_time"));
                if (time instanceof TextView) {
                    ((TextView) time).setText(DateFormat.getDateTimeInstance(
                            DateFormat.SHORT, DateFormat.SHORT, Locale.getDefault()).format(new Date()));
                }
                Toast.makeText(context, "Restore in progress…", Toast.LENGTH_SHORT).show();
                watchRestoreFinish(context, root, archive);
            }
        }.execute();
    }

    /**
     * Primary: stock {@code setRestoreListener} → msg 0x1003 (RESTORE_COMPLETE).
     * Also re-applies layout (beats watch→phone sync) and shows completion dialog.
     * Broadcast + timeout remain as fallbacks.
     */
    private static void watchRestoreFinish(final Context context, final View root,
                                           final Archive archive) {
        sRestoreFinishShown = false;
        unregisterRestoreReceiver(context);
        clearRestoreListener();

        final Handler handler = new Handler(Looper.getMainLooper()) {
            public void handleMessage(Message msg) {
                if (msg != null && msg.what == MSG_RESTORE_COMPLETE) {
                    Log.i(TAG, "setRestoreListener RESTORE_COMPLETE (0x1003)");
                    onRestoreSignal(context, root, archive, "listener");
                }
            }
        };
        sRestoreListenerHandler = handler;
        try {
            Class<?> hmiCls = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
            Object hmi = hmiCls.getMethod("getInstance").invoke(null);
            hmiCls.getMethod("setRestoreListener", Handler.class).invoke(hmi, handler);
            Log.i(TAG, "setRestoreListener registered");
        } catch (Exception e) {
            Log.w(TAG, "setRestoreListener failed: " + e.getMessage());
        }

        // Beat watch→phone sync: reseed layout from archive and push again.
        handler.postDelayed(new Runnable() {
            public void run() {
                LwArchivePacker.reseedLayout(context, archive.dir);
                LwArchivePacker.applyLayoutToWatch(context);
            }
        }, 2500);
        handler.postDelayed(new Runnable() {
            public void run() {
                LwArchivePacker.reseedLayout(context, archive.dir);
                LwArchivePacker.applyLayoutToWatch(context);
            }
        }, 6000);

        sRestoreReceiver = new BroadcastReceiver() {
            public void onReceive(Context ctx, Intent intent) {
                String action = intent != null ? intent.getAction() : null;
                Log.i(TAG, "restore finish broadcast: " + action);
                onRestoreSignal(context, root, archive, "broadcast:" + action);
            }
        };
        try {
            IntentFilter filter = new IntentFilter();
            filter.addAction(ACTION_RESTORE_COMPLETE);
            filter.addAction(ACTION_WATCH_RESTORE);
            context.registerReceiver(sRestoreReceiver, filter, HM_BROADCAST_PERM, handler);
        } catch (Exception e) {
            Log.w(TAG, "register restore receiver: " + e.getMessage());
            try {
                IntentFilter filter = new IntentFilter();
                filter.addAction(ACTION_RESTORE_COMPLETE);
                filter.addAction(ACTION_WATCH_RESTORE);
                context.registerReceiver(sRestoreReceiver, filter);
            } catch (Exception e2) {
                Log.w(TAG, "register restore receiver (no perm): " + e2.getMessage());
            }
        }

        // Fallback if stock never signals complete (still show confirmation).
        handler.postDelayed(new Runnable() {
            public void run() {
                onRestoreSignal(context, root, archive, "timeout");
            }
        }, 12000);
    }

    private static void onRestoreSignal(final Context context, final View root,
                                        final Archive archive, String reason) {
        if (sRestoreFinishShown) {
            return;
        }
        Log.i(TAG, "onRestoreSignal: " + reason);
        LwArchivePacker.reseedLayout(context, archive.dir);
        LwArchivePacker.applyLayoutToWatch(context);
        // Short delay so SAP order/idle messages can leave before we claim done.
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            public void run() {
                finishRestoreUi(context, root, archive);
            }
        }, 800);
    }

    private static void finishRestoreUi(Context context, View root, Archive archive) {
        if (sRestoreFinishShown) {
            return;
        }
        sRestoreFinishShown = true;
        unregisterRestoreReceiver(context);
        clearRestoreListener();
        String name = formatTitle(archive);
        StringBuilder msg = new StringBuilder();
        msg.append("Restore from \"").append(name).append("\" finished.");
        msg.append("\n\nWatch face order and the active face from this backup were sent to your watch.");
        try {
            new AlertDialog.Builder(context)
                    .setTitle("Restore completed")
                    .setMessage(msg.toString())
                    .setPositiveButton(android.R.string.ok, null)
                    .show();
        } catch (Exception e) {
            Toast.makeText(context, "Restore completed", Toast.LENGTH_LONG).show();
        }
        try {
            bind(context, root);
        } catch (Exception ignored) {
        }
    }

    private static void unregisterRestoreReceiver(Context context) {
        if (sRestoreReceiver == null) {
            return;
        }
        try {
            context.unregisterReceiver(sRestoreReceiver);
        } catch (Exception ignored) {
        }
        sRestoreReceiver = null;
    }

    private static void clearRestoreListener() {
        try {
            Class<?> hmiCls = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
            Object hmi = hmiCls.getMethod("getInstance").invoke(null);
            hmiCls.getMethod("setRestoreListener", Handler.class).invoke(hmi, new Object[]{null});
        } catch (Exception ignored) {
        }
        sRestoreListenerHandler = null;
    }

    private static void shareSelected(final Context context, final View root) {
        final List<Archive> selected = selectedArchives(scan(context));
        if (selected.isEmpty()) {
            return;
        }
        new AlertDialog.Builder(context)
                .setTitle(selected.size() == 1 ? "Share backup?" : "Share backups?")
                .setMessage("This may include personal watch settings and SOS/emergency preferences. Only share with yourself or someone you trust.")
                .setPositiveButton("Share", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        for (int i = 0; i < selected.size(); i++) {
                            shareArchive(context, selected.get(i));
                        }
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private static void confirmDeleteSelected(final Context context, final View root) {
        final List<Archive> selected = selectedArchives(scan(context));
        if (selected.isEmpty()) {
            return;
        }
        String msg = selected.size() == 1
                ? "Delete \"" + formatTitle(selected.get(0)) + "\" from this phone? This cannot be undone."
                : "Delete " + selected.size() + " backups from this phone? This cannot be undone.";
        new AlertDialog.Builder(context)
                .setTitle("Delete backup?")
                .setMessage(msg)
                .setPositiveButton("Delete", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        for (int i = 0; i < selected.size(); i++) {
                            deleteRecursive(selected.get(i).dir);
                            SELECTED.remove(selected.get(i).dir.getAbsolutePath());
                        }
                        Toast.makeText(context,
                                selected.size() == 1 ? "Backup deleted" : "Backups deleted",
                                Toast.LENGTH_SHORT).show();
                        refreshList(context, root);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private static List<Archive> selectedArchives(List<Archive> all) {
        List<Archive> out = new ArrayList<Archive>();
        for (int i = 0; i < all.size(); i++) {
            if (SELECTED.contains(all.get(i).dir.getAbsolutePath())) {
                out.add(all.get(i));
            }
        }
        return out;
    }

    private static int id(Context context, String name) {
        return context.getResources().getIdentifier(name, "id", context.getPackageName());
    }

    private static List<Archive> scan(Context context) {
        File root = new File(context.getFilesDir(), ROOT_DIR);
        if (!root.isDirectory()) {
            return Collections.emptyList();
        }
        File[] children = root.listFiles();
        if (children == null) {
            return Collections.emptyList();
        }
        List<Archive> out = new ArrayList<Archive>();
        for (int i = 0; i < children.length; i++) {
            File child = children[i];
            Archive direct = readArchive(child);
            if (direct != null) {
                out.add(direct);
                continue;
            }
            if (child.isDirectory()) {
                File[] nested = child.listFiles();
                if (nested != null) {
                    for (int j = 0; j < nested.length; j++) {
                        Archive n = readArchive(nested[j]);
                        if (n != null) {
                            out.add(n);
                        }
                    }
                }
            }
        }
        Collections.sort(out, new Comparator<Archive>() {
            public int compare(Archive a, Archive b) {
                long d = b.createdAtMs - a.createdAtMs;
                if (d < 0) return -1;
                if (d > 0) return 1;
                return 0;
            }
        });
        return out;
    }

    private static Archive readArchive(File dir) {
        if (dir == null || !dir.isDirectory()) {
            return null;
        }
        File manifest = new File(dir, "manifest.json");
        if (!manifest.isFile()) {
            return null;
        }
        Archive a = new Archive();
        a.dir = dir;
        a.createdAtMs = Math.max(dir.lastModified(), manifest.lastModified());
        a.bytes = dirSize(dir);
        a.requiredOk = false;
        a.packageCount = 0;
        a.title = dir.getName();
        a.model = "";
        try {
            JSONObject obj = new JSONObject(readUtf8(manifest));
            a.requiredOk = obj.optBoolean("requiredOk", false);
            a.packageCount = obj.optInt("packageCount", 0);
            if (obj.has("totals")) {
                JSONObject totals = obj.getJSONObject("totals");
                a.bytes = totals.optLong("bytes", a.bytes);
                if (a.packageCount == 0) {
                    a.packageCount = totals.optInt("packageCount", 0);
                }
            }
            String createdAt = obj.optString("createdAt", "");
            if (createdAt.length() > 0) {
                a.title = createdAt;
                long parsed = parseCreatedAtMs(createdAt);
                if (parsed > 0L) {
                    a.createdAtMs = parsed;
                }
            }
            if (obj.has("device")) {
                a.model = obj.getJSONObject("device").optString("model", "");
            }
        } catch (Exception e) {
            Log.w(TAG, "manifest parse failed: " + e.getMessage());
        }
        return a;
    }

    private static View buildRow(final Context context, final Archive archive, final View bindRoot) {
        final String path = archive.dir.getAbsolutePath();
        LinearLayout wrap = new LinearLayout(context);
        wrap.setOrientation(LinearLayout.VERTICAL);

        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        int pad = dp(context, 16);
        row.setPadding(pad, dp(context, 10), pad, dp(context, 10));
        row.setClickable(true);
        row.setFocusable(true);

        final CheckBox box = new CheckBox(context);
        box.setChecked(SELECTED.contains(path));
        box.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (box.isChecked()) {
                    SELECTED.add(path);
                } else {
                    SELECTED.remove(path);
                }
                updateActionBar(context, bindRoot, scan(context));
            }
        });

        LinearLayout textCol = new LinearLayout(context);
        textCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams textLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        textCol.setLayoutParams(textLp);

        TextView title = new TextView(context);
        title.setTextSize(17f);
        title.setTextColor(0xFFFFFFFF);
        title.setText(formatTitle(archive));

        TextView sub = new TextView(context);
        sub.setTextSize(13f);
        sub.setTextColor(0xFF979797);
        sub.setText(formatSubtitle(archive));

        textCol.addView(title);
        textCol.addView(sub);

        row.addView(box);
        row.addView(textCol);
        row.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                box.setChecked(!box.isChecked());
                if (box.isChecked()) {
                    SELECTED.add(path);
                } else {
                    SELECTED.remove(path);
                }
                updateActionBar(context, bindRoot, scan(context));
            }
        });

        View divider = new View(context);
        divider.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(context, 1)));
        divider.setBackgroundColor(0x33FFFFFF);

        wrap.addView(row);
        wrap.addView(divider);
        return wrap;
    }

    private static void shareArchive(Context context, Archive archive) {
        try {
            File zip = zipArchive(context, archive);
            Uri uri = getFileUri(context, zip);
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("application/zip");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.putExtra(Intent.EXTRA_SUBJECT, "Watch backup");
            send.putExtra(Intent.EXTRA_TEXT, "Watch backup from Legacy Wearable. Created: " + formatTitle(archive));
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            context.startActivity(Intent.createChooser(send, "Share backup"));
        } catch (Exception e) {
            Log.e(TAG, "share failed", e);
            Toast.makeText(context, "Couldn't share backup: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private static Uri getFileUri(Context context, File file) throws Exception {
        Class<?> fp = Class.forName("androidx.core.content.FileProvider");
        Method m = fp.getMethod("getUriForFile", Context.class, String.class, File.class);
        return (Uri) m.invoke(null, context, FILE_PROVIDER_AUTH, file);
    }

    private static File zipArchive(Context context, Archive archive) throws Exception {
        File outDir = new File(context.getCacheDir(), "lw-share");
        if (!outDir.exists() && !outDir.mkdirs()) {
            throw new IllegalStateException("cache mkdir failed");
        }
        File zip = new File(outDir, archive.dir.getName() + ".zip");
        ZipOutputStream zos = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(zip)));
        try {
            zipDir(archive.dir, archive.dir.getName(), zos);
        } finally {
            zos.close();
        }
        return zip;
    }

    private static void zipDir(File file, String entryName, ZipOutputStream zos) throws Exception {
        if (file.isDirectory()) {
            File[] kids = file.listFiles();
            if (kids == null) {
                return;
            }
            Arrays.sort(kids, new Comparator<File>() {
                public int compare(File a, File b) {
                    return a.getName().compareTo(b.getName());
                }
            });
            for (int i = 0; i < kids.length; i++) {
                zipDir(kids[i], entryName + "/" + kids[i].getName(), zos);
            }
            return;
        }
        zos.putNextEntry(new ZipEntry(entryName));
        BufferedInputStream in = new BufferedInputStream(new FileInputStream(file));
        try {
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                zos.write(buf, 0, n);
            }
        } finally {
            in.close();
        }
        zos.closeEntry();
    }

    private static String formatTitle(Archive a) {
        if (a.title != null && a.title.indexOf('T') > 0) {
            String t = a.title.replace('T', ' ');
            int cut = t.indexOf('.');
            if (cut < 0) {
                cut = Math.min(19, t.length());
            } else {
                cut = Math.min(cut, 19);
            }
            if (cut > 0) {
                t = t.substring(0, cut);
            }
            return t + " UTC";
        }
        return DateFormat.getDateTimeInstance(DateFormat.MEDIUM, DateFormat.SHORT, Locale.getDefault())
                .format(new Date(a.createdAtMs));
    }

    private static String formatSubtitle(Archive a) {
        String size = humanBytes(a.bytes);
        String age = relativeAge(a.createdAtMs);
        String pkgs = a.packageCount > 0 ? (" · " + a.packageCount + " pkgs") : "";
        String bad = a.requiredOk ? "" : " · incomplete";
        if (a.model != null && a.model.length() > 0) {
            return a.model + " · " + size + " · " + age + pkgs + bad;
        }
        return size + " · " + age + pkgs + bad;
    }

    /** Smart relative age: just now / N min / N hrs / N days / N wk / N mo / N yr ago. */
    private static String relativeAge(long createdAtMs) {
        if (createdAtMs <= 0L) {
            return "unknown age";
        }
        long diff = System.currentTimeMillis() - createdAtMs;
        if (diff < 0L) {
            diff = 0L;
        }
        long sec = diff / 1000L;
        if (sec < 45L) {
            return "just now";
        }
        long min = sec / 60L;
        if (min < 60L) {
            return min <= 1L ? "1 min ago" : (min + " min ago");
        }
        long hr = min / 60L;
        if (hr < 24L) {
            return hr == 1L ? "1 hr ago" : (hr + " hrs ago");
        }
        long day = hr / 24L;
        if (day < 7L) {
            return day == 1L ? "1 day ago" : (day + " days ago");
        }
        long week = day / 7L;
        if (day < 31L) {
            return week == 1L ? "1 wk ago" : (week + " wks ago");
        }
        long month = day / 30L;
        if (day < 365L) {
            return month <= 1L ? "1 mo ago" : (month + " mo ago");
        }
        long year = day / 365L;
        return year <= 1L ? "1 yr ago" : (year + " yrs ago");
    }

    /** Parse packer createdAt like 2026-11-29T01:02:03.456Z (UTC). */
    private static long parseCreatedAtMs(String createdAt) {
        try {
            String s = createdAt.trim();
            if (s.endsWith("Z")) {
                s = s.substring(0, s.length() - 1) + "+0000";
            }
            // Strip fractional seconds if present for SimpleDateFormat
            int dot = s.indexOf('.');
            int plus = s.indexOf('+', 10);
            int minus = s.indexOf('-', 10);
            int tz = plus > 0 ? plus : minus;
            if (dot > 0 && tz > dot) {
                s = s.substring(0, dot) + s.substring(tz);
            }
            java.text.SimpleDateFormat sdf =
                    new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssZ", Locale.US);
            sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
            Date d = sdf.parse(s);
            return d != null ? d.getTime() : 0L;
        } catch (Exception e) {
            return 0L;
        }
    }

    private static String humanBytes(long bytes) {
        if (bytes < 1024L) {
            return bytes + " B";
        }
        if (bytes < 1024L * 1024L) {
            return String.format(Locale.US, "%.1f KB", bytes / 1024.0);
        }
        return String.format(Locale.US, "%.2f MB", bytes / (1024.0 * 1024.0));
    }

    private static long dirSize(File dir) {
        long total = 0L;
        File[] kids = dir.listFiles();
        if (kids == null) {
            return 0L;
        }
        for (int i = 0; i < kids.length; i++) {
            if (kids[i].isFile()) {
                total += kids[i].length();
            } else if (kids[i].isDirectory()) {
                total += dirSize(kids[i]);
            }
        }
        return total;
    }

    private static void deleteRecursive(File f) {
        if (f == null || !f.exists()) {
            return;
        }
        if (f.isDirectory()) {
            File[] kids = f.listFiles();
            if (kids != null) {
                for (int i = 0; i < kids.length; i++) {
                    deleteRecursive(kids[i]);
                }
            }
        }
        f.delete();
    }

    private static String readUtf8(File f) throws Exception {
        FileInputStream in = new FileInputStream(f);
        try {
            byte[] data = new byte[(int) f.length()];
            int off = 0;
            while (off < data.length) {
                int n = in.read(data, off, data.length - off);
                if (n < 0) {
                    break;
                }
                off += n;
            }
            return new String(data, 0, off, Charset.forName("UTF-8"));
        } finally {
            in.close();
        }
    }

    private static int dp(Context context, int value) {
        float d = context.getResources().getDisplayMetrics().density;
        return Math.round(value * d);
    }

    private static final class Archive {
        File dir;
        long createdAtMs;
        long bytes;
        boolean requiredOk;
        int packageCount;
        String title;
        String model;
    }
}
