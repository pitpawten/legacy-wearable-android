package com.legacywearable.companion;

import android.companion.AssociationRequest;
import android.companion.CompanionDeviceManager;
import android.companion.DeviceFilter;
import android.os.Build;
import android.os.Handler;
import android.util.Log;

/**
 * Asks for the companion watch role in the plugin's existing association prompt.
 * Below API 31, or if the request with the role throws, the stock request is used.
 */
@SuppressWarnings({"deprecation", "rawtypes", "unchecked"})
public final class LwCompanion {
    private static final String TAG = "LwCompanion";

    private LwCompanion() {}

    /**
     * @param stock  the request the caller built: one filter, single device, no profile
     * @param filter the same filter, needed because a built request cannot be changed
     */
    public static void associate(CompanionDeviceManager manager, AssociationRequest stock,
            CompanionDeviceManager.Callback callback, Handler handler, DeviceFilter filter) {
        if (Build.VERSION.SDK_INT >= 31 && manager != null && callback != null && filter != null) {
            try {
                AssociationRequest watch = new AssociationRequest.Builder()
                        .addDeviceFilter(filter)
                        .setSingleDevice(true)
                        .setDeviceProfile(AssociationRequest.DEVICE_PROFILE_WATCH)
                        .build();
                manager.associate(watch, callback, handler);
                Log.i(TAG, "requested association with watch profile");
                return;
            } catch (RuntimeException | LinkageError e) {
                Log.w(TAG, "watch profile request failed, using stock request", e);
            }
        }
        manager.associate(stock, callback, handler);
    }
}
