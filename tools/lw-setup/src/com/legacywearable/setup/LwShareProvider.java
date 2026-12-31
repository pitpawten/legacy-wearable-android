package com.legacywearable.setup;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.webkit.MimeTypeMap;

import java.io.File;
import java.io.FileNotFoundException;

/** Minimal cache file provider for support-log share (no androidx dependency). */
public final class LwShareProvider extends ContentProvider {
    static final String AUTHORITY = "com.legacywearable.setup.fileprovider";
    private static final String CACHE_SUBDIR = "lw-support-logs";

    static File exportDir(Context context) {
        File d = new File(context.getCacheDir(), CACHE_SUBDIR);
        if (!d.exists() && !d.mkdirs()) {
            throw new IllegalStateException("cannot create share dir");
        }
        return d;
    }

    static Uri uriForFile(File file) {
        String name = file.getName();
        if (name.contains("..") || name.contains("/") || name.contains("\\")) {
            throw new IllegalArgumentException("bad file name");
        }
        return Uri.parse("content://" + AUTHORITY + "/" + CACHE_SUBDIR + "/" + name);
    }

    @Override
    public boolean onCreate() {
        return true;
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        if (!"r".equals(mode)) {
            throw new FileNotFoundException("read only");
        }
        if (uri == null || !AUTHORITY.equals(uri.getAuthority())) {
            throw new FileNotFoundException("bad authority");
        }
        java.util.List<String> segs = uri.getPathSegments();
        if (segs == null || segs.size() != 2 || !CACHE_SUBDIR.equals(segs.get(0))) {
            throw new FileNotFoundException("bad path");
        }
        String name = segs.get(1);
        File target = new File(exportDir(getContext()), name);
        if (!target.isFile()) {
            throw new FileNotFoundException(target.getAbsolutePath());
        }
        return ParcelFileDescriptor.open(target, ParcelFileDescriptor.MODE_READ_ONLY);
    }

    @Override
    public String getType(Uri uri) {
        String ext = MimeTypeMap.getFileExtensionFromUrl(uri.toString());
        String mime = MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext);
        return mime != null ? mime : "application/octet-stream";
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs,
            String sortOrder) {
        return null;
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        return null;
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        return 0;
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        return 0;
    }
}