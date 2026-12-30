package com.legacywearable.perm;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;

import java.util.ArrayList;
import java.util.List;

/**
 * Runtime permissions each suite component requests on first run.
 *
 * GATE = required before connecting (BT, location, notifications, phone state).
 * ASK_EXTRA = optional feature permissions (plugin only); denial must not block pairing.
 */
public final class LwRuntimePerms {
    private LwRuntimePerms() {}

    /**
     * Connect-blocking only. HMLaunch / startConnection / hasCritical use this.
     * Foreground location only.
     */
    public static final String[] GATE = new String[] {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.BLUETOOTH_SCAN",
            "android.permission.BLUETOOTH_ADVERTISE",
            "android.permission.ACCESS_FINE_LOCATION",
            "android.permission.ACCESS_COARSE_LOCATION",
            "android.permission.POST_NOTIFICATIONS",
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PHONE_NUMBERS"
    };

    /**
     * One-bite extras (Manager LwPerms). Denial must not block hasCritical / pairing.
     */
    public static final String[] ASK_EXTRA = new String[] {
            "android.permission.READ_CONTACTS",
            // SettingsJSONReceiver / GearContacts require WRITE as well as READ.
            "android.permission.WRITE_CONTACTS",
            "android.permission.GET_ACCOUNTS",
            "android.permission.READ_CALL_LOG",
            // HMApplication.canInitObserver requires READ+WRITE call log & contacts.
            "android.permission.WRITE_CALL_LOG",
            // Watch answer / reject / dial / outgoing-call broadcast.
            "android.permission.CALL_PHONE",
            "android.permission.ANSWER_PHONE_CALLS",
            "android.permission.PROCESS_OUTGOING_CALLS",
            "android.permission.READ_CALENDAR",
            "android.permission.WRITE_CALENDAR",
            "android.permission.RECORD_AUDIO",
            "android.permission.READ_MEDIA_IMAGES",
            "android.permission.READ_MEDIA_VIDEO",
            "android.permission.READ_MEDIA_AUDIO",
            "android.permission.READ_EXTERNAL_STORAGE"
    };

    /**
     * SMS asked only on gearoplugin, after the primary batch. SEND_SMS stays declared
     * but is not requested: Android blocks it for sideloaded apps and shows a denial dialog.
     */
    public static final String[] ASK_SMS = new String[] {
            "android.permission.READ_SMS",
            "android.permission.RECEIVE_SMS"
    };

    /** Ask UI set = GATE + ASK_EXTRA (no SMS). Prefer {@link #missingAsk} for Continue prompts. */
    public static final String[] CRITICAL = concat(GATE, ASK_EXTRA);

    private static String[] concat(String[] a, String[] b) {
        String[] out = new String[a.length + b.length];
        System.arraycopy(a, 0, out, 0, a.length);
        System.arraycopy(b, 0, out, a.length, b.length);
        return out;
    }

    /** True when connect-blocking GATE perms are granted for this package. */
    public static boolean hasCritical(Context ctx) {
        return missing(ctx, GATE).isEmpty();
    }

    /** Missing perms for the Continue / primary ask UI (GATE + extras; no SMS). */
    public static List<String> missingAsk(Context ctx) {
        return missing(ctx, CRITICAL);
    }

    /** Missing SMS perms (plugin-only; second ask after primary batch). */
    public static List<String> missingSms(Context ctx) {
        return missing(ctx, ASK_SMS);
    }

    /**
     * Cross-package GATE check (e.g. gearoplugin before SAP — accessory needs BT).
     * Must mirror {@link #missing} filters to avoid a redirect loop.
     */
    public static boolean packageHasCritical(Context ctx, String packageName) {
        if (ctx == null || packageName == null) return false;
        PackageManager pm = ctx.getPackageManager();
        java.util.HashSet<String> declared = declaredFor(pm, packageName);
        for (String p : GATE) {
            if (p == null) continue;
            if (!appliesToPackage(packageName, p)) continue;
            if (!declared.isEmpty() && !declared.contains(p)) continue;
            try {
                if (pm.checkPermission(p, packageName) != PackageManager.PERMISSION_GRANTED) {
                    return false;
                }
            } catch (Exception e) {
                return false;
            }
        }
        return true;
    }

    public static List<String> missing(Context ctx, String[] wanted) {
        List<String> out = new ArrayList<String>();
        if (ctx == null || wanted == null) return out;
        String pkg = ctx.getPackageName();
        java.util.HashSet<String> declared = declaredDangerous(ctx);
        for (String p : wanted) {
            if (p == null) continue;
            if (!appliesToPackage(pkg, p)) continue;
            if (!declared.isEmpty() && !declared.contains(p)) continue;
            if (ctx.checkSelfPermission(p) != PackageManager.PERMISSION_GRANTED) {
                out.add(p);
            }
        }
        return out;
    }

    /** Shared API / accessory filters for GATE and ask lists. */
    private static boolean appliesToPackage(String packageName, String p) {
        if ("android.permission.POST_NOTIFICATIONS".equals(p) && Build.VERSION.SDK_INT < 33) {
            return false;
        }
        if (Build.VERSION.SDK_INT < 31 && p.startsWith("android.permission.BLUETOOTH_")) {
            return false;
        }
        if (p.startsWith("android.permission.READ_MEDIA_") && Build.VERSION.SDK_INT < 33) {
            return false;
        }
        if ("android.permission.READ_EXTERNAL_STORAGE".equals(p) && Build.VERSION.SDK_INT >= 33) {
            return false;
        }
        if ("com.legacywearable.gearoplugin".equals(packageName)) {
            return true;
        }
        // Feature permissions are only used inside the plugin.
        if (p.contains("SMS")) return false;
        for (String extra : ASK_EXTRA) {
            if (extra.equals(p)) return false;
        }
        // Accessory SAP: BT + location (+ notifications) only.
        if ("com.legacywearable.accessory".equals(packageName) && p.contains("PHONE")) {
            return false;
        }
        return true;
    }

    private static java.util.HashSet<String> declaredDangerous(Context ctx) {
        try {
            return declaredFor(ctx.getPackageManager(), ctx.getPackageName());
        } catch (Exception e) {
            return new java.util.HashSet<String>();
        }
    }

    private static java.util.HashSet<String> declaredFor(PackageManager pm, String packageName) {
        java.util.HashSet<String> set = new java.util.HashSet<String>();
        try {
            String[] req = pm.getPackageInfo(packageName, PackageManager.GET_PERMISSIONS)
                    .requestedPermissions;
            if (req != null) {
                for (String p : req) {
                    if (p != null) set.add(p);
                }
            }
        } catch (Exception ignored) {}
        return set;
    }
}
