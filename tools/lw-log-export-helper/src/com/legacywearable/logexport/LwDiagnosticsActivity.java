package com.legacywearable.logexport;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.io.File;

/**
 * Headless diagnostics entry for Manager pre-pairing support logs.
 * Collects the same bundle as About → Export logs and returns a shareable content URI.
 */
public final class LwDiagnosticsActivity extends Activity {
    public static final String EXTRA_ERROR_MESSAGE =
            "com.legacywearable.logexport.EXTRA_ERROR_MESSAGE";

    private static final String TAG = "LwDiagnosticsActivity";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        new Thread(() -> {
            String err = null;
            File zip = null;
            try {
                zip = LwLogExport.collectSupportZip(getApplicationContext());
            } catch (Exception e) {
                Log.e(TAG, "collect failed", e);
                err = e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName();
            }
            final String errF = err;
            final File zipF = zip;
            new Handler(Looper.getMainLooper()).post(() -> deliverResult(errF, zipF));
        }, "lw-diagnostics").start();
    }

    private void deliverResult(String err, File zip) {
        if (isFinishing()) {
            return;
        }
        if (err != null) {
            Intent data = new Intent();
            data.putExtra(EXTRA_ERROR_MESSAGE, err);
            setResult(RESULT_CANCELED, data);
            finish();
            return;
        }
        if (zip == null) {
            Intent data = new Intent();
            data.putExtra(EXTRA_ERROR_MESSAGE, "no zip produced");
            setResult(RESULT_CANCELED, data);
            finish();
            return;
        }
        try {
            Uri uri = LwLogExport.uriForExportedZip(this, zip);
            Intent data = new Intent();
            data.setData(uri);
            data.putExtra(Intent.EXTRA_STREAM, uri);
            data.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            setResult(RESULT_OK, data);
        } catch (Exception e) {
            Log.e(TAG, "uri failed", e);
            Intent data = new Intent();
            data.putExtra(EXTRA_ERROR_MESSAGE, e.getMessage());
            setResult(RESULT_CANCELED, data);
        }
        finish();
    }
}