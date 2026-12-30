package com.legacywearable.library;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import android.widget.Toast;

import com.legacywearable.bnr.LwArchivePacker;
import com.samsung.android.gearoplugin.localstore.LocalPackageRecord;
import com.samsung.android.gearoplugin.localstore.LocalStore;
import com.samsung.android.gearoplugin.localstore.ValidateResult;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;

/**
 * Watch install/uninstall + library remove/export/import.
 * Install: installTizenAppWithId(..., 7). Uninstall: uninstallApps(..., from=2|3|6).
 */
public final class LwLibraryActions {
    private static final String TAG = "LwLibraryActions";
    public static final int REQ_IMPORT = 0x4C57; // 'LW'
    public static final int REQ_EXPORT_CREATE = 0x4C58;
    private static final String FILE_PROVIDER_AUTH = "com.legacywearable.gearoplugin.fileprovider";

    private LwLibraryActions() {}

    public static String install(Context context, LwLibraryRow row) {
        if (row == null || row.id == null) {
            return "Nothing to install";
        }
        if (!LwWatchInventory.isConnected(context)) {
            return "Connect the watch first";
        }
        if (LwLibraryRow.STATE_WATCH.equals(row.state)) {
            return "No library file (on watch only)";
        }
        File pkg = LocalStore.packageFile(context, row.id);
        if (pkg == null) {
            return "Package file missing from library";
        }
        LocalStore.setInstallStatus(context, row.id, LocalPackageRecord.STATUS_PENDING, "");
        String err = LwArchivePacker.installPackage(context, pkg);
        if (err != null) {
            LocalStore.setInstallStatus(context, row.id, LocalPackageRecord.STATUS_FAILED, err);
            return err;
        }
        LocalStore.setInstallStatus(context, row.id, LocalPackageRecord.STATUS_PENDING,
                "install started");
        return null;
    }

    public static String uninstall(Context context, LwLibraryRow row) {
        if (row == null || row.id == null) {
            return "Nothing to uninstall";
        }
        if (!LwWatchInventory.isConnected(context)) {
            return "Connect the watch first";
        }
        if (LwLibraryRow.STATE_PHONE.equals(row.state)) {
            return "Not installed on watch";
        }
        String kind = row.watchKind;
        if (kind == null || kind.length() == 0) {
            kind = row.isFace() ? LwWatchInventory.KIND_FACE : LwWatchInventory.KIND_APP;
        }
        int from = LwWatchInventory.uninstallFrom(kind);
        return LwArchivePacker.uninstallPackage(context, row.id, from);
    }

    public static boolean removeFromLibrary(Context context, LwLibraryRow row) {
        if (row == null || row.id == null || row.record == null) {
            return false;
        }
        return LocalStore.remove(context, row.id);
    }

    public static String export(Context context, LwLibraryRow row) {
        if (row == null || row.id == null) {
            return "Nothing to export";
        }
        File pkg = LocalStore.packageFile(context, row.id);
        if (pkg == null) {
            return "No library file to export";
        }
        try {
            Class<?> fp = Class.forName("androidx.core.content.FileProvider");
            Method m = fp.getMethod("getUriForFile", Context.class, String.class, File.class);
            Uri uri = (Uri) m.invoke(null, context, FILE_PROVIDER_AUTH, pkg);
            Intent share = new Intent(Intent.ACTION_SEND);
            share.setType("application/octet-stream");
            share.putExtra(Intent.EXTRA_STREAM, uri);
            share.putExtra(Intent.EXTRA_SUBJECT, pkg.getName());
            share.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            Intent chooser = Intent.createChooser(share, "Export package");
            chooser.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(chooser);
            return null;
        } catch (Exception e) {
            Log.e(TAG, "export failed", e);
            return e.getMessage() != null ? e.getMessage() : "Export failed";
        }
    }

    /**
     * Launch SAF picker. Prefer {@code fragment.startActivityForResult} so
     * FragmentActivity delivers the result — HMSecondFragmentActivity only
     * forwards activity-level results to ManageWatchfacesFragment.
     */
    public static void startImport(Object fragment, Activity activity) {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        try {
            if (fragment != null) {
                Method m = null;
                Class<?> c = fragment.getClass();
                while (c != null && m == null) {
                    try {
                        m = c.getDeclaredMethod("startActivityForResult", Intent.class, int.class);
                    } catch (NoSuchMethodException ignored) {
                        c = c.getSuperclass();
                    }
                }
                if (m != null) {
                    m.setAccessible(true);
                    m.invoke(fragment, i, Integer.valueOf(REQ_IMPORT));
                    Log.i(TAG, "startImport via fragment.startActivityForResult req=" + REQ_IMPORT);
                    return;
                }
            }
            if (activity != null) {
                activity.startActivityForResult(i, REQ_IMPORT);
                Log.i(TAG, "startImport via activity.startActivityForResult req=" + REQ_IMPORT);
                return;
            }
            Log.e(TAG, "startImport: no fragment or activity");
        } catch (Exception e) {
            Log.e(TAG, "startImport failed", e);
            Context ctx = activity != null ? activity : null;
            if (ctx != null) {
                Toast.makeText(ctx, "Cannot open file picker", Toast.LENGTH_SHORT).show();
            }
        }
    }

