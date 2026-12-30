package com.legacywearable.sync;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.widget.TextView;

import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/**
 * Trims duplicate setup requests and holds the "Finishing pairing" screen until the
 * first sync has delivered the app list, settings and watch face list.
 * The service and the UI run in separate processes, so progress is kept in marker files.
 */
public final class LwFirstSync {
    private static final String TAG = "LwFirstSync";

    static final String APPS = "apps";
    static final String SETTINGS = "settings";
    static final String FACES = "faces";
    static final String DONE = "done";
    private static final String[] NEEDED = {APPS, SETTINGS, FACES};

    private static final long MAX_HOLD_MS = 90000;
    private static final long SETTLE_MS = 3000;
    private static final long POLL_MS = 500;
    private static final long RETRY_MS = 30000;
    private static final long STALE_MS = 10 * 60 * 1000;
    private static final long DEDUPE_MS = 3000;

    private static final int MSG_CLOCKLIST = 1308;
    private static final int VIEW_COMPLETED = 3002;

    private LwFirstSync() {}

    // ---- service process ----

    private static final Map<String, Long> lastSent = new HashMap<String, Long>();

    /** True when an identical list request went out moments ago and is still unanswered. */
    public static boolean dropDuplicate(String json) {
        try {
            if (json == null || json.length() > 200) return false;
            String key = keyFor(json, "_req");
            if (key == null) return false;
            long now = SystemClock.elapsedRealtime();
            synchronized (lastSent) {
                Long prev = lastSent.get(json);
                if (prev != null && now - prev < DEDUPE_MS) {
                    Log.i(TAG, "dropped duplicate " + key);
                    return true;
                }
                lastSent.put(json, now);
            }
        } catch (Throwable t) {
            Log.w(TAG, "dropDuplicate", t);
        }
        return false;
    }

    private static String keyFor(String json, String suffix) {
        if (json.contains("\"mgr_clockslist" + suffix + "\"")) return "clockslist";
        if (json.contains("\"mgr_clocks_order" + suffix + "\"")) return "clocks_order";
        if (json.contains("\"mgr_wappslist" + suffix + "\"")) return "wappslist";
        return null;
    }

    /** Called after the service has handled a message from the watch. */
    public static void onReceived(String deviceId, String json) {
        try {
            if (json == null || deviceId == null) return;
            String head = json.length() > 120 ? json.substring(0, 120) : json;
            if (!head.contains("_res\"")) return;
            String key = keyFor(head, "_res");
            if (key != null) {
                synchronized (lastSent) {
                    Iterator<String> it = lastSent.keySet().iterator();
                    while (it.hasNext()) if (key.equals(keyFor(it.next(), "_req"))) it.remove();
                }
            }
            String id = new JSONObject(json).optString("msgId");
            String step;
            if ("mgr_wappslist_res".equals(id)) step = APPS;
            else if ("mgr_sync_init_setting_res".equals(id)) step = SETTINGS;
            else if ("mgr_clockslist_res".equals(id)) step = FACES;
            else return;
            Context c = (Context) Class.forName("com.samsung.android.hostmanager.HMApplication")
                    .getMethod("getAppContext").invoke(null);
            File dir = stateDir(c, deviceId);
            mark(dir, step);
            Log.i(TAG, "received " + step + " in " + dir.getParent());
        } catch (Throwable t) {
            Log.w(TAG, "onReceived", t);
        }
    }

    // ---- shared state ----

    // HMApplication's context is device-protected on Samsung but the activity's is not,
    // so both processes must be pinned to the same storage.
    private static File stateDir(Context c, String deviceId) {
        File root = c.createDeviceProtectedStorageContext().getNoBackupFilesDir();
        return new File(new File(root, "lw_first_sync"),
                deviceId.replace(':', '_').toUpperCase(java.util.Locale.US));
    }

    private static void mark(File dir, String name) throws Exception {
        dir.mkdirs();
        FileOutputStream out = new FileOutputStream(new File(dir, name));
        try {
            out.write(Long.toString(System.currentTimeMillis()).getBytes("UTF-8"));
        } finally {
            out.close();
        }
    }

    private static boolean fresh(File dir, String name) {
        File f = new File(dir, name);
        if (!f.exists()) return false;
        try {
            FileInputStream in = new FileInputStream(f);
            try {
                byte[] b = new byte[32];
                int n = in.read(b);
                if (n <= 0) return false;
                long age = System.currentTimeMillis() - Long.parseLong(new String(b, 0, n, "UTF-8"));
                return age >= -5000 && age < STALE_MS;
            } finally {
                in.close();
            }
        } catch (Exception e) {
            return false;
        }
    }

