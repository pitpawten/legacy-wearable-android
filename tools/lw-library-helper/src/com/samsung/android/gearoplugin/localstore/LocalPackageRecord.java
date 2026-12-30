package com.samsung.android.gearoplugin.localstore;

import org.json.JSONException;
import org.json.JSONObject;

/**
 * One row of {@code files/local_store/index.json}. Fields written to JSON are
 * the stable schema. {@code iconPath} and {@code watchfaceHint} are parse-time
 * only and are never stored.
 */
public final class LocalPackageRecord {
    public static final String TYPE_WATCHFACE = "watchface";
    public static final String TYPE_APP = "app";
    public static final String TYPE_UNKNOWN = "unknown";

    public static final String STATUS_NONE = "none";
    public static final String STATUS_PENDING = "pending";
    public static final String STATUS_SUCCESS = "success";
    public static final String STATUS_FAILED = "failed";

    public String id = "";
    public String name = "";
    public String version = "";
    public String type = TYPE_UNKNOWN;
    public String fileName = "";
    public String previewFile = "";
    public long addedAt;
    public String lastInstallStatus = STATUS_NONE;
    public String lastInstallError = "";
    public long sizeBytes;
    public String apiVersion = "";
    public String sourceFormat = "";
    /** Empty, or a non-blocking Gear S3 compatibility note. */
    public String compatWarning = "";

    /** Zip-relative icon path. Not written to the index. */
    public String iconPath = "";
    /** Parse hint. Not written to the index. */
    public boolean watchfaceHint;

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("id", id);
        o.put("name", name);
        o.put("version", version);
        o.put("type", type);
        o.put("fileName", fileName);
        o.put("previewFile", previewFile);
        o.put("addedAt", addedAt);
        o.put("lastInstallStatus", lastInstallStatus);
        o.put("lastInstallError", lastInstallError);
        o.put("sizeBytes", sizeBytes);
        o.put("apiVersion", apiVersion);
        o.put("sourceFormat", sourceFormat);
        o.put("compatWarning", compatWarning);
        return o;
    }

    public static LocalPackageRecord fromJson(JSONObject o) {
        LocalPackageRecord r = new LocalPackageRecord();
        r.id = o.optString("id", "");
        r.name = o.optString("name", "");
        r.version = o.optString("version", "");
        r.type = o.optString("type", TYPE_UNKNOWN);
        r.fileName = o.optString("fileName", "");
        r.previewFile = o.optString("previewFile", "");
        r.addedAt = o.optLong("addedAt", 0L);
        r.lastInstallStatus = o.optString("lastInstallStatus", STATUS_NONE);
        r.lastInstallError = o.optString("lastInstallError", "");
        r.sizeBytes = o.optLong("sizeBytes", 0L);
        r.apiVersion = o.optString("apiVersion", "");
        r.sourceFormat = o.optString("sourceFormat", "");
        r.compatWarning = o.optString("compatWarning", "");
        return r;
    }
}
