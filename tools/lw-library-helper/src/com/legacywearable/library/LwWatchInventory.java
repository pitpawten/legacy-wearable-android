package com.legacywearable.library;

import android.content.Context;
import android.util.Log;

import java.io.File;
import java.io.FileInputStream;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Reads live DE watch package lists.
 * Faces → clocklist.xml; apps → wapplist.xml; IME → imelist.xml (Apps filter).
 */
public final class LwWatchInventory {
    private static final String TAG = "LwWatchInventory";
    /** Attribute form: PackageName="…" */
    private static final Pattern PKG_ATTR = Pattern.compile(
            "Package(?:Name)?\\s*=\\s*\"([^\"]+)\"", Pattern.CASE_INSENSITIVE);
    private static final Pattern APPID_ATTR = Pattern.compile(
            "AppId\\s*=\\s*\"([^\"]+)\"", Pattern.CASE_INSENSITIVE);
    private static final Pattern NAME_ATTR = Pattern.compile(
            "(?:AppName|ClockName|Name)\\s*=\\s*\"([^\"]+)\"", Pattern.CASE_INSENSITIVE);
    /** Element form used by live clocklist/wapplist: <PackageName>…</PackageName> */
    private static final Pattern PKG_ELEM = Pattern.compile(
            "<PackageName>\\s*([^<]+?)\\s*</PackageName>", Pattern.CASE_INSENSITIVE);
    private static final Pattern APPID_ELEM = Pattern.compile(
            "<AppId>\\s*([^<]+?)\\s*</AppId>", Pattern.CASE_INSENSITIVE);
    private static final Pattern NAME_ELEM = Pattern.compile(
            "<(?:AppName|ClockName|Name)>\\s*([^<]+?)\\s*</(?:AppName|ClockName|Name)>",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern PRELOAD_ELEM = Pattern.compile(
            "<PreLoad>\\s*([^<]+?)\\s*</PreLoad>", Pattern.CASE_INSENSITIVE);
    private static final Pattern REMOVABLE_ELEM = Pattern.compile(
            "<IsRemovable>\\s*([^<]+?)\\s*</IsRemovable>", Pattern.CASE_INSENSITIVE);

    public static final String KIND_FACE = "face";
    public static final String KIND_APP = "app";
    public static final String KIND_IME = "ime";

    public static final class Entry {
        public final String id;
        public final String name;
        public final String kind;
        /** Built-in / factory content — Store cannot restock after uninstall. */
        public final boolean preload;
        public final boolean removable;

        Entry(String id, String name, String kind, boolean preload, boolean removable) {
            this.id = id;
            this.name = name == null || name.length() == 0 ? id : name;
            this.kind = kind;
            this.preload = preload;
            this.removable = removable;
        }
    }

    private LwWatchInventory() {}

    /** packageId → Entry from clocklist ∪ wapplist ∪ imelist. */
    public static Map<String, Entry> load(Context context) {
        HashMap<String, Entry> out = new HashMap<String, Entry>();
        File modelDir = resolveModelDir(context);
        if (modelDir == null) {
            return out;
        }
        parseList(new File(modelDir, "clocklist.xml"), KIND_FACE, out);
        parseList(new File(modelDir, "wapplist.xml"), KIND_APP, out);
        parseList(new File(modelDir, "imelist.xml"), KIND_IME, out);
        return out;
    }

    public static Set<String> installedIds(Context context) {
        return new HashSet<String>(load(context).keySet());
    }

    /** UNINSTALL_FROM_* for uninstallApps. */
    public static int uninstallFrom(String kind) {
        if (KIND_FACE.equals(kind)) {
            return 2; // UNINSTALL_FROM_CLOCKS
        }
        if (KIND_IME.equals(kind)) {
            return 6; // UNINSTALL_FROM_IME
        }
        return 3; // UNINSTALL_FROM_WAPPS
    }

    public static boolean isConnected(Context context) {
        try {
            Class<?> hmi = Class.forName("com.samsung.android.gearoplugin.HostManagerInterface");
            Object inst = hmi.getMethod("getInstance").invoke(null);
            String deviceId = currentDeviceId(context);
            if (deviceId == null || deviceId.length() == 0) {
                return false;
            }
            Method m = hmi.getMethod("isConnected", String.class);
            Object r = m.invoke(inst, deviceId);
            return r instanceof Boolean && ((Boolean) r).booleanValue();
        } catch (Exception e) {
            Log.w(TAG, "isConnected failed", e);
            return false;
        }
    }

    static String currentDeviceId(Context context) {
        try {
            Class<?> utils = Class.forName("com.samsung.android.gearoplugin.util.HostManagerUtils");
            return (String) utils.getMethod("getCurrentDeviceID", Context.class).invoke(null, context);
        } catch (Exception e) {
            return "";
        }
    }

    private static File resolveModelDir(Context context) {
        try {
            // DevicePaths is package-private; duplicate light resolution.
            Context de = context.createDeviceProtectedStorageContext();
            File files = de.getFilesDir();
            if (files == null || !files.isDirectory()) {
                return null;
            }
            String mac = currentDeviceId(context);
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
                            break;
                        }
                    }
                }
            }
            if (macDir == null || !macDir.isDirectory()) {
                return null;
            }
            File[] sub = macDir.listFiles();
            if (sub != null) {
                for (int i = 0; i < sub.length; i++) {
                    if (sub[i].isDirectory() && sub[i].getName().startsWith("SM-")) {
                        return sub[i];
                    }
                }
            }
            if (new File(macDir, "clocklist.xml").isFile()) {
                return macDir;
            }
        } catch (Exception e) {
            Log.w(TAG, "resolveModelDir failed", e);
        }
        return null;
    }

    private static void parseList(File xml, String kind, Map<String, Entry> out) {
        if (xml == null || !xml.isFile()) {
            return;
        }
        String text = readCapped(xml, 2 * 1024 * 1024);
        if (text == null || text.length() == 0) {
            return;
        }
        // Live DE lists use <item>…<PackageName>…</PackageName>… (element text).
        // Split on <item only — avoid matching <Clock root or <AppCategory.
        String[] chunks = text.split("(?i)<item\\b");
        for (int i = 0; i < chunks.length; i++) {
            String chunk = chunks[i];
            String id = firstMatch(PKG_ELEM, chunk);
            if (id.length() == 0) {
                id = firstMatch(PKG_ATTR, chunk);
            }
            if (id.length() == 0) {
                id = firstMatch(APPID_ELEM, chunk);
            }
            if (id.length() == 0) {
                id = firstMatch(APPID_ATTR, chunk);
            }
            id = unescapeXml(id).trim();
            if (id.length() == 0 || id.indexOf('.') < 0) {
                continue;
            }
            if (out.containsKey(id)) {
                continue;
            }
            String name = firstMatch(NAME_ELEM, chunk);
            if (name.length() == 0) {
                name = firstMatch(NAME_ATTR, chunk);
            }
            name = unescapeXml(name).trim();
            boolean preload = parseBool(firstMatch(PRELOAD_ELEM, chunk), false);
            // Faces omit IsRemovable; treat missing as removable unless preload.
            boolean removable = parseBool(firstMatch(REMOVABLE_ELEM, chunk), !preload);
            out.put(id, new Entry(id, name, kind, preload, removable));
        }
        Log.i(TAG, "parsed " + kind + " entries now total=" + out.size()
                + " from " + (xml != null ? xml.getName() : "?"));
    }

    private static boolean parseBool(String raw, boolean defaultValue) {
        if (raw == null || raw.length() == 0) {
            return defaultValue;
        }
        String s = raw.trim().toLowerCase(Locale.US);
        if ("true".equals(s) || "1".equals(s) || "yes".equals(s)) {
            return true;
        }
        if ("false".equals(s) || "0".equals(s) || "no".equals(s)) {
            return false;
        }
        return defaultValue;
    }

    private static String firstMatch(Pattern p, String s) {
        Matcher m = p.matcher(s);
        if (m.find()) {
            return m.group(1).trim();
        }
        return "";
    }

    private static String unescapeXml(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("&amp;", "&").replace("&lt;", "<").replace("&gt;", ">")
                .replace("&quot;", "\"").replace("&apos;", "'");
    }

    private static String readCapped(File file, int max) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(file);
            byte[] buf = new byte[4096];
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            int n;
            int total = 0;
            while ((n = in.read(buf)) >= 0) {
                total += n;
                if (total > max) {
                    break;
                }
                bos.write(buf, 0, n);
            }
            return bos.toString("UTF-8");
        } catch (Exception e) {
            Log.w(TAG, "read failed " + file.getName(), e);
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
        }
    }
}
