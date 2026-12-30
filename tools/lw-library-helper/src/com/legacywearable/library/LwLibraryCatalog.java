package com.legacywearable.library;

import android.content.Context;

import com.samsung.android.gearoplugin.localstore.LocalPackageRecord;
import com.samsung.android.gearoplugin.localstore.LocalStore;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

/** Merges local_store index with live watch inventory into badged rows. */
public final class LwLibraryCatalog {
    private LwLibraryCatalog() {}

    public static List<LwLibraryRow> load(Context context) {
        List<LocalPackageRecord> local = LocalStore.list(context);
        Map<String, LwWatchInventory.Entry> watch = LwWatchInventory.load(context);
        HashSet<String> seen = new HashSet<String>();
        ArrayList<LwLibraryRow> rows = new ArrayList<LwLibraryRow>();

        for (int i = 0; i < local.size(); i++) {
            LocalPackageRecord rec = local.get(i);
            if (rec == null || rec.id == null || rec.id.length() == 0) {
                continue;
            }
            seen.add(rec.id);
            LwWatchInventory.Entry we = watch.get(rec.id);
            String state = we != null ? LwLibraryRow.STATE_BOTH : LwLibraryRow.STATE_PHONE;
            String watchKind = we != null ? we.kind : "";
            String name = rec.name != null && rec.name.length() > 0 ? rec.name
                    : (we != null ? we.name : rec.id);
            boolean preload = we != null && we.preload;
            boolean removable = we == null || we.removable;
            // Sync install status once clocklist/wapplist confirms the package.
            if (we != null && !LocalPackageRecord.STATUS_SUCCESS.equals(rec.lastInstallStatus)) {
                LocalStore.setInstallStatus(context, rec.id, LocalPackageRecord.STATUS_SUCCESS, "");
                rec.lastInstallStatus = LocalPackageRecord.STATUS_SUCCESS;
                rec.lastInstallError = "";
            }
            rows.add(new LwLibraryRow(rec.id, name, rec.version, rec.type, state, watchKind,
                    rec, rec.previewFile, rec.compatWarning, preload, removable));
        }

        for (Map.Entry<String, LwWatchInventory.Entry> e : watch.entrySet()) {
            if (seen.contains(e.getKey())) {
                continue;
            }
            LwWatchInventory.Entry we = e.getValue();
            if (we.id == null || we.id.length() == 0 || we.id.indexOf('.') < 0) {
                continue;
            }
            String type = LwWatchInventory.KIND_FACE.equals(we.kind)
                    ? LocalPackageRecord.TYPE_WATCHFACE
                    : LocalPackageRecord.TYPE_APP;
            String name = we.name != null && we.name.length() > 0 ? we.name : we.id;
            rows.add(new LwLibraryRow(we.id, name, "", type, LwLibraryRow.STATE_WATCH,
                    we.kind, null, "", "", we.preload, we.removable));
        }

        Collections.sort(rows, new Comparator<LwLibraryRow>() {
            public int compare(LwLibraryRow a, LwLibraryRow b) {
                int c = a.name.compareToIgnoreCase(b.name);
                if (c != 0) {
                    return c;
                }
                return a.id.compareToIgnoreCase(b.id);
            }
        });
        return rows;
    }

    public static List<LwLibraryRow> filter(List<LwLibraryRow> all, String filter) {
        ArrayList<LwLibraryRow> out = new ArrayList<LwLibraryRow>();
        for (int i = 0; i < all.size(); i++) {
            LwLibraryRow row = all.get(i);
            if (row == null || row.name == null || row.name.length() == 0) {
                continue;
            }
            if (row.matchesFilter(filter)) {
                out.add(row);
            }
        }
        return out;
    }
}
