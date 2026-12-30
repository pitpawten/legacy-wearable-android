package com.legacywearable.library;

import com.samsung.android.gearoplugin.localstore.LocalPackageRecord;

/**
 * One Library list row with derived state badge.
 * Phone only / On watch / Both.
 */
public final class LwLibraryRow {
    public static final String STATE_PHONE = "phone";
    public static final String STATE_WATCH = "watch";
    public static final String STATE_BOTH = "both";

    public static final String FILTER_ALL = "all";
    public static final String FILTER_FACE = "face";
    public static final String FILTER_APP = "app";

    public final String id;
    public final String name;
    public final String version;
    public final String type; // watchface | app | unknown | inventory kind
    public final String state;
    public final String watchKind; // face|app|ime or ""
    public final LocalPackageRecord record; // null when inventory-only
    public final String previewFile;
    public final String compatWarning;
    public final boolean preload;
    public final boolean removable;

    public LwLibraryRow(String id, String name, String version, String type, String state,
                        String watchKind, LocalPackageRecord record, String previewFile,
                        String compatWarning, boolean preload, boolean removable) {
        this.id = id;
        this.name = name == null || name.length() == 0 ? id : name;
        this.version = version == null ? "" : version;
        this.type = type;
        this.state = state;
        this.watchKind = watchKind == null ? "" : watchKind;
        this.record = record;
        this.previewFile = previewFile == null ? "" : previewFile;
        this.compatWarning = compatWarning == null ? "" : compatWarning;
        this.preload = preload;
        this.removable = removable;
    }

    public boolean hasLocalFile() {
        return record != null
                && (STATE_PHONE.equals(state) || STATE_BOTH.equals(state));
    }

    /**
     * Uninstall without a Library file cannot be undone via Store (dead for Tizen).
     * Built-in PreLoad faces are the worst case.
     */
    public boolean uninstallNeedsFileWarning() {
        return !hasLocalFile()
                && (STATE_WATCH.equals(state) || STATE_BOTH.equals(state));
    }

    public boolean matchesFilter(String filter) {
        if (filter == null || FILTER_ALL.equals(filter)) {
            return true;
        }
        if (FILTER_FACE.equals(filter)) {
            return LocalPackageRecord.TYPE_WATCHFACE.equals(type)
                    || LwWatchInventory.KIND_FACE.equals(watchKind);
        }
        if (FILTER_APP.equals(filter)) {
            return LocalPackageRecord.TYPE_APP.equals(type)
                    || LwWatchInventory.KIND_APP.equals(watchKind)
                    || LwWatchInventory.KIND_IME.equals(watchKind)
                    || LocalPackageRecord.TYPE_UNKNOWN.equals(type);
        }
        return true;
    }

    public String stateLabel() {
        if (STATE_PHONE.equals(state)) {
            return "Phone only";
        }
        if (STATE_WATCH.equals(state)) {
            return preload ? "On watch · built-in" : "On watch";
        }
        if (STATE_BOTH.equals(state)) {
            return "Both";
        }
        return state;
    }

    public boolean isFace() {
        return LocalPackageRecord.TYPE_WATCHFACE.equals(type)
                || LwWatchInventory.KIND_FACE.equals(watchKind);
    }
}
