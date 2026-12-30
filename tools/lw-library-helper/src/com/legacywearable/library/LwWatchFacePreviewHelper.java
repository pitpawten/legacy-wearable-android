package com.legacywearable.library;

import android.content.Context;
import android.util.Log;

import com.samsung.android.gearoplugin.localstore.LocalStore;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;

/**
 * Phone-side heal for My Watch Faces thumbnails. Runs only when the stock
 * ImageFileName path is still missing after APK/asset seed. Copies an existing
 * PNG into that path; never overwrites a non-empty dest and never invents a
 * preview from the watch.
 */
public final class LwWatchFacePreviewHelper {
    private static final String TAG = "LwWatchFacePreview";

    private LwWatchFacePreviewHelper() {}

    public static void healPrimaryPath(Context context, String primaryPath, String packageName) {
        if (context == null || primaryPath == null || primaryPath.length() == 0) {
            return;
        }
        File dest = new File(primaryPath);
        if (isUsablePng(dest)) {
            return;
        }
        File src = findFallback(context, dest, packageName);
        if (src == null) {
            return;
        }
        if (copyIfDestMissing(src, dest)) {
            Log.i(TAG, "healed " + dest.getName() + " from " + src.getAbsolutePath());
        }
    }

    public static void healClockList(Context context, ArrayList<?> clocks) {
        if (context == null || clocks == null || clocks.isEmpty()) {
            return;
        }
        String deviceFolder = deviceFolder(context);
        if (deviceFolder == null || deviceFolder.length() == 0) {
            return;
        }
        int healed = 0;
        for (int i = 0; i < clocks.size(); i++) {
            Object row = clocks.get(i);
            if (row == null) {
                continue;
            }
            try {
                Object pre = row.getClass().getMethod("getPreloadedState").invoke(row);
                if (Boolean.TRUE.equals(pre)) {
                    continue;
                }
            } catch (Throwable ignored) {
            }
            String image = invokeString(row, "getClockImageName");
            if (image == null || image.length() == 0) {
                continue;
            }
            File dest = new File(deviceFolder, image);
            if (isUsablePng(dest)) {
                continue;
            }
            healPrimaryPath(context, dest.getAbsolutePath(), invokeString(row, "getPackageName"));
            if (isUsablePng(dest)) {
                healed++;
            }
        }
        if (healed > 0) {
            Log.i(TAG, "onResume healed " + healed + " missing 3rd-party preview(s)");
        }
    }

    private static File findFallback(Context context, File dest, String packageName) {
        String imageName = dest.getName();
        File deviceDir = dest.getParentFile();
        String pkgPng = packagePng(packageName);

        File hit = firstUsable(
                pkgPng == null || deviceDir == null ? null : new File(deviceDir, pkgPng),
                dest);
        if (hit != null) {
            return hit;
        }

        File cacheDir = clockCacheDir(context);
        if (cacheDir != null) {
            hit = firstUsable(pkgPng == null ? null : new File(cacheDir, pkgPng), dest);
            if (hit != null) {
                return hit;
            }
            hit = firstUsable(new File(cacheDir, imageName), dest);
            if (hit != null) {
                return hit;
            }
        }

        if (deviceDir != null) {
            File previewDir = new File(deviceDir, "clock_preview");
            hit = firstUsable(new File(previewDir, imageName), dest);
            if (hit != null) {
                return hit;
            }
            hit = firstUsable(pkgPng == null ? null : new File(previewDir, pkgPng), dest);
            if (hit != null) {
                return hit;
            }
        }

        if (packageName != null && packageName.length() > 0) {
            try {
                File lib = LocalStore.previewFile(context, packageName);
                if (isUsablePng(lib) && !sameFile(lib, dest)) {
                    return lib;
                }
            } catch (Throwable t) {
                Log.w(TAG, "Library preview lookup failed", t);
            }
        }
        return null;
    }

    private static File firstUsable(File candidate, File dest) {
        if (isUsablePng(candidate) && !sameFile(candidate, dest)) {
            return candidate;
        }
        return null;
    }

    private static boolean isUsablePng(File f) {
        return f != null && f.isFile() && f.length() > 0;
    }

    private static boolean sameFile(File a, File b) {
        if (a == null || b == null) {
            return false;
        }
        try {
            return a.getCanonicalPath().equals(b.getCanonicalPath());
        } catch (IOException e) {
            return a.getAbsolutePath().equals(b.getAbsolutePath());
        }
    }

    private static String packagePng(String packageName) {
        if (packageName == null || packageName.length() == 0) {
            return null;
        }
        return packageName + ".png";
    }

    private static String invokeString(Object target, String method) {
        try {
            Object v = target.getClass().getMethod(method).invoke(target);
            return v instanceof String ? (String) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static String deviceFolder(Context context) {
        try {
            Class<?> cu = Class.forName(
                    "com.samsung.android.gearoplugin.activity.clocks.ClockUtils");
            return (String) cu.getMethod("getGMDeviceFolderFullPath", Context.class)
                    .invoke(null, context);
        } catch (Throwable t) {
            return null;
        }
    }

    private static File clockCacheDir(Context context) {
        try {
            Class<?> hu = Class.forName("com.samsung.android.gearoplugin.util.HostManagerUtils");
            String deviceId = (String) hu.getMethod("getCurrentDeviceID", Context.class)
                    .invoke(null, context);
            if (deviceId == null || deviceId.length() == 0) {
                return null;
            }
            Class<?> cu = Class.forName("com.samsung.android.hostmanager.utils.ClockUtils");
            String path = (String) cu.getMethod(
                    "getClockRscCacheFolderFullPath", Context.class, String.class)
                    .invoke(null, context, deviceId);
            if (path == null || path.length() == 0) {
                return null;
            }
            return new File(path);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean copyIfDestMissing(File src, File dest) {
        if (!isUsablePng(src) || dest == null) {
            return false;
        }
        if (isUsablePng(dest)) {
            return false;
        }
        File parent = dest.getParentFile();
        if (parent != null && !parent.exists() && !parent.mkdirs()) {
            return false;
        }
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(dest);
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.flush();
            return isUsablePng(dest);
        } catch (IOException e) {
            Log.w(TAG, "copy failed " + src.getName() + " -> " + dest.getAbsolutePath(), e);
            if (dest.exists() && dest.length() == 0) {
                dest.delete();
            }
            return false;
        } finally {
            closeQuiet(in);
            closeQuiet(out);
        }
    }

    private static void closeQuiet(java.io.Closeable c) {
        if (c == null) {
            return;
        }
        try {
            c.close();
        } catch (IOException ignored) {
        }
    }
}
