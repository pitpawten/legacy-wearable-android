package com.legacywearable.bnr;

import android.app.AlertDialog;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothHeadset;
import android.bluetooth.BluetoothProfile;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Home status strip: show whether this watch owns phone-call audio (HFP/HEADSET),
 * and offer Enable with a device-agnostic warning.
 */
public final class LwPhoneCallStatusHelper {
    private static final String TAG = "LwPhoneCallStatus";
    private static final String LINE_ON = "Phone calls on";
    private static final String LINE_OFF = "Phone calls off — tap to enable";
    private static final String LINE_CHECKING = "Phone calls…";
    private static final String PREFIX_ON = "Phone calls on";
    private static final String PREFIX_OFF = "Phone calls off";
    private static final String PREFIX_CHECKING = "Phone calls…";

    private static WeakReference<TextView> sStatusTv = new WeakReference<TextView>(null);
    private static WeakReference<Context> sAppCtx = new WeakReference<Context>(null);
    private static BluetoothHeadset sHeadset;
    private static boolean sProxyRequested;
    private static BroadcastReceiver sReceiver;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private LwPhoneCallStatusHelper() {}

    /** Called after stock setBatteryData() paints battery / remaining / transport. */
    public static void decorate(Context context, TextView statusText) {
        if (context == null || statusText == null) {
            return;
        }
        sAppCtx = new WeakReference<Context>(context.getApplicationContext());
        sStatusTv = new WeakReference<TextView>(statusText);

        CharSequence cur = statusText.getText();
        String base = stripPhoneCallLines(cur == null ? "" : cur.toString());
        if (!looksConnected(base)) {
            statusText.setOnClickListener(null);
            statusText.setClickable(false);
            ensureReceiver(context);
            return;
        }

        ensureHeadsetProxy(context);
        ensureReceiver(context);

        Boolean active = isPhoneCallsActive(context);
        String line;
        boolean enableClick;
        if (active == null) {
            line = LINE_CHECKING;
            enableClick = false;
            // retry shortly once proxy is up
            MAIN.postDelayed(new Runnable() {
                @Override public void run() { refresh(); }
            }, 800);
        } else if (active.booleanValue()) {
            line = LINE_ON;
            enableClick = false;
        } else {
            line = LINE_OFF;
            enableClick = true;
        }

        statusText.setText(base + "\n" + line);
        if (enableClick) {
            statusText.setClickable(true);
            statusText.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmAndEnable(v.getContext());
                }
            });
        } else {
            statusText.setOnClickListener(null);
            statusText.setClickable(false);
        }
    }

    public static void refresh() {
        TextView tv = sStatusTv.get();
        Context ctx = sAppCtx.get();
        if (tv == null || ctx == null) {
            return;
        }
        decorate(ctx, tv);
    }

    private static boolean looksConnected(String text) {
        if (text == null || text.length() == 0) {
            return false;
        }
        String t = text.toLowerCase(Locale.US);
        return t.contains("connected via") || t.contains("connected remotely");
    }

    private static String stripPhoneCallLines(String text) {
        if (text == null || text.length() == 0) {
            return "";
        }
        String[] lines = text.split("\n", -1);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i];
            if (line.startsWith(PREFIX_ON) || line.startsWith(PREFIX_OFF)
                    || line.startsWith(PREFIX_CHECKING)) {
                continue;
            }
            if (sb.length() > 0) {
                sb.append('\n');
            }
            sb.append(line);
        }
        return sb.toString();
    }

    private static void ensureHeadsetProxy(Context context) {
        if (sHeadset != null || sProxyRequested) {
            return;
        }
        BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
        if (adapter == null) {
            return;
        }
        sProxyRequested = true;
        adapter.getProfileProxy(context.getApplicationContext(), new BluetoothProfile.ServiceListener() {
            @Override
            public void onServiceConnected(int profile, BluetoothProfile proxy) {
                if (profile == BluetoothProfile.HEADSET) {
                    sHeadset = (BluetoothHeadset) proxy;
                    Log.i(TAG, "HEADSET proxy connected");
                    MAIN.post(new Runnable() {
                        @Override public void run() { refresh(); }
                    });
                }
            }

            @Override
            public void onServiceDisconnected(int profile) {
                if (profile == BluetoothProfile.HEADSET) {
                    sHeadset = null;
                    sProxyRequested = false;
                }
            }
        }, BluetoothProfile.HEADSET);
    }

    private static void ensureReceiver(Context context) {
        if (sReceiver != null) {
            return;
        }
        sReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent intent) {
                MAIN.post(new Runnable() {
                    @Override public void run() { refresh(); }
                });
            }
        };
        IntentFilter f = new IntentFilter();
        f.addAction(BluetoothHeadset.ACTION_CONNECTION_STATE_CHANGED);
        f.addAction(BluetoothAdapter.ACTION_CONNECTION_STATE_CHANGED);
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                context.getApplicationContext().registerReceiver(sReceiver, f, Context.RECEIVER_NOT_EXPORTED);
            } else {
                context.getApplicationContext().registerReceiver(sReceiver, f);
            }
        } catch (Exception e) {
            Log.w(TAG, "registerReceiver failed", e);
            sReceiver = null;
        }
    }

    /** null = unknown (proxy not ready); true/false = active for this watch. */
    private static Boolean isPhoneCallsActive(Context context) {
        BluetoothDevice device = resolveWatchDevice(context);
        if (device == null) {
            return Boolean.FALSE;
        }
        if (sHeadset == null) {
            return null;
        }
        try {
            int state = sHeadset.getConnectionState(device);
            if (state == BluetoothProfile.STATE_CONNECTED) {
                // Prefer active-device check when available
                Boolean active = isActivePhoneCallDevice(device);
                if (active != null) {
                    return active;
                }
                return Boolean.TRUE;
            }
            return Boolean.FALSE;
        } catch (SecurityException se) {
            Log.w(TAG, "BLUETOOTH_CONNECT denied", se);
            return Boolean.FALSE;
        } catch (Exception e) {
            Log.w(TAG, "isPhoneCallsActive failed", e);
            return Boolean.FALSE;
        }
    }

    private static Boolean isActivePhoneCallDevice(BluetoothDevice device) {
        try {
            BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
            if (adapter == null || Build.VERSION.SDK_INT < 31) {
                return null;
            }
            // getActiveDevices(HEADSET) API 31+
            Method m = BluetoothAdapter.class.getMethod("getActiveDevices", int.class);
            Object list = m.invoke(adapter, Integer.valueOf(BluetoothProfile.HEADSET));
            if (list instanceof List) {
                List<?> devices = (List<?>) list;
                for (int i = 0; i < devices.size(); i++) {
                    Object d = devices.get(i);
                    if (device.equals(d)) {
                        return Boolean.TRUE;
                    }
                }
                // Connected but not in active list → treat as off for call routing
                return Boolean.FALSE;
            }
        } catch (Exception ignored) {
        }
        return null;
    }

    private static BluetoothDevice resolveWatchDevice(Context context) {
        String mac = null;
        try {
            Class<?> utils = Class.forName("com.samsung.android.gearoplugin.util.HostManagerUtils");
            mac = (String) utils.getMethod("getCurrentDeviceID", Context.class).invoke(null, context);
        } catch (Exception e) {
            Log.w(TAG, "getCurrentDeviceID failed", e);
        }
        if (mac == null || mac.length() < 11) {
            return null;
        }
        try {
            BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
            if (adapter == null) {
                return null;
            }
            // Prefer bonded device match (case-insensitive)
            Set<BluetoothDevice> bonded = adapter.getBondedDevices();
            if (bonded != null) {
                for (BluetoothDevice d : bonded) {
                    if (mac.equalsIgnoreCase(d.getAddress())) {
                        return d;
                    }
                }
            }
            return adapter.getRemoteDevice(mac.toUpperCase(Locale.US));
        } catch (Exception e) {
            Log.w(TAG, "resolveWatchDevice failed", e);
            return null;
        }
    }

    private static void confirmAndEnable(final Context context) {
        if (context == null) {
            return;
        }
        // Direct HFP connect/setActiveDevice needs MODIFY_PHONE_STATE (system-only on modern Samsung).
        // Open this watch's Bluetooth profile page so the user can flip Phone calls in one tap.
        new AlertDialog.Builder(context)
                .setTitle("Enable phone calls")
                .setMessage("Android only lets system settings change call audio. Next you'll open this watch's Bluetooth page — turn on Phone calls.\n\nOnly one external device (such as a watch, headset, or car) can handle phone calls at a time. Enabling this watch may stop calls on another paired device until you switch back.")
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton("Open Bluetooth", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        openWatchBluetoothProfiles(context);
                    }
                })
                .show();
    }

    private static void openWatchBluetoothProfiles(Context context) {
        BluetoothDevice device = resolveWatchDevice(context);
        if (device == null) {
            toast(context, "Watch Bluetooth address not found");
            openBluetoothSettingsFallback(context);
            return;
        }
        String mac = device.getAddress();
        Log.i(TAG, "Opening BT profiles for " + mac);

        // Samsung SecBluetoothDeviceDetailsSettings reads device_address from
        // fragment args (:settings:show_fragment_args), NOT bare Intent extras.
        // Missing args → onAttach CachedDevice null → finishAndRemoveTask (flash).
        if (tryStartProfiles(context, device, mac)) {
            toast(context, "Turn on Phone calls for this watch");
            scheduleRefreshAfterSettings();
            return;
        }
        openBluetoothSettingsFallback(context);
    }

    /** Build the extras Samsung's device-details fragment actually consumes. */
    private static void putSamsungDeviceDetailExtras(Intent i, BluetoothDevice device, String mac) {
        Bundle args = new Bundle();
        args.putString("device_address", mac);
        args.putBoolean("isCalledFromSetting", true);
        i.putExtra(":settings:show_fragment_args", args);
        // Fallback path in onAttach: Intent extra Bundle "device" → parcelable "device"
        Bundle deviceBundle = new Bundle();
        deviceBundle.putParcelable("device", device);
        i.putExtra("device", deviceBundle);
        i.putExtra("android.bluetooth.device.extra.DEVICE", device);
        i.putExtra("device_address", mac);
    }

    private static boolean tryStartProfiles(Context context, BluetoothDevice device, String mac) {
        final String action = "com.samsung.settings.DEVICE_PROFILES_SETTINGS";
        final String activity =
                "com.android.settings.Settings$SecBluetoothDeviceDetailsSettingsActivity";
        try {
            Intent i = new Intent(action);
            i.setClassName("com.android.settings", activity);
            putSamsungDeviceDetailExtras(i, device, mac);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(i);
            Log.i(TAG, "started " + action + " with fragment args for " + mac);
            return true;
        } catch (Exception e) {
            Log.w(TAG, "tryStartProfiles explicit failed", e);
        }
        try {
            Intent i = new Intent(action);
            putSamsungDeviceDetailExtras(i, device, mac);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(i);
            Log.i(TAG, "started " + action + " (action-only) for " + mac);
            return true;
        } catch (Exception e) {
            Log.w(TAG, "tryStartProfiles action-only failed", e);
            return false;
        }
    }

    private static void openBluetoothSettingsFallback(Context context) {
        try {
            Intent i = new Intent(android.provider.Settings.ACTION_BLUETOOTH_SETTINGS);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(i);
            toast(context, "Open this watch → turn on Phone calls");
        } catch (Exception e) {
            Log.e(TAG, "BT settings fallback failed", e);
            toast(context, "Open Settings → Bluetooth → this watch → Phone calls");
        }
        scheduleRefreshAfterSettings();
    }

    private static void scheduleRefreshAfterSettings() {
        MAIN.postDelayed(new Runnable() {
            @Override public void run() { refresh(); }
        }, 2500);
        MAIN.postDelayed(new Runnable() {
            @Override public void run() { refresh(); }
        }, 6000);
    }

    private static void toast(Context context, String msg) {
        try {
            Toast.makeText(context.getApplicationContext(), msg, Toast.LENGTH_LONG).show();
        } catch (Exception ignored) {
        }
    }
}
