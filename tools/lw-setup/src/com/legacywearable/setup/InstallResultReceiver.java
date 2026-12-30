package com.legacywearable.setup;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.os.Build;

/**
 * Receives PackageInstaller session callbacks and unblocks the install thread.
 */
public class InstallResultReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null) return;
        int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
        String message = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE);

        if (status == PackageInstaller.STATUS_PENDING_USER_ACTION) {
            Intent confirm = intent.getParcelableExtra(Intent.EXTRA_INTENT);
            if (confirm != null) {
                confirm.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                context.startActivity(confirm);
            }
            // Do not release the gate yet — another callback follows after user confirms.
            return;
        }

        InstallGate.complete(status, message);

        // Forward to UI if Setup is in foreground.
        Intent ui = new Intent(context, MainActivity.class);
        ui.setAction(MainActivity.ACTION_INSTALL_STATUS);
        ui.putExtras(intent);
        ui.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP | Intent.FLAG_ACTIVITY_NEW_TASK);
        try {
            if (Build.VERSION.SDK_INT >= 34) {
                // Activity start from background may be restricted; best-effort.
            }
            context.startActivity(ui);
        } catch (Exception ignored) {
        }
    }
}
