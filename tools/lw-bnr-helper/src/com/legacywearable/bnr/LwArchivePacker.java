package com.legacywearable.bnr;

import android.content.Context;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;

/**
 * Builds an LW archive under files/lw-backup/ from live device-protected watch data.
 * No user-facing "stock" path — this is the only backup artifact.
 */
public final class LwArchivePacker {
    private static final String TAG = "LwArchivePacker";
    private static final String ROOT = "lw-backup";
    /** Staged .wgt/.tpk to include in the next backup. */
    public static final String PACKAGE_INBOX = "lw-package-inbox";
    /** Where restore writes packages back for Library / install. */
    public static final String PACKAGE_OUTBOX = "lw-package-outbox";

    private static final String[] LAYOUT = new String[]{
            "clocklist.xml", "wapplist.xml", "clocklist_order.xml",
            "apps_order.xml", "apps_order_recent.xml",
            "widgetlist.xml", "widgetlist_order.xml",
            "fontlist.xml", "imelist.xml", "CategoryLists.xml"
    };

    private static final String[] SETTINGS_EXACT = new String[]{
            "settings_result.xml", "sound_setting.xml", "display_setting.xml",
            "accessibility.xml", "accessibility_backup.xml", "advanced_features.xml",
            "quickSetting.xml", "watchfaceSetting.xml", "appSetting.xml",
            "samsungKeyboard.xml", "ttsSettings.xml"
    };

    private LwArchivePacker() {}

    public static final class Result {
        public final File archiveDir;
        public final boolean requiredOk;
        public final String title;
        public final String error;

        Result(File dir, boolean ok, String title, String error) {
            this.archiveDir = dir;
            this.requiredOk = ok;
            this.title = title;
            this.error = error;
        }
    }

