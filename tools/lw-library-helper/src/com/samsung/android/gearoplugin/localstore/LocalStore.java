package com.samsung.android.gearoplugin.localstore;

import android.content.Context;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStreamWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Library backend: import, validate, remove, and rebuild {@code files/local_store}.
 *
 * <p>Copies use stream reads and writes. Preview icons are copied as bytes.
 * Callers that display a preview must decode with {@code BitmapFactory.decodeFile}
 * and pass the bitmap to Glide. Do not call {@code Glide.load(File)} or map the
 * file with {@code ByteBuffer}.
 *
 * <p>Install/uninstall to the watch are owned by {@code LwLibraryActions}
 * (via {@code LwArchivePacker}). {@link #setInstallStatus} only records
 * the outcome and never deletes the library copy.
 */
public final class LocalStore {
    private static final String TAG = "LocalStore";
    private static final Object LOCK = new Object();
    private static final int COPY_BUF = 8192;
    private static final long MAX_ICON_BYTES = 2L * 1024L * 1024L;
    private static final int MAX_INDEX_BYTES = 2 * 1024 * 1024;

    private LocalStore() {
    }

    public static ValidateResult importPackage(Context context, File source) {
        synchronized (LOCK) {
            if (context == null) {
                return ValidateResult.fail("missing context");
            }
            ValidateResult parsed = PackageArchiveParser.validate(source);
            if (!parsed.ok || parsed.record == null) {
                return parsed;
            }
            try {
                LocalStorePaths.ensureDirs(context);
                LocalPackageRecord rec = parsed.record;
                if (!isSafeChildName(rec.fileName)) {
                    return ValidateResult.fail("package id rejected");
                }
                File packages = LocalStorePaths.packagesDir(context);
                File dest = new File(packages, rec.fileName);
                File part = new File(packages, rec.fileName + ".importing");
                if (!copyFile(source, part)) {
                    deleteQuietly(part);
                    return ValidateResult.fail("copy failed");
                }
                if (dest.exists() && !dest.delete()) {
                    deleteQuietly(part);
                    return ValidateResult.fail("could not replace package");
                }
                if (!part.renameTo(dest)) {
                    if (!copyFile(part, dest)) {
                        deleteQuietly(part);
                        return ValidateResult.fail("could not replace package");
                    }
                    deleteQuietly(part);
                } else {
                    deleteQuietly(part);
                }

                rec.sizeBytes = dest.length();
                rec.fileName = dest.getName();
                String preview = extractPreview(dest, rec, LocalStorePaths.previewsDir(context));
                rec.previewFile = preview == null ? "" : preview;

                List<LocalPackageRecord> all = readIndexOrEmpty(context);
                LocalPackageRecord old = findIn(all, rec.id);
                if (old != null && old.addedAt > 0L) {
                    rec.addedAt = old.addedAt;
                } else {
                    rec.addedAt = System.currentTimeMillis();
                }
                // Bytes changed or this is a new row. Previous install status
                // described a different file, so clear it. Do not delete the
                // library copy if a later install fails.
                rec.lastInstallStatus = LocalPackageRecord.STATUS_NONE;
                rec.lastInstallError = "";
                rec.iconPath = "";
                upsert(all, rec);
                writeIndex(context, all);
                parsed.record = rec;
                return parsed;
            } catch (Exception ex) {
                Log.w(TAG, "import failed", ex);
                return ValidateResult.fail("import failed");
            }
        }
    }

    /** Deletes the library copy and index row. Does not uninstall from the watch. */
    public static boolean remove(Context context, String id) {
        synchronized (LOCK) {
            if (context == null || id == null || id.length() == 0) {
                return false;
            }
            try {
                List<LocalPackageRecord> all = readIndexOrEmpty(context);
                LocalPackageRecord rec = findIn(all, id);
                if (rec == null) {
                    return false;
                }
                deleteChild(LocalStorePaths.packagesDir(context), rec.fileName);
                deleteChild(LocalStorePaths.previewsDir(context), rec.previewFile);
                all.remove(rec);
                writeIndex(context, all);
                return true;
            } catch (Exception ex) {
                Log.w(TAG, "remove failed", ex);
                return false;
            }
        }
    }

    /**
     * Rebuilds {@code index.json} from {@code packages/}. Preserves
     * {@code addedAt} and install status when the same id and file size are
     * still present. Invalid archives stay in the index with
     * {@code type=unknown} and {@code lastInstallError} set, so the UI can
     * remove them.
     *
     * @return number of index rows written
     */
    public static int rebuild(Context context) {
        synchronized (LOCK) {
            if (context == null) {
                return 0;
            }
            try {
                LocalStorePaths.ensureDirs(context);
                List<LocalPackageRecord> previous = readIndexOrEmpty(context);
                HashMap<String, LocalPackageRecord> oldById = new HashMap<String, LocalPackageRecord>();
                for (int i = 0; i < previous.size(); i++) {
                    LocalPackageRecord r = previous.get(i);
                    if (r.id.length() > 0) {
                        oldById.put(r.id, r);
                    }
                }

                File[] files = LocalStorePaths.packagesDir(context).listFiles();
                ArrayList<File> candidates = new ArrayList<File>();
                if (files != null) {
                    for (int i = 0; i < files.length; i++) {
                        File f = files[i];
                        if (f == null || !f.isFile()) {
                            continue;
                        }
                        String ext = extensionOf(f.getName());
                        if ("wgt".equals(ext) || "tpk".equals(ext)) {
                            if (isSafeChildName(f.getName())) {
                                candidates.add(f);
                            }
                        }
                    }
                }
                Collections.sort(candidates, new Comparator<File>() {
                    @Override
                    public int compare(File a, File b) {
                        return a.getName().compareTo(b.getName());
                    }
                });

                LinkedHashMap<String, File> chosen = new LinkedHashMap<String, File>();
                HashMap<String, ValidateResult> parsed = new HashMap<String, ValidateResult>();
                ArrayList<LocalPackageRecord> invalid = new ArrayList<LocalPackageRecord>();

                for (int i = 0; i < candidates.size(); i++) {
                    File f = candidates.get(i);
                    ValidateResult vr = PackageArchiveParser.validate(f);
                    if (!vr.ok || vr.record == null) {
                        invalid.add(invalidRecord(f, vr.error, oldById));
                        continue;
                    }
                    String id = vr.record.id;
                    File existing = chosen.get(id);
                    if (existing == null || prefer(f, existing, id)) {
                        chosen.put(id, f);
                        parsed.put(id, vr);
                    } else {
                        Log.w(TAG, "duplicate package id " + id + " kept " + existing.getName());
                    }
                }

                ArrayList<LocalPackageRecord> next = new ArrayList<LocalPackageRecord>();
                for (String id : chosen.keySet()) {
                    File f = chosen.get(id);
                    ValidateResult vr = parsed.get(id);
                    LocalPackageRecord rec = vr.record;
                    rec.fileName = f.getName();
                    rec.sizeBytes = f.length();
                    LocalPackageRecord old = oldById.get(id);
                    boolean sameBytes = old != null
                            && old.sizeBytes == rec.sizeBytes
                            && f.getName().equals(old.fileName);
                    if (old != null && old.addedAt > 0L) {
                        rec.addedAt = old.addedAt;
                    } else {
                        rec.addedAt = f.lastModified();
                    }
                    if (sameBytes) {
                        rec.lastInstallStatus = normalizeStatus(old.lastInstallStatus);
                        rec.lastInstallError = old.lastInstallError == null ? "" : old.lastInstallError;
                        rec.previewFile = old.previewFile == null ? "" : old.previewFile;
                    } else {
                        rec.lastInstallStatus = LocalPackageRecord.STATUS_NONE;
                        rec.lastInstallError = "";
                        rec.previewFile = "";
                    }
                    if (!previewExists(context, rec.previewFile)) {
                        String extracted = extractPreview(f, rec, LocalStorePaths.previewsDir(context));
                        rec.previewFile = extracted == null ? "" : extracted;
                    }
                    rec.iconPath = "";
                    next.add(rec);
                }

                HashMap<String, String> usedIds = new HashMap<String, String>();
                for (int i = 0; i < next.size(); i++) {
                    usedIds.put(next.get(i).id, next.get(i).id);
                }
                for (int i = 0; i < invalid.size(); i++) {
                    LocalPackageRecord bad = invalid.get(i);
                    String id = bad.id;
                    int n = 2;
                    while (usedIds.containsKey(id)) {
                        id = bad.id + "-" + n;
                        n++;
                    }
                    bad.id = id;
                    usedIds.put(id, id);
                    next.add(bad);
                }

                writeIndex(context, next);
                sweepPreviews(context, next);
                return next.size();
            } catch (Exception ex) {
                Log.w(TAG, "rebuild failed", ex);
                return 0;
            }
        }
    }

    /** Index rows. Rebuilds once when the index is missing or unreadable. */
    public static List<LocalPackageRecord> list(Context context) {
        synchronized (LOCK) {
            if (context == null) {
                return new ArrayList<LocalPackageRecord>();
            }
            File index = LocalStorePaths.indexFile(context);
            if (!index.isFile()) {
                rebuild(context);
            }
            try {
                return readIndex(context);
            } catch (Exception ex) {
                Log.w(TAG, "index unreadable, rebuilding", ex);
                rebuild(context);
                try {
                    return readIndex(context);
                } catch (Exception again) {
                    Log.w(TAG, "index still unreadable", again);
                    return new ArrayList<LocalPackageRecord>();
                }
            }
        }
    }

    public static LocalPackageRecord find(Context context, String id) {
        if (id == null) {
            return null;
        }
        List<LocalPackageRecord> all = list(context);
        return findIn(all, id);
    }

    /** Package file for an index row, or null when the row or file is absent. */
    public static File packageFile(Context context, String id) {
        LocalPackageRecord rec = find(context, id);
        if (rec == null || !isSafeChildName(rec.fileName)) {
            return null;
        }
        File f = new File(LocalStorePaths.packagesDir(context), rec.fileName);
        return f.isFile() ? f : null;
    }

    /** Preview file for an index row, or null when none was stored. */
    public static File previewFile(Context context, String id) {
        LocalPackageRecord rec = find(context, id);
        if (rec == null || !isSafeChildName(rec.previewFile)) {
            return null;
        }
        File f = new File(LocalStorePaths.previewsDir(context), rec.previewFile);
        return f.isFile() ? f : null;
    }

    /**
     * Records an install outcome. Does not delete the package.
     * {@code status} must be {@code none}, {@code pending}, {@code success},
     * or {@code failed}.
     */
    public static boolean setInstallStatus(Context context, String id, String status, String error) {
        synchronized (LOCK) {
            if (context == null || id == null || !isAllowedStatus(status)) {
                return false;
            }
            try {
                List<LocalPackageRecord> all = readIndexOrEmpty(context);
                LocalPackageRecord rec = findIn(all, id);
                if (rec == null) {
                    return false;
                }
                rec.lastInstallStatus = status;
                rec.lastInstallError = error == null ? "" : error;
                writeIndex(context, all);
                return true;
            } catch (Exception ex) {
                Log.w(TAG, "setInstallStatus failed", ex);
                return false;
            }
        }
    }

    private static boolean previewExists(Context context, String previewFile) {
        if (!isSafeChildName(previewFile)) {
            return false;
        }
        return new File(LocalStorePaths.previewsDir(context), previewFile).isFile();
    }

    private static LocalPackageRecord invalidRecord(File f, String error, HashMap<String, LocalPackageRecord> oldById) {
        LocalPackageRecord bad = new LocalPackageRecord();
        bad.id = idFromFileName(f.getName());
        bad.name = f.getName();
        bad.fileName = f.getName();
        bad.type = LocalPackageRecord.TYPE_UNKNOWN;
        bad.sourceFormat = extensionOf(f.getName());
        bad.sizeBytes = f.length();
        bad.lastInstallStatus = LocalPackageRecord.STATUS_NONE;
        bad.lastInstallError = error == null ? "unreadable package" : error;
        LocalPackageRecord old = oldById.get(bad.id);
        if (old != null && old.addedAt > 0L) {
            bad.addedAt = old.addedAt;
        } else {
            bad.addedAt = f.lastModified();
        }
        return bad;
    }

    static String idFromFileName(String name) {
        String base = name;
        int dot = base.lastIndexOf('.');
        if (dot > 0) {
            base = base.substring(0, dot);
        }
        if (PackageArchiveParser.isSafeId(base)) {
            return base;
        }
        StringBuilder sb = new StringBuilder("file-");
        for (int i = 0; i < base.length() && sb.length() < 120; i++) {
            char c = base.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z')
                    || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9')
                    || c == '.' || c == '_' || c == '-';
            sb.append(ok ? c : '_');
        }
        String id = sb.toString();
        if (!PackageArchiveParser.isSafeId(id)) {
            return "file-unknown";
        }
        return id;
    }

    private static boolean prefer(File candidate, File current, String id) {
        boolean candCanon = isCanonicalName(candidate.getName(), id);
        boolean curCanon = isCanonicalName(current.getName(), id);
        if (candCanon && !curCanon) {
            return true;
        }
        if (curCanon && !candCanon) {
            return false;
        }
        return candidate.getName().compareTo(current.getName()) < 0;
    }

    private static boolean isCanonicalName(String name, String id) {
        return name.equals(id + ".wgt") || name.equals(id + ".tpk");
    }

    private static String normalizeStatus(String status) {
        if (isAllowedStatus(status)) {
            return status;
        }
        return LocalPackageRecord.STATUS_NONE;
    }

    static boolean isAllowedStatus(String status) {
        return LocalPackageRecord.STATUS_NONE.equals(status)
                || LocalPackageRecord.STATUS_PENDING.equals(status)
                || LocalPackageRecord.STATUS_SUCCESS.equals(status)
                || LocalPackageRecord.STATUS_FAILED.equals(status);
    }

    private static void upsert(List<LocalPackageRecord> all, LocalPackageRecord rec) {
        for (int i = 0; i < all.size(); i++) {
            if (rec.id.equals(all.get(i).id)) {
                all.set(i, rec);
                return;
            }
        }
        all.add(rec);
    }

    private static LocalPackageRecord findIn(List<LocalPackageRecord> all, String id) {
        if (all == null || id == null) {
            return null;
        }
        for (int i = 0; i < all.size(); i++) {
            LocalPackageRecord r = all.get(i);
            if (id.equals(r.id)) {
                return r;
            }
        }
        return null;
    }

    private static List<LocalPackageRecord> readIndexOrEmpty(Context context) {
        try {
            if (!LocalStorePaths.indexFile(context).isFile()) {
                return new ArrayList<LocalPackageRecord>();
            }
            return readIndex(context);
        } catch (Exception ex) {
            Log.w(TAG, "ignoring unreadable index", ex);
            return new ArrayList<LocalPackageRecord>();
        }
    }

    private static List<LocalPackageRecord> readIndex(Context context) throws Exception {
        File index = LocalStorePaths.indexFile(context);
        if (!index.isFile()) {
            return new ArrayList<LocalPackageRecord>();
        }
        if (index.length() > MAX_INDEX_BYTES) {
            throw new IOException("index too large");
        }
        String text = readText(index);
        JSONObject root = new JSONObject(text);
        JSONArray arr = root.optJSONArray("packages");
        ArrayList<LocalPackageRecord> out = new ArrayList<LocalPackageRecord>();
        if (arr == null) {
            return out;
        }
        for (int i = 0; i < arr.length(); i++) {
            JSONObject row = arr.optJSONObject(i);
            if (row == null) {
                continue;
            }
            LocalPackageRecord rec = LocalPackageRecord.fromJson(row);
            if (rec.id.length() == 0) {
                continue;
            }
            out.add(rec);
        }
        return out;
    }

    private static void writeIndex(Context context, List<LocalPackageRecord> records) throws Exception {
        LocalStorePaths.ensureDirs(context);
        JSONObject root = new JSONObject();
        root.put("schemaVersion", LocalStorePaths.SCHEMA_VERSION);
        root.put("updatedAt", System.currentTimeMillis());
        JSONArray arr = new JSONArray();
        for (int i = 0; i < records.size(); i++) {
            arr.put(records.get(i).toJson());
        }
        root.put("packages", arr);
        File index = LocalStorePaths.indexFile(context);
        File tmp = new File(index.getParentFile(), "index.json.writing");
        FileOutputStream fos = null;
        OutputStreamWriter writer = null;
        try {
            fos = new FileOutputStream(tmp);
            writer = new OutputStreamWriter(fos, "UTF-8");
            writer.write(root.toString(2));
            writer.flush();
            fos.getFD().sync();
        } finally {
            if (writer != null) {
                try {
                    writer.close();
                } catch (IOException ignored) {
                }
            } else if (fos != null) {
                try {
                    fos.close();
                } catch (IOException ignored) {
                }
            }
        }
        if (index.exists() && !index.delete()) {
            deleteQuietly(tmp);
            throw new IOException("could not replace index");
        }
        if (!tmp.renameTo(index)) {
            if (!copyFile(tmp, index)) {
                throw new IOException("could not replace index");
            }
            deleteQuietly(tmp);
        }
    }

    /**
     * Copies the archive's icon entry into {@code previews/} when the path
     * stays inside the zip. Returns the preview file name, or empty.
     */
    private static String extractPreview(File archive, LocalPackageRecord rec, File previewDir) {
        if (rec == null || rec.iconPath == null || rec.iconPath.length() == 0) {
            return "";
        }
        String icon = rec.iconPath.replace('\\', '/');
        while (icon.startsWith("./")) {
            icon = icon.substring(2);
        }
        if (icon.startsWith("/") || icon.indexOf("..") >= 0 || !isSafeZipPath(icon)) {
            Log.w(TAG, "skipping unsafe icon path");
            return "";
        }
        ZipFile zip = null;
        InputStream in = null;
        try {
            zip = new ZipFile(archive);
            ZipEntry entry = zip.getEntry(icon);
            if (entry == null || entry.isDirectory()) {
                return "";
            }
            long size = entry.getSize();
            if (size > MAX_ICON_BYTES) {
                return "";
            }
            String previewName = rec.id + previewExtension(icon);
            if (!isSafeChildName(previewName)) {
                return "";
            }
            previewDir.mkdirs();
            File out = new File(previewDir, previewName);
            File part = new File(previewDir, previewName + ".importing");
            in = zip.getInputStream(entry);
            if (!copyStreamLimited(in, part, MAX_ICON_BYTES)) {
                deleteQuietly(part);
                return "";
            }
            if (out.exists() && !out.delete()) {
                deleteQuietly(part);
                return "";
            }
            if (!part.renameTo(out)) {
                if (!copyFile(part, out)) {
                    deleteQuietly(part);
                    return "";
                }
                deleteQuietly(part);
            }
            return previewName;
        } catch (Exception ex) {
            Log.w(TAG, "preview extract skipped", ex);
            return "";
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
            if (zip != null) {
                try {
                    zip.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static boolean isSafeZipPath(String path) {
        if (path.length() == 0 || path.length() > 180) {
            return false;
        }
        String[] parts = path.split("/");
        for (int i = 0; i < parts.length; i++) {
            if (parts[i].length() == 0 || ".".equals(parts[i]) || "..".equals(parts[i])) {
                return false;
            }
        }
        return true;
    }

    private static String previewExtension(String iconPath) {
        String ext = extensionOf(iconPath);
        if ("jpg".equals(ext) || "jpeg".equals(ext)) {
            return ".jpg";
        }
        if ("webp".equals(ext)) {
            return ".webp";
        }
        if ("png".equals(ext)) {
            return ".png";
        }
        return ".png";
    }

    private static void sweepPreviews(Context context, List<LocalPackageRecord> records) {
        File dir = LocalStorePaths.previewsDir(context);
        File[] files = dir.listFiles();
        if (files == null) {
            return;
        }
        HashMap<String, String> keep = new HashMap<String, String>();
        for (int i = 0; i < records.size(); i++) {
            String name = records.get(i).previewFile;
            if (isSafeChildName(name)) {
                keep.put(name, name);
            }
        }
        for (int i = 0; i < files.length; i++) {
            File f = files[i];
            if (f == null || !f.isFile()) {
                continue;
            }
            if (!keep.containsKey(f.getName())) {
                deleteQuietly(f);
            }
        }
    }

    private static void deleteChild(File dir, String name) {
        if (!isSafeChildName(name)) {
            return;
        }
        deleteQuietly(new File(dir, name));
    }

    static boolean isSafeChildName(String name) {
        if (name == null || name.length() == 0 || name.length() > 180) {
            return false;
        }
        if (name.charAt(0) == '.') {
            return false;
        }
        if (name.indexOf('/') >= 0 || name.indexOf('\\') >= 0 || name.indexOf("..") >= 0) {
            return false;
        }
        return true;
    }

    private static String extensionOf(String name) {
        int dot = name.lastIndexOf('.');
        if (dot < 0 || dot == name.length() - 1) {
            return "";
        }
        return name.substring(dot + 1).toLowerCase(Locale.US);
    }

    static boolean copyFile(File src, File dst) {
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(dst);
            byte[] buf = new byte[COPY_BUF];
            int n;
            while ((n = in.read(buf)) >= 0) {
                out.write(buf, 0, n);
            }
            out.flush();
            return true;
        } catch (IOException ex) {
            Log.w(TAG, "copy failed", ex);
            return false;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
            if (out != null) {
                try {
                    out.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static boolean copyStreamLimited(InputStream in, File dst, long max) {
        FileOutputStream out = null;
        try {
            out = new FileOutputStream(dst);
            byte[] buf = new byte[COPY_BUF];
            long total = 0L;
            int n;
            while ((n = in.read(buf)) >= 0) {
                total += n;
                if (total > max) {
                    out.close();
                    out = null;
                    deleteQuietly(dst);
                    return false;
                }
                out.write(buf, 0, n);
            }
            out.flush();
            return true;
        } catch (IOException ex) {
            Log.w(TAG, "stream copy failed", ex);
            return false;
        } finally {
            if (out != null) {
                try {
                    out.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static String readText(File file) throws IOException {
        FileInputStream in = null;
        try {
            in = new FileInputStream(file);
            byte[] buf = new byte[4096];
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            int n;
            int total = 0;
            while ((n = in.read(buf)) >= 0) {
                total += n;
                if (total > MAX_INDEX_BYTES) {
                    throw new IOException("index too large");
                }
                bos.write(buf, 0, n);
            }
            return bos.toString("UTF-8");
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static void deleteQuietly(File file) {
        if (file != null && file.exists() && !file.delete()) {
            Log.w(TAG, "could not delete " + file.getName());
        }
    }
}