    public static final class ImportSummary {
        public int ok;
        public int fail;
        public String lastError = "";
    }

    /** Handles SAF multi-select into local_store. */
    public static ImportSummary handleImportResult(Context context, Intent data) {
        ImportSummary sum = new ImportSummary();
        if (context == null || data == null) {
            sum.lastError = "no data";
            return sum;
        }
        ArrayList<Uri> uris = new ArrayList<Uri>();
        if (data.getClipData() != null) {
            int n = data.getClipData().getItemCount();
            for (int i = 0; i < n; i++) {
                Uri u = data.getClipData().getItemAt(i).getUri();
                if (u != null) {
                    uris.add(u);
                }
            }
        } else if (data.getData() != null) {
            uris.add(data.getData());
        }
        Log.i(TAG, "handleImportResult uris=" + uris.size());
        if (uris.isEmpty()) {
            sum.lastError = "no file selected";
            return sum;
        }
        for (int i = 0; i < uris.size(); i++) {
            String err = importUri(context, uris.get(i));
            if (err == null) {
                sum.ok++;
            } else {
                sum.fail++;
                sum.lastError = err;
                Log.w(TAG, "import fail: " + err);
            }
        }
        return sum;
    }

    /** @return null on success, else error message */
    private static String importUri(Context context, Uri uri) {
        InputStream in = null;
        FileOutputStream out = null;
        File tmp = null;
        try {
            try {
                context.getContentResolver().takePersistableUriPermission(
                        uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } catch (Exception ignored) {
                // Not all providers support persistable grants; open still works.
            }
            String name = displayName(context, uri);
            if (!looksLikePackage(name)) {
                if (name.indexOf('.') < 0) {
                    name = name + ".wgt";
                }
            }
            File cache = new File(context.getCacheDir(), "lw-import");
            if (!cache.mkdirs() && !cache.isDirectory()) {
                return "cache mkdir failed";
            }
            tmp = new File(cache, "import-" + System.currentTimeMillis() + "-" + sanitize(name));
            in = context.getContentResolver().openInputStream(uri);
            if (in == null) {
                return "cannot open " + uri;
            }
            out = new FileOutputStream(tmp);
            byte[] buf = new byte[8192];
            int n;
            long total = 0L;
            while ((n = in.read(buf)) >= 0) {
                total += n;
                if (total > com.samsung.android.gearoplugin.localstore.LocalStorePaths.MAX_PACKAGE_BYTES) {
                    return "package too large";
                }
                out.write(buf, 0, n);
            }
            out.close();
            out = null;
            Log.i(TAG, "copied " + total + " bytes -> " + tmp.getName());
            ValidateResult vr = LocalStore.importPackage(context, tmp);
            if (!vr.ok) {
                return vr.error != null && vr.error.length() > 0 ? vr.error : "import rejected";
            }
            Log.i(TAG, "imported id=" + (vr.record != null ? vr.record.id : "?")
                    + " type=" + (vr.record != null ? vr.record.type : "?"));
            return null;
        } catch (Exception e) {
            Log.w(TAG, "importUri failed", e);
            return e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName();
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
            if (out != null) {
                try {
                    out.close();
                } catch (Exception ignored) {
                }
            }
            if (tmp != null && tmp.exists()) {
                tmp.delete();
            }
        }
    }

    private static String displayName(Context context, Uri uri) {
        android.database.Cursor c = null;
        try {
            c = context.getContentResolver().query(uri,
                    new String[]{android.provider.OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (c != null && c.moveToFirst()) {
                String n = c.getString(0);
                if (n != null && n.length() > 0) {
                    return n;
                }
            }
        } catch (Exception ignored) {
        } finally {
            if (c != null) {
                c.close();
            }
        }
        String last = uri.getLastPathSegment();
        if (last == null) {
            return "package.wgt";
        }
        int slash = Math.max(last.lastIndexOf('/'), last.lastIndexOf(':'));
        if (slash >= 0 && slash + 1 < last.length()) {
            last = last.substring(slash + 1);
        }
        return last;
    }

    private static boolean looksLikePackage(String name) {
        String lower = name.toLowerCase(java.util.Locale.US);
        return lower.endsWith(".wgt") || lower.endsWith(".tpk");
    }

    private static String sanitize(String name) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < name.length() && sb.length() < 120; i++) {
            char c = name.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9') || c == '.' || c == '_' || c == '-';
            sb.append(ok ? c : '_');
        }
        return sb.length() == 0 ? "package.wgt" : sb.toString();
    }

    public static void toast(Context context, String msg) {
        if (context != null && msg != null) {
            Toast.makeText(context, msg, Toast.LENGTH_SHORT).show();
        }
    }
}