    /** Data synced before this version existed, so an upgrade does not wait again. */
    private static boolean hasEarlierData(Context c, String deviceId) {
        File[] roots = {c.createDeviceProtectedStorageContext().getFilesDir(), c.getFilesDir()};
        long cutoff = System.currentTimeMillis() - STALE_MS;
        for (File root : roots) {
            File[] models = new File(root, deviceId).listFiles();
            if (models == null) continue;
            for (File m : models) {
                File apps = new File(m, "wapplist.xml");
                File faces = new File(m, "clocklist.xml");
                if (apps.length() > 0 && faces.length() > 0
                        && apps.lastModified() < cutoff && faces.lastModified() < cutoff) return true;
            }
        }
        return false;
    }

    // ---- UI process ----

    private static Hold active;
    private static WeakReference<Object> released = new WeakReference<Object>(null);

    /** True when the caller should stay on the waiting screen. */
    public static boolean hold(Object fragment, Activity activity, String deviceId, TextView text, View tutorial) {
        try {
            if (fragment == null || activity == null || deviceId == null || text == null) return false;
            if (released.get() == fragment) return false;
            if (active != null && active.fragment == fragment) {
                active.showText();
                return true;
            }
            Context c = activity.getApplicationContext();
            File dir = stateDir(c, deviceId);
            if (new File(dir, DONE).exists()) return false;
            if (hasEarlierData(c, deviceId)) {
                mark(dir, DONE);
                return false;
            }
            if (active != null) active.stop();
            active = new Hold(fragment, activity, deviceId, dir, text);
            if (tutorial != null) tutorial.setVisibility(View.INVISIBLE);
            active.showText();
            Log.i(TAG, "holding setup screen, watching " + dir.getParent());
            active.requestFaces();
            active.handler.postDelayed(active, POLL_MS);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "hold", t);
            active = null;
            return false;
        }
    }

    private static Object hostManager() throws Exception {
        return Class.forName("com.samsung.android.gearoplugin.HostManagerInterface")
                .getMethod("getInstance").invoke(null);
    }

    private static final class Hold implements Runnable {
        final Object fragment;
        final Activity activity;
        final String deviceId;
        final File dir;
        final TextView text;
        final Handler handler = new Handler(Looper.getMainLooper());
        final Set<String> seen = new HashSet<String>();
        final long start = SystemClock.elapsedRealtime();
        long readyAt;
        boolean retried;

        Hold(Object fragment, Activity activity, String deviceId, File dir, TextView text) {
            this.fragment = fragment;
            this.activity = activity;
            this.deviceId = deviceId;
            this.dir = dir;
            this.text = text;
        }

        void showText() { text.setText("Syncing with your watch..."); }

        void stop() { handler.removeCallbacks(this); }

        void requestFaces() {
            try {
                if (fresh(dir, FACES)) return;
                Object hm = hostManager();
                hm.getClass().getMethod("sendJSONDataFromApp", String.class, int.class, String.class)
                        .invoke(hm, deviceId, MSG_CLOCKLIST, null);
                Log.i(TAG, "requested faces");
            } catch (Throwable t) {
                Log.w(TAG, "requestFaces", t);
            }
        }

        @Override
        public void run() {
            try {
                boolean added = (Boolean) fragment.getClass().getMethod("isAdded").invoke(fragment);
                if (!added || activity.isFinishing() || activity.isDestroyed()) {
                    Log.i(TAG, "setup screen closed while holding");
                    active = null;
                    return;
                }
                long now = SystemClock.elapsedRealtime();
                for (String s : NEEDED) if (!seen.contains(s) && fresh(dir, s)) seen.add(s);
                if (seen.size() == NEEDED.length) {
                    if (readyAt == 0) readyAt = now;
                    if (now - readyAt >= SETTLE_MS) { release("complete"); return; }
                } else if (now - start >= MAX_HOLD_MS) {
                    release("timeout, received " + seen);
                    return;
                } else if (!retried && now - start >= RETRY_MS) {
                    retried = true;
                    requestFaces();
                }
                handler.postDelayed(this, POLL_MS);
            } catch (Throwable t) {
                Log.w(TAG, "poll", t);
                release("error");
            }
        }

        void release(String why) {
            Log.i(TAG, "releasing setup screen after " + (SystemClock.elapsedRealtime() - start) + "ms: " + why);
            active = null;
            released = new WeakReference<Object>(fragment);
            try {
                mark(dir, DONE);
            } catch (Throwable t) {
                Log.w(TAG, "mark done", t);
            }
            try {
                Method m = fragment.getClass().getDeclaredMethod("setView", int.class);
                m.setAccessible(true);
                m.invoke(fragment, VIEW_COMPLETED);
            } catch (Throwable t) {
                Log.e(TAG, "release", t);
            }
        }
    }
}
