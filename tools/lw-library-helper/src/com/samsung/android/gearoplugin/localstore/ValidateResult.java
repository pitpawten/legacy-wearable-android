package com.samsung.android.gearoplugin.localstore;

/** Result of validate / import. {@code error} is empty when {@code ok} is true. */
public final class ValidateResult {
    public final boolean ok;
    public final String error;
    public LocalPackageRecord record;

    private ValidateResult(boolean ok, String error, LocalPackageRecord record) {
        this.ok = ok;
        this.error = error == null ? "" : error;
        this.record = record;
    }

    public static ValidateResult fail(String error) {
        return new ValidateResult(false, error, null);
    }

    public static ValidateResult ok(LocalPackageRecord record) {
        return new ValidateResult(true, "", record);
    }
}