    public static Result pack(Context context) {
        try {
            DevicePaths paths = DevicePaths.resolve(context);
            if (paths == null) {
                return new Result(null, false, null, "No watch data found on this phone yet.");
            }

            String stamp = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
            File out = new File(new File(context.getFilesDir(), ROOT), stamp);
            File layoutDir = new File(out, "layout");
            File settingsDir = new File(out, "settings");
            File prefsDir = new File(out, "prefs");
            File packagesDir = new File(out, "packages");
            if (!layoutDir.mkdirs() || !settingsDir.mkdirs() || !prefsDir.mkdirs() || !packagesDir.mkdirs()) {
                return new Result(null, false, null, "Couldn't create archive folder.");
            }

            JSONArray contents = new JSONArray();
            long totalBytes = 0L;
            int packageCount = 0;

            for (int i = 0; i < LAYOUT.length; i++) {
                totalBytes += copyNamed(paths.modelDir, LAYOUT[i], layoutDir, "layout", contents);
            }
            for (int i = 0; i < SETTINGS_EXACT.length; i++) {
                totalBytes += copyNamed(paths.modelDir, SETTINGS_EXACT[i], settingsDir, "settings", contents);
            }
            File[] modelFiles = paths.modelDir.listFiles();
            if (modelFiles != null) {
                for (int i = 0; i < modelFiles.length; i++) {
                    String n = modelFiles[i].getName();
                    if (!modelFiles[i].isFile()) {
                        continue;
                    }
                    if (n.endsWith("_settings.xml") || n.endsWith("_result.xml")) {
                        if (new File(settingsDir, n).exists()) {
                            continue;
                        }
                        totalBytes += copyFile(modelFiles[i], new File(settingsDir, n), "settings/" + n, contents);
                    }
                }
            }

            if (paths.hmBackupModelDir != null && paths.hmBackupModelDir.isDirectory()) {
                File hmSettings = new File(paths.hmBackupModelDir, "settings_result.xml");
                if (hmSettings.isFile()) {
                    totalBytes += copyFile(hmSettings, new File(settingsDir, "hmBackup_settings_result.xml"),
                            "settings/hmBackup_settings_result.xml", contents);
                }
            }

            File dataRoot = paths.deContext.getFilesDir().getParentFile();
            File sp = new File(dataRoot, "shared_prefs");
            if (sp.isDirectory()) {
                File[] prefs = sp.listFiles();
                if (prefs != null) {
                    for (int i = 0; i < prefs.length; i++) {
                        String n = prefs[i].getName();
                        if (prefs[i].isFile() && n.startsWith("bnr_") && n.endsWith(".xml")) {
                            totalBytes += copyFile(prefs[i], new File(prefsDir, n), "prefs/" + n, contents);
                        }
                    }
                }
            }
            File dbDir = new File(dataRoot, "databases");
            if (dbDir.isDirectory()) {
                File[] dbs = dbDir.listFiles();
                if (dbs != null) {
                    for (int i = 0; i < dbs.length; i++) {
                        String n = dbs[i].getName();
                        if (dbs[i].isFile() && n.startsWith("bnr_")) {
                            totalBytes += copyFile(dbs[i], new File(prefsDir, n), "prefs/" + n, contents);
                        }
                    }
                }
            }

            // Packages staged in CE files/lw-package-inbox/
            File inbox = new File(context.getFilesDir(), PACKAGE_INBOX);
            if (inbox.isDirectory()) {
                File[] pkgs = inbox.listFiles();
                if (pkgs != null) {
                    for (int i = 0; i < pkgs.length; i++) {
                        String n = pkgs[i].getName();
                        if (!pkgs[i].isFile()) {
                            continue;
                        }
                        if (!(n.endsWith(".wgt") || n.endsWith(".tpk") || n.endsWith(".WGT") || n.endsWith(".TPK"))) {
                            continue;
                        }
                        totalBytes += copyFile(pkgs[i], new File(packagesDir, n),
                                "packages/" + n, "packages", "inbox", contents);
                        packageCount++;
                    }
                }
            }

            boolean requiredOk = new File(layoutDir, "clocklist.xml").isFile()
                    && new File(layoutDir, "wapplist.xml").isFile()
                    && new File(settingsDir, "settings_result.xml").isFile();

            SimpleDateFormat iso = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US);
            iso.setTimeZone(TimeZone.getTimeZone("UTC"));
            String createdAt = iso.format(new Date());

            JSONObject manifest = new JSONObject();
            manifest.put("schemaVersion", 1);
            manifest.put("createdAt", createdAt);
            manifest.put("product", "legacy-wearable");
            JSONObject device = new JSONObject();
            device.put("model", paths.model);
            device.put("mac", paths.mac);
            device.put("id", paths.deviceId);
            manifest.put("device", device);
            manifest.put("package", context.getPackageName());
            JSONArray sources = new JSONArray();
            sources.put("live-de");
            if (packageCount > 0) {
                sources.put("package-inbox");
            }
            manifest.put("sources", sources);
            manifest.put("requiredOk", requiredOk);
            manifest.put("packageCount", packageCount);
            JSONArray missing = new JSONArray();
            if (!new File(layoutDir, "clocklist.xml").isFile()) {
                missing.put("layout/clocklist.xml");
            }
            if (!new File(layoutDir, "wapplist.xml").isFile()) {
                missing.put("layout/wapplist.xml");
            }
            if (!new File(settingsDir, "settings_result.xml").isFile()) {
                missing.put("settings/settings_result.xml");
            }
            manifest.put("missing", missing);
            JSONObject totals = new JSONObject();
            totals.put("fileCount", contents.length());
            totals.put("bytes", totalBytes);
            totals.put("packageCount", packageCount);
            manifest.put("totals", totals);
            manifest.put("contents", contents);

            writeUtf8(new File(out, "manifest.json"), manifest.toString(2));
            writeUtf8(new File(out, "SOURCE.txt"),
                    "Legacy Wearable phone backup\nCreated: " + createdAt
                            + "\nDevice: " + paths.model + " / " + paths.mac
                            + "\nFiles: " + contents.length() + "  Bytes: " + totalBytes
                            + "\nPackages: " + packageCount
                            + "\nRequired layout present: " + requiredOk + "\n");

            Log.i(TAG, "packed " + out.getName() + " files=" + contents.length()
                    + " bytes=" + totalBytes + " packages=" + packageCount
                    + " requiredOk=" + requiredOk);
            return new Result(out, requiredOk, createdAt, null);
        } catch (Exception e) {
            Log.e(TAG, "pack failed", e);
            return new Result(null, false, null, e.getMessage());
        }
    }

    /** Seed HM restore tree + live layout from an LW archive, then caller starts system restore. */
    public static String seedForRestore(Context context, File archiveDir) {
        try {
            DevicePaths paths = DevicePaths.resolve(context);
            if (paths == null) {
                return "No watch data folder on this phone.";
            }
            File layoutSrc = new File(archiveDir, "layout");
            File settingsSrc = new File(archiveDir, "settings");
            File prefsSrc = new File(archiveDir, "prefs");
            File packagesSrc = new File(archiveDir, "packages");

            if (layoutSrc.isDirectory()) {
                copyDirFiles(layoutSrc, paths.modelDir);
                // Stock restore / idle-clock lookup reads hmBackup; keep layout there too.
                if (paths.hmBackupModelDir != null) {
                    paths.hmBackupModelDir.mkdirs();
                    copyDirFiles(layoutSrc, paths.hmBackupModelDir);
                }
            }
            // Restore packages to outbox for Library / install path
            if (packagesSrc.isDirectory()) {
                File outbox = new File(context.getFilesDir(), PACKAGE_OUTBOX);
                if (outbox.exists()) {
                    deleteRecursive(outbox);
                }
                outbox.mkdirs();
                File[] pkgs = packagesSrc.listFiles();
                if (pkgs != null) {
                    for (int i = 0; i < pkgs.length; i++) {
                        if (pkgs[i].isFile()) {
                            copyFileRaw(pkgs[i], new File(outbox, pkgs[i].getName()));
                        }
                    }
                }
                Log.i(TAG, "restored packages to " + outbox.getAbsolutePath());
            }
            if (settingsSrc.isDirectory()) {
                copyDirFiles(settingsSrc, paths.modelDir);
                if (paths.hmBackupModelDir != null) {
                    paths.hmBackupModelDir.mkdirs();
                    File sr = new File(settingsSrc, "settings_result.xml");
                    if (sr.isFile()) {
                        copyFileRaw(sr, new File(paths.hmBackupModelDir, "settings_result.xml"));
                    }
                    File hmSr = new File(settingsSrc, "hmBackup_settings_result.xml");
                    if (hmSr.isFile()) {
                        copyFileRaw(hmSr, new File(paths.hmBackupModelDir, "settings_result.xml"));
                    }
                    // copy remaining settings into hmBackup model dir too
                    File[] sf = settingsSrc.listFiles();
                    if (sf != null) {
                        for (int i = 0; i < sf.length; i++) {
                            if (sf[i].isFile() && !sf[i].getName().startsWith("hmBackup_")) {
                                copyFileRaw(sf[i], new File(paths.hmBackupModelDir, sf[i].getName()));
                            }
                        }
                    }
                }
            }
            if (prefsSrc.isDirectory()) {
                File sp = new File(paths.deContext.getFilesDir().getParentFile(), "shared_prefs");
                sp.mkdirs();
                File[] pf = prefsSrc.listFiles();
                if (pf != null) {
                    for (int i = 0; i < pf.length; i++) {
                        String n = pf[i].getName();
                        if (pf[i].isFile() && n.endsWith(".xml") && !n.startsWith("hmBackup_")) {
                            copyFileRaw(pf[i], new File(sp, n));
                        }
                    }
                }
            }
            // Mark backup present so stock restore path enables
            try {
                Class<?> hmi = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
                Object inst = hmi.getMethod("getInstance").invoke(null);
                hmi.getMethod("updatePreference", String.class, String.class, String.class)
                        .invoke(inst, paths.mac, "backup_was_done", "true");
                hmi.getMethod("updatePreference", String.class, String.class, String.class)
                        .invoke(inst, paths.mac, "last_backup_time", String.valueOf(System.currentTimeMillis()));
            } catch (Exception e) {
                Log.w(TAG, "prefs mark failed: " + e.getMessage());
            }
            return null;
        } catch (Exception e) {
            Log.e(TAG, "seedForRestore failed", e);
            return e.getMessage();
        }
    }

    public static void startSystemRestore(Context context) throws Exception {
        Class<?> hmi = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
        Object inst = hmi.getMethod("getInstance").invoke(null);
        hmi.getMethod("startSystemRestore", int.class).invoke(inst, Integer.valueOf(7));
    }

    /**
     * Re-copy layout from an LW archive onto live DE + hmBackup (beats watch→phone sync).
     */
    public static void reseedLayout(Context context, File archiveDir) {
        try {
            DevicePaths paths = DevicePaths.resolve(context);
            if (paths == null || archiveDir == null) {
                return;
            }
            File layoutSrc = new File(archiveDir, "layout");
            if (!layoutSrc.isDirectory()) {
                return;
            }
            copyDirFiles(layoutSrc, paths.modelDir);
            if (paths.hmBackupModelDir != null) {
                paths.hmBackupModelDir.mkdirs();
                copyDirFiles(layoutSrc, paths.hmBackupModelDir);
            }
            Log.i(TAG, "reseedLayout ok → " + paths.modelDir.getAbsolutePath());
        } catch (Exception e) {
            Log.w(TAG, "reseedLayout failed: " + e.getMessage());
        }
    }

    /**
     * Push archived face order + active (IsShown) face to the watch via stock JSON messages.
     * 0x519 → sendClockOrderXml (reads clocklist_order.xml from disk)
     * 0x516 → reqSetIdleClock (active/idle package name)
     */
    public static void applyLayoutToWatch(Context context) {
        try {
            DevicePaths paths = DevicePaths.resolve(context);
            if (paths == null || paths.mac == null) {
                Log.w(TAG, "applyLayoutToWatch: no device paths");
                return;
            }
            Class<?> hmiCls = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
            Object hmi = hmiCls.getMethod("getInstance").invoke(null);
            java.lang.reflect.Method send = hmiCls.getMethod(
                    "sendJSONDataFromApp", String.class, int.class, String.class);

            // Order: stock path reads live clocklist_order.xml and sends to gear.
            send.invoke(hmi, paths.mac, Integer.valueOf(0x519), null);
            Log.i(TAG, "applyLayoutToWatch: sent 0x519 (clock order) for " + paths.mac);

            File clocklist = new File(paths.modelDir, "clocklist.xml");
            String idle = parseIdleClockPackage(clocklist);
            if (idle != null && idle.length() > 0) {
                send.invoke(hmi, paths.mac, Integer.valueOf(0x516), idle);
                Log.i(TAG, "applyLayoutToWatch: sent 0x516 idle=" + idle);
            } else {
                Log.w(TAG, "applyLayoutToWatch: no IsShown=true in clocklist.xml");
            }
        } catch (Exception e) {
            Log.e(TAG, "applyLayoutToWatch failed", e);
        }
    }

    /** Active face in clocklist.xml is the item with IsShown=true. */
    static String parseIdleClockPackage(File clocklistXml) {
        if (clocklistXml == null || !clocklistXml.isFile()) {
            return null;
        }
        try {
            byte[] raw = new byte[(int) Math.min(clocklistXml.length(), 2 * 1024 * 1024)];
            FileInputStream in = new FileInputStream(clocklistXml);
            int n;
            try {
                n = in.read(raw);
            } finally {
                in.close();
            }
            if (n <= 0) {
                return null;
            }
            String xml = new String(raw, 0, n, Charset.forName("UTF-8"));
            String lower = xml.toLowerCase(Locale.US);
            int shown = lower.indexOf("<isshown>true</isshown>");
            if (shown < 0) {
                return null;
            }
            // Walk backward within this <item>… for PackageName
            int itemStart = xml.lastIndexOf("<item>", shown);
            if (itemStart < 0) {
                itemStart = xml.lastIndexOf("<item", shown);
            }
            if (itemStart < 0) {
                itemStart = Math.max(0, shown - 800);
            }
            String slice = xml.substring(itemStart, shown);
            int pkgOpen = slice.lastIndexOf("<PackageName>");
            int pkgClose = slice.lastIndexOf("</PackageName>");
            if (pkgOpen < 0 || pkgClose <= pkgOpen) {
                // try case-insensitive elsewhere near shown
                int lo = lower.lastIndexOf("<packagename>", shown);
                int lc = lower.lastIndexOf("</packagename>", shown);
                if (lo >= 0 && lc > lo) {
                    return xml.substring(lo + "<packagename>".length(), lc).trim();
                }
                return null;
            }
            return slice.substring(pkgOpen + "<PackageName>".length(), pkgClose).trim();
        } catch (Exception e) {
            Log.w(TAG, "parseIdleClockPackage: " + e.getMessage());
            return null;
        }
    }

    private static long copyNamed(File srcDir, String name, File destDir, String category, JSONArray contents)
            throws Exception {
        File src = new File(srcDir, name);
        if (!src.isFile()) {
            return 0L;
        }
        return copyFile(src, new File(destDir, name), category + "/" + name, category, "live-de", contents);
    }

    private static long copyFile(File src, File dest, String rel, JSONArray contents) throws Exception {
        return copyFile(src, dest, rel,
                rel.indexOf('/') > 0 ? rel.substring(0, rel.indexOf('/')) : "other",
                "live-de", contents);
    }

    private static long copyFile(File src, File dest, String rel, String category, String source,
                                 JSONArray contents) throws Exception {
        copyFileRaw(src, dest);
        JSONObject row = new JSONObject();
        row.put("path", rel);
        row.put("category", category);
        row.put("bytes", dest.length());
        row.put("source", source);
        contents.put(row);
        return dest.length();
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

    /** Install one package on the watch (INSTALL_FROM_WATCHFACE = 7). */
    public static String installPackage(Context context, File packageFile) {
        if (packageFile == null || !packageFile.isFile()) {
            return "Package file missing";
        }
        try {
            DevicePaths paths = DevicePaths.resolve(context);
            String tag = paths != null ? paths.mac : "";
            Class<?> hmi = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
            Object inst = hmi.getMethod("getInstance").invoke(null);
            hmi.getMethod("installTizenAppWithId", String.class, String.class, int.class)
                    .invoke(inst, tag, packageFile.getAbsolutePath(), Integer.valueOf(7));
            Log.i(TAG, "installTizenAppWithId started for " + packageFile.getName());
            return null;
        } catch (Exception e) {
            Log.e(TAG, "installPackage failed", e);
            return e.getMessage();
        }
    }

    /**
     * Uninstall one on-watch package via stock PM.
     * {@code from}: GlobalConst UNINSTALL_FROM_* — clocks=2, wapps=3, ime=6, etc.
     */
    public static String uninstallPackage(Context context, String packageName, int from) {
        if (packageName == null || packageName.length() == 0) {
            return "Package name missing";
        }
        if (packageName.indexOf('/') >= 0 || packageName.indexOf('\\') >= 0
                || packageName.indexOf("..") >= 0) {
            return "Unsafe package name";
        }
        try {
            DevicePaths paths = DevicePaths.resolve(context);
            String deviceId = paths != null ? paths.mac : "";
            if (deviceId == null || deviceId.length() == 0) {
                return "Connect the watch first";
            }
            Class<?> hmi = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
            Object inst = hmi.getMethod("getInstance").invoke(null);
            String bindErr = ensureHostManagerBound(hmi, inst, context);
            if (bindErr != null) {
                return bindErr;
            }
            // Prefer uninstallApps (stock multi-uninstall UI path) — IUHostManager.uninstallApp
            // enforces DELETE_PACKAGES which sideload LW is not granted; uninstallApps does not.
            java.util.ArrayList list = new java.util.ArrayList();
            list.add(packageName);
            hmi.getMethod("uninstallApps", String.class, java.util.List.class, int.class)
                    .invoke(inst, deviceId, list, Integer.valueOf(from));
            Log.i(TAG, "uninstallApps started pkg=" + packageName + " from=" + from
                    + " device=" + deviceId);
            return null;
        } catch (Exception e) {
            Log.e(TAG, "uninstallPackage failed", e);
            return exceptionMessage(e);
        }
    }

    /** Ensure IUHostManager binder is up (null after cold :plugin start until LW UI binds). */
    private static String ensureHostManagerBound(Class<?> hmi, Object inst, Context context) {
        try {
            java.lang.reflect.Field binder = findField(hmi, "mIUHostManager");
            if (binder == null) {
                Log.e(TAG, "mIUHostManager field missing");
                return "Watch connection unavailable";
            }
            binder.setAccessible(true);
            if (binder.get(inst) != null) {
                return null;
            }
            Log.w(TAG, "mIUHostManager null — calling init()");
            try {
                hmi.getMethod("init", Context.class).invoke(inst, context.getApplicationContext());
            } catch (NoSuchMethodException ns) {
                // some builds keep init on the base class only
                Class<?> base = hmi.getSuperclass();
                if (base != null) {
                    base.getMethod("init", Context.class).invoke(inst, context.getApplicationContext());
                }
            }
            for (int i = 0; i < 50; i++) {
                if (binder.get(inst) != null) {
                    Log.i(TAG, "mIUHostManager bound after " + ((i + 1) * 100) + "ms");
                    return null;
                }
                try {
                    Thread.sleep(100);
                } catch (InterruptedException ie) {
                    break;
                }
            }
            return "Connect the watch and try again";
        } catch (Exception e) {
            Log.e(TAG, "bind check failed: " + exceptionMessage(e));
            return "Watch connection unavailable";
        }
    }

    private static java.lang.reflect.Field findField(Class<?> clz, String name) {
        Class<?> c = clz;
        while (c != null) {
            try {
                return c.getDeclaredField(name);
            } catch (NoSuchFieldException ignored) {
                c = c.getSuperclass();
            }
        }
        return null;
    }

    private static String exceptionMessage(Throwable e) {
        Throwable t = e;
        while (t.getCause() != null && t.getCause() != t) {
            t = t.getCause();
        }
        String m = t.getMessage();
        if (m == null || m.length() == 0) {
            m = t.getClass().getSimpleName();
        }
        return m;
    }

    private static void copyDirFiles(File srcDir, File destDir) throws Exception {
        destDir.mkdirs();
        File[] files = srcDir.listFiles();
        if (files == null) {
            return;
        }
        for (int i = 0; i < files.length; i++) {
            if (files[i].isFile() && !files[i].getName().startsWith("hmBackup_")) {
                copyFileRaw(files[i], new File(destDir, files[i].getName()));
            }
        }
    }

    private static void copyFileRaw(File src, File dest) throws Exception {
        FileInputStream in = new FileInputStream(src);
        try {
            FileOutputStream out = new FileOutputStream(dest);
            try {
                byte[] buf = new byte[8192];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                }
            } finally {
                out.close();
            }
        } finally {
            in.close();
        }
    }

    private static void writeUtf8(File f, String text) throws Exception {
        FileOutputStream out = new FileOutputStream(f);
        try {
            out.write(text.getBytes(Charset.forName("UTF-8")));
        } finally {
            out.close();
        }
    }

    static final class DevicePaths {
        final Context deContext;
        final String mac;
        final String model;
        final String deviceId;
        final File modelDir;
        final File hmBackupModelDir;

        DevicePaths(Context de, String mac, String model, File modelDir, File hmBackupModelDir) {
            this.deContext = de;
            this.mac = mac;
            this.model = model;
            this.deviceId = mac.replace(":", "").toLowerCase(Locale.US);
            this.modelDir = modelDir;
            this.hmBackupModelDir = hmBackupModelDir;
        }

        static DevicePaths resolve(Context context) {
            Context de = context.createDeviceProtectedStorageContext();
            File files = de.getFilesDir();
            if (files == null || !files.isDirectory()) {
                return null;
            }
            String mac = null;
            try {
                Class<?> utils = Class.forName("com.samsung.android.gearoplugin.util.HostManagerUtils");
                mac = (String) utils.getMethod("getCurrentDeviceID", Context.class).invoke(null, context);
            } catch (Exception ignored) {
            }
            File macDir = null;
            if (mac != null && mac.length() > 0) {
                macDir = new File(files, mac);
            }
            if (macDir == null || !macDir.isDirectory()) {
                File[] kids = files.listFiles();
                if (kids != null) {
                    for (int i = 0; i < kids.length; i++) {
                        if (kids[i].isDirectory() && kids[i].getName().indexOf(':') > 0) {
                            macDir = kids[i];
                            mac = kids[i].getName();
                            break;
                        }
                    }
                }
            }
            if (macDir == null || !macDir.isDirectory()) {
                return null;
            }
            File modelDir = null;
            String model = null;
            File[] sub = macDir.listFiles();
            if (sub != null) {
                for (int i = 0; i < sub.length; i++) {
                    if (sub[i].isDirectory() && sub[i].getName().startsWith("SM-")) {
                        modelDir = sub[i];
                        model = sub[i].getName();
                        break;
                    }
                }
            }
            if (modelDir == null) {
                // sometimes lists live directly under MAC
                if (new File(macDir, "clocklist.xml").isFile()) {
                    modelDir = macDir;
                    model = "unknown";
                } else {
                    return null;
                }
            }
            File hm = new File(macDir, "hmBackup");
            File hmModel = model != null && !model.equals("unknown")
                    ? new File(hm, model) : hm;
            return new DevicePaths(de, mac, model, modelDir, hmModel);
        }
    }
}
