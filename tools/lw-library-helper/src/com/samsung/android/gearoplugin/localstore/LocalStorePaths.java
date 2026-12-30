package com.samsung.android.gearoplugin.localstore;

import android.content.Context;

import java.io.File;

/**
 * On-disk layout under the app files directory (no shared storage, no root):
 *
 * <pre>
 * files/local_store/
 *   index.json
 *   packages/
 *   previews/
 * </pre>
 *
 * Import copies into {@code packages/}. {@code index.json} is the UI source of
 * truth and can be rebuilt by scanning {@code packages/}.
 */
public final class LocalStorePaths {
    public static final String DIR_ROOT = "local_store";
    public static final String DIR_PACKAGES = "packages";
    public static final String DIR_PREVIEWS = "previews";
    public static final String INDEX_FILE = "index.json";
    public static final int SCHEMA_VERSION = 1;
    /** Refuse archives larger than this before any copy. 80 MiB. */
    public static final long MAX_PACKAGE_BYTES = 80L * 1024L * 1024L;

    private LocalStorePaths() {
    }

    public static File root(Context context) {
        return new File(context.getFilesDir(), DIR_ROOT);
    }

    public static File packagesDir(Context context) {
        return new File(root(context), DIR_PACKAGES);
    }

    public static File previewsDir(Context context) {
        return new File(root(context), DIR_PREVIEWS);
    }

    public static File indexFile(Context context) {
        return new File(root(context), INDEX_FILE);
    }

    public static void ensureDirs(Context context) {
        packagesDir(context).mkdirs();
        previewsDir(context).mkdirs();
    }
}
