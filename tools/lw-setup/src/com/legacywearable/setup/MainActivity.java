package com.legacywearable.setup;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Suite manager: installs, updates, and removes the suite components.
 * Display order: Wearable → Plugin → Accessory.
 * Install order: accessory → wearable → gearoplugin.
 * Uninstall order: plugin → wearable → accessory.
 *
 * <p>TODO: poll GitHub Releases for a newer Manager / embedded suite {@code versionCode}s
 * and prompt in-app — see {@code tools/lw-setup/FUTURE-remote-updates.md}.
 */
public class MainActivity extends Activity {
    public static final String ACTION_INSTALL_STATUS =
            "com.legacywearable.setup.INSTALL_STATUS";
    public static final String ACTION_UNINSTALL_STATUS =
            "com.legacywearable.setup.UNINSTALL_STATUS";

    private static final int REQ_PERMS = 0x4c50; // 'LP'

    private static final String PKG_SETUP = "com.legacywearable.setup";
    private static final String LW_PERMS_ACTIVITY = "com.legacywearable.perm.LwPermsActivity";
    private static final String PKG_ACCESSORY = "com.legacywearable.accessory";
    private static final String PKG_WEARABLE = "com.legacywearable.watchmanager";
    private static final String PKG_PLUGIN = "com.legacywearable.gearoplugin";
    /** NotificationListener component — access ≠ POST_NOTIFICATIONS. */
    private static final String NL_FLAT_HINT = "com.legacywearable.gearoplugin";

    private static final int STATE_ASSET_MISSING = 0;
    private static final int STATE_MISSING = 1;
    private static final int STATE_OK = 2;
    private static final int STATE_UPDATE = 3;
    private static final int STATE_FAILED = 4;

    private static final int COLOR_MISSING = 0xFFFFAB40;
    private static final int COLOR_OK = 0xFF81C784;
    private static final int COLOR_UPDATE = 0xFF64B5F6;
    private static final int COLOR_FAILED = 0xFFE57373;
    private static final int COLOR_MUTED = 0xFFB0B0B0;

    private static final ComponentDef ACCESSORY = new ComponentDef(
            R.string.component_accessory, R.string.desc_accessory,
            PKG_ACCESSORY, "accessory-signed.apk");
    private static final ComponentDef WEARABLE = new ComponentDef(
            R.string.component_wearable, R.string.desc_wearable,
            PKG_WEARABLE, "wearable-signed.apk");
    private static final ComponentDef PLUGIN = new ComponentDef(
            R.string.component_plugin, R.string.desc_plugin,
            PKG_PLUGIN, "gearoplugin-signed.apk");

    /** Matches scripts/04-install-legacy.ps1 and suite-manifest.txt */
    private static final ComponentDef[] INSTALL_ORDER = new ComponentDef[] {
            ACCESSORY, WEARABLE, PLUGIN
    };

    /** UI checklist only — Wearable → Plugin → Accessory */
    private static final ComponentDef[] DISPLAY_ORDER = new ComponentDef[] {
            WEARABLE, PLUGIN, ACCESSORY
    };

    /** Reverse of install order for safer teardown */
    private static final ComponentDef[] UNINSTALL_ORDER = new ComponentDef[] {
            PLUGIN, WEARABLE, ACCESSORY
    };

    private static final Set<String> SUITE_PACKAGES = new HashSet<String>();
    static {
        SUITE_PACKAGES.add(PKG_ACCESSORY);
        SUITE_PACKAGES.add(PKG_WEARABLE);
        SUITE_PACKAGES.add(PKG_PLUGIN);
    }

    private TextView status;
    private TextView suiteSummary;
    private LinearLayout suiteList;
    private ProgressBar progress;
    private Button btnInstall;
    private Button btnReinstall;
    private Button btnUninstallAll;
    private final Handler main = new Handler(Looper.getMainLooper());
    private boolean installing;
    private boolean uninstalling;
    private final Map<String, String> lastFailByPackage = new HashMap<String, String>();
    private final Map<String, Long> embeddedVersionByAsset = new HashMap<String, Long>();
    private View[] rowViews;

    /** In-memory pending install after install-apps settings; null when none. */
    private List<ComponentDef> pendingInstallJob;

    /** After Notification Listener settings, continue into Open / perm chain. */
    private boolean pendingOpenAfterNl;

    /** Remaining packages for sequential system uninstall sheets. */
    private final List<String> uninstallQueue = new ArrayList<String>();
    /** Package whose system uninstall sheet is currently open (or just returned). */
    private String awaitingUninstallPkg;

    private BroadcastReceiver packageRemovedReceiver;
    /** How many delayed "still installed?" polls since the uninstall sheet returned. */
    private int uninstallRecheckAttempts;
    private final Runnable uninstallRecheck = new Runnable() {
        @Override public void run() {
            finishAwaitingUninstall(false);
        }
    };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);
        status = (TextView) findViewById(R.id.status);
        suiteSummary = (TextView) findViewById(R.id.suite_summary);
        suiteList = (LinearLayout) findViewById(R.id.suite_list);
        progress = (ProgressBar) findViewById(R.id.progress);
        btnInstall = (Button) findViewById(R.id.btn_install);
        btnReinstall = (Button) findViewById(R.id.btn_reinstall);
        btnUninstallAll = (Button) findViewById(R.id.btn_uninstall_all);
        Button btnSupportLogs = (Button) findViewById(R.id.btn_support_logs);
        if (btnSupportLogs != null) {
            btnSupportLogs.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (busy()) return;
                    LwSupportLogs.start(MainActivity.this);
                }
            });
        }

        inflateRows();
        warmEmbeddedVersions();
        registerPackageRemovedReceiver();

        btnInstall.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (busy()) return;
                if (allSuiteOk()) {
                    openLegacyWearable();
                    return;
                }
                startInstallJob(componentsNeedingInstall(), false);
            }
        });
        btnInstall.setOnLongClickListener(new View.OnLongClickListener() {
            @Override public boolean onLongClick(View v) {
                if (busy()) return true;
                if (allSuiteOk()) {
                    // Primary is Open when all OK — long-press still reinstalls.
                    startInstallJob(allInstallableComponents(), true);
                    return true;
                }
                startInstallJob(allInstallableComponents(), true);
                return true;
            }
        });
        btnReinstall.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (busy()) return;
                startInstallJob(allInstallableComponents(), true);
            }
        });
        btnUninstallAll.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (busy()) return;
                confirmUninstallAll();
            }
        });

        refreshUi();
        handleInstallCallback(getIntent());
        handleUninstallCallback(getIntent());
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handleInstallCallback(intent);
        handleUninstallCallback(intent);
    }

    private static MainActivity sInstanceForReport;

    @Override
    protected void onResume() {
        super.onResume();
        sInstanceForReport = this;
        if (pendingInstallJob != null
                && Build.VERSION.SDK_INT >= 26
                && getPackageManager().canRequestPackageInstalls()) {
            List<ComponentDef> job = pendingInstallJob;
            pendingInstallJob = null;
            runInstall(job);
            return;
        }
        if (pendingOpenAfterNl) {
            pendingOpenAfterNl = false;
            if (isNotificationListenerEnabled()) {
                openPermissionChainThenWatchmanager();
                return;
            }
            // Still off — re-prompt so Skip remains available.
            promptNotificationAccessThenOpen();
            return;
        }
        if (uninstalling && awaitingUninstallPkg != null) {
            // Removal often lags onResume; poll a few times before treating as cancel.
            uninstallRecheckAttempts = 0;
            main.removeCallbacks(uninstallRecheck);
            main.postDelayed(uninstallRecheck, 600);
            return;
        }
        if (!installing) {
            refreshUi();
        }
    }

    @Override
    protected void onPause() {
        if (sInstanceForReport == this) {
            sInstanceForReport = null;
        }
        super.onPause();
    }

    @Override
    protected void onDestroy() {
        if (packageRemovedReceiver != null) {
            try {
                unregisterReceiver(packageRemovedReceiver);
            } catch (Exception ignored) {
            }
            packageRemovedReceiver = null;
        }
        super.onDestroy();
    }

    private void registerPackageRemovedReceiver() {
        packageRemovedReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                if (intent == null) return;
                String action = intent.getAction();
                if (!Intent.ACTION_PACKAGE_REMOVED.equals(action)
                        && !Intent.ACTION_PACKAGE_FULLY_REMOVED.equals(action)) {
                    return;
                }
                Uri data = intent.getData();
                if (data == null) return;
                final String pkg = data.getSchemeSpecificPart();
                if (!SUITE_PACKAGES.contains(pkg)) return;
                main.post(new Runnable() {
                    @Override public void run() {
                        removeFromUninstallQueue(pkg);
                        if (uninstalling && pkg.equals(awaitingUninstallPkg)) {
                            main.removeCallbacks(uninstallRecheck);
                            uninstallRecheckAttempts = 0;
                            awaitingUninstallPkg = null;
                            launchNextUninstall();
                        } else if (!installing && !uninstalling) {
                            refreshUi();
                        }
                    }
                });
            }
        };
        IntentFilter filter = new IntentFilter();
        filter.addAction(Intent.ACTION_PACKAGE_REMOVED);
        filter.addAction(Intent.ACTION_PACKAGE_FULLY_REMOVED);
        filter.addDataScheme("package");
        // targetSdk 34: registerReceiver without flags throws on API 33+.
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(packageRemovedReceiver, filter, Context.RECEIVER_EXPORTED);
        } else {
            registerReceiver(packageRemovedReceiver, filter);
        }
    }

    private boolean busy() {
        return installing || uninstalling;
    }

    private void inflateRows() {
        suiteList.removeAllViews();
        LayoutInflater inflater = LayoutInflater.from(this);
        rowViews = new View[DISPLAY_ORDER.length];
        for (int i = 0; i < DISPLAY_ORDER.length; i++) {
            final ComponentDef c = DISPLAY_ORDER[i];
            View row = inflater.inflate(R.layout.item_suite_row, suiteList, false);
            TextView name = (TextView) row.findViewById(R.id.row_name);
            TextView desc = (TextView) row.findViewById(R.id.row_desc);
            TextView pkg = (TextView) row.findViewById(R.id.row_package);
            Button action = (Button) row.findViewById(R.id.row_btn_action);
            name.setText(c.nameRes);
            desc.setText(c.descRes);
            pkg.setText(c.packageName);
            action.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    onRowAction(c);
                }
            });
            suiteList.addView(row);
            rowViews[i] = row;
            if (i < DISPLAY_ORDER.length - 1) {
                View divider = new View(this);
                divider.setBackgroundColor(0xFF2A2A2A);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT, 1);
                suiteList.addView(divider, lp);
            }
        }
    }

    /** Per-row Install / Update / Retry / Uninstall button. */
    private void onRowAction(ComponentDef c) {
        if (busy()) return;
        int state = computeState(c);
        if (state == STATE_MISSING || state == STATE_UPDATE || state == STATE_FAILED) {
            List<ComponentDef> one = new ArrayList<ComponentDef>();
            one.add(c);
            startInstallJob(sortForInstall(one), false);
        } else if (state == STATE_OK
                || (state == STATE_FAILED && isInstalled(c.packageName))) {
            if (isSuitePackage(c.packageName) && isInstalled(c.packageName)) {
                confirmUninstallOne(c);
            }
        }
    }

    private void warmEmbeddedVersions() {
        for (ComponentDef c : INSTALL_ORDER) {
            embeddedVersionByAsset.put(c.assetName, readEmbeddedVersionCode(c.assetName));
        }
    }

    private void refreshUi() {
        boolean suitePresent = suiteAssetsPresent();
        int installedCount = 0;
        int updateCount = 0;
        int needCount = 0;
        boolean anyFailed = false;
        boolean anyInstalled = false;

        for (int i = 0; i < DISPLAY_ORDER.length; i++) {
            ComponentDef c = DISPLAY_ORDER[i];
            int state = computeState(c);
            applyRow(rowViews[i], state, c);
            if (isInstalled(c.packageName)) {
                anyInstalled = true;
            }
            if (state == STATE_OK) {
                installedCount++;
            } else if (state == STATE_UPDATE) {
                installedCount++;
                updateCount++;
                needCount++;
            } else if (state == STATE_FAILED) {
                anyFailed = true;
                needCount++;
                if (isInstalled(c.packageName)) {
                    installedCount++;
                }
            } else if (state == STATE_MISSING || state == STATE_ASSET_MISSING) {
                needCount++;
            }
        }

        if (updateCount > 0) {
            suiteSummary.setText(getString(R.string.suite_summary_updates,
                    installedCount, DISPLAY_ORDER.length, updateCount));
        } else {
            suiteSummary.setText(getString(R.string.suite_summary,
                    installedCount, DISPLAY_ORDER.length));
        }

        if (!suitePresent) {
            status.setText(R.string.suite_missing);
            btnInstall.setEnabled(false);
            btnInstall.setText(R.string.install_missing);
            btnReinstall.setVisibility(View.GONE);
            btnUninstallAll.setVisibility(View.GONE);
            return;
        }

        // Surface install-apps need before the user taps when permission is missing.
        boolean needInstallPerm = Build.VERSION.SDK_INT >= 26
                && !getPackageManager().canRequestPackageInstalls();

        if (!installing && !uninstalling) {
            btnInstall.setEnabled(true);
            if (needCount == 0) {
                // Open does not need install-apps permission — don't scare with that copy here.
                btnInstall.setText(R.string.open_lw);
                status.setText(R.string.status_nothing_to_do);
                btnReinstall.setVisibility(View.VISIBLE);
            } else if (updateCount > 0 && needCount == updateCount && !anyFailed) {
                btnInstall.setText(R.string.update_suite);
                status.setText(needInstallPerm
                        ? R.string.status_need_permission
                        : R.string.status_ready);
                btnReinstall.setVisibility(View.GONE);
            } else {
                btnInstall.setText(R.string.install_missing);
                status.setText(needInstallPerm
                        ? R.string.status_need_permission
                        : R.string.status_ready);
                btnReinstall.setVisibility(View.GONE);
            }
            btnUninstallAll.setVisibility(anyInstalled ? View.VISIBLE : View.GONE);
            progress.setVisibility(View.GONE);
        }
    }

    private boolean allSuiteOk() {
        for (ComponentDef c : INSTALL_ORDER) {
            if (computeState(c) != STATE_OK) return false;
        }
        return true;
    }

    private int computeState(ComponentDef c) {
        if (!assetPresent(c.assetName)) {
            return STATE_ASSET_MISSING;
        }
        if (lastFailByPackage.containsKey(c.packageName)) {
            return STATE_FAILED;
        }
        if (!isInstalled(c.packageName)) {
            return STATE_MISSING;
        }
        long embedded = embeddedVersionCode(c.assetName);
        long installed = installedVersionCode(c.packageName);
        if (embedded > 0 && installed >= 0 && installed < embedded) {
            return STATE_UPDATE;
        }
        return STATE_OK;
    }

    private void applyRow(View row, int state, ComponentDef c) {
        TextView statusView = (TextView) row.findViewById(R.id.row_status);
        Button action = (Button) row.findViewById(R.id.row_btn_action);
        int label;
        int color;
        switch (state) {
            case STATE_OK:
                label = R.string.row_status_ok;
                color = COLOR_OK;
                break;
            case STATE_UPDATE:
                label = R.string.row_status_update;
                color = COLOR_UPDATE;
                break;
            case STATE_FAILED:
                label = R.string.row_status_failed;
                color = COLOR_FAILED;
                break;
            case STATE_ASSET_MISSING:
                label = R.string.row_status_asset_missing;
                color = COLOR_MUTED;
                break;
            case STATE_MISSING:
            default:
                label = R.string.row_status_missing;
                color = COLOR_MISSING;
                break;
        }
        statusView.setText(label);
        statusView.setTextColor(color);
        if (state == STATE_FAILED) {
            String detail = lastFailByPackage.get(c.packageName);
            if (detail != null && detail.length() > 0) {
                statusView.setContentDescription(detail);
            }
        }

        if (busy() || state == STATE_ASSET_MISSING) {
            action.setVisibility(View.GONE);
        } else if (state == STATE_MISSING) {
            action.setVisibility(View.VISIBLE);
            action.setText(R.string.row_install);
            action.setBackgroundColor(0xFFB01C2E);
            action.setEnabled(true);
        } else if (state == STATE_UPDATE) {
            action.setVisibility(View.VISIBLE);
            action.setText(R.string.row_update);
            action.setBackgroundColor(0xFF1565C0);
            action.setEnabled(true);
        } else if (state == STATE_FAILED) {
            action.setVisibility(View.VISIBLE);
            action.setText(R.string.row_retry);
            action.setBackgroundColor(0xFFB01C2E);
            action.setEnabled(true);
        } else if (state == STATE_OK && isSuitePackage(c.packageName)) {
            action.setVisibility(View.VISIBLE);
            action.setText(R.string.row_uninstall);
            action.setBackgroundColor(0xFF424242);
            action.setEnabled(true);
        } else {
            action.setVisibility(View.GONE);
        }
    }

    private boolean suiteAssetsPresent() {
        for (ComponentDef c : INSTALL_ORDER) {
            if (!assetPresent(c.assetName)) return false;
        }
        return true;
    }

    private boolean assetPresent(String assetName) {
        try {
            String[] names = getAssets().list("suite");
            if (names == null) return false;
            for (String n : names) {
                if (assetName.equals(n)) return true;
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }

    private boolean isInstalled(String pkg) {
        try {
            getPackageManager().getPackageInfo(pkg, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    private boolean isSuitePackage(String pkg) {
        return SUITE_PACKAGES.contains(pkg) && !PKG_SETUP.equals(pkg);
    }

    private long installedVersionCode(String pkg) {
        try {
            PackageInfo pi = getPackageManager().getPackageInfo(pkg, 0);
            if (Build.VERSION.SDK_INT >= 28) {
                return pi.getLongVersionCode();
            }
            return pi.versionCode;
        } catch (PackageManager.NameNotFoundException e) {
            return -1;
        }
    }

    private long embeddedVersionCode(String assetName) {
        Long cached = embeddedVersionByAsset.get(assetName);
        if (cached != null) return cached.longValue();
        long v = readEmbeddedVersionCode(assetName);
        embeddedVersionByAsset.put(assetName, v);
        return v;
    }

    private long readEmbeddedVersionCode(String assetName) {
        File tmp = null;
        try {
            tmp = File.createTempFile("lw-suite-", ".apk", getCacheDir());
            try (InputStream in = getAssets().open("suite/" + assetName);
                 OutputStream out = new FileOutputStream(tmp)) {
                byte[] buf = new byte[256 * 1024];
                int n;
                while ((n = in.read(buf)) >= 0) {
                    out.write(buf, 0, n);
                }
            }
            PackageInfo pi = getPackageManager().getPackageArchiveInfo(tmp.getAbsolutePath(), 0);
            if (pi == null) return -1;
            if (Build.VERSION.SDK_INT >= 28) {
                return pi.getLongVersionCode();
            }
            return pi.versionCode;
        } catch (Exception e) {
            return -1;
        } finally {
            if (tmp != null) {
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
            }
        }
    }

    private List<ComponentDef> componentsNeedingInstall() {
        List<ComponentDef> out = new ArrayList<ComponentDef>();
        for (ComponentDef c : INSTALL_ORDER) {
            if (!assetPresent(c.assetName)) continue;
            int state = computeState(c);
            if (state == STATE_MISSING || state == STATE_UPDATE || state == STATE_FAILED) {
                out.add(c);
            }
        }
        return out;
    }

    private List<ComponentDef> allInstallableComponents() {
        List<ComponentDef> out = new ArrayList<ComponentDef>();
        for (ComponentDef c : INSTALL_ORDER) {
            if (assetPresent(c.assetName)) {
                out.add(c);
            }
        }
        return out;
    }

    /** Ensure accessory → wearable → plugin regardless of selection order. */
    private List<ComponentDef> sortForInstall(List<ComponentDef> selected) {
        List<ComponentDef> out = new ArrayList<ComponentDef>();
        Set<String> want = new HashSet<String>();
        for (ComponentDef c : selected) {
            want.add(c.packageName);
        }
        for (ComponentDef c : INSTALL_ORDER) {
            if (want.contains(c.packageName)) {
                out.add(c);
            }
        }
        return out;
    }

    private void startInstallJob(List<ComponentDef> todo, boolean reinstallAll) {
        if (busy()) return;
        if (todo == null || todo.isEmpty()) {
            status.setText(R.string.status_nothing_to_do);
            refreshUi();
            return;
        }
        List<ComponentDef> sorted = reinstallAll ? todo : sortForInstall(todo);
        if (Build.VERSION.SDK_INT >= 26 && !getPackageManager().canRequestPackageInstalls()) {
            pendingInstallJob = sorted;
            status.setText(R.string.status_need_permission);
            Intent i = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:" + getPackageName()));
            startActivity(i);
            return;
        }
        runInstall(sorted);
    }

    private void runInstall(final List<ComponentDef> todo) {
        if (busy()) return;
        if (todo == null || todo.isEmpty()) {
            refreshUi();
            return;
        }
        for (ComponentDef c : todo) {
            lastFailByPackage.remove(c.packageName);
        }
        installing = true;
        btnInstall.setEnabled(false);
        btnReinstall.setEnabled(false);
        btnUninstallAll.setEnabled(false);
        progress.setVisibility(View.VISIBLE);
        progress.setIndeterminate(true);
        status.setText(R.string.status_installing);
        new Thread(new Runnable() {
            @Override public void run() {
                try {
                    installSelected(todo);
                    main.post(new Runnable() {
                        @Override public void run() {
                            if (!installing) return;
                            installing = false;
                            progress.setVisibility(View.GONE);
                            showInstallFinishedStatus(todo);
                            refreshUi();
                            // Per-component perms already ran; NL + Open when suite is complete.
                            if (allSuiteOk()) {
                                Toast.makeText(MainActivity.this, R.string.status_done,
                                        Toast.LENGTH_LONG).show();
                                promptNotificationAccessThenOpen();
                            }
                        }
                    });
                } catch (final Exception e) {
                    main.post(new Runnable() {
                        @Override public void run() {
                            installing = false;
                            btnInstall.setEnabled(true);
                            btnReinstall.setEnabled(true);
                            btnUninstallAll.setEnabled(true);
                            progress.setVisibility(View.GONE);
                            String msg = e.getMessage() == null
                                    ? e.getClass().getSimpleName() : e.getMessage();
                            status.setText(getString(R.string.status_failed, msg));
                            refreshUi();
                        }
                    });
                }
            }
        }, "lw-setup-install").start();
    }

    private void installSelected(List<ComponentDef> todo) throws Exception {
        PackageInstaller installer = getPackageManager().getPackageInstaller();
        for (int i = 0; i < todo.size(); i++) {
            final ComponentDef c = todo.get(i);
            final int index = i;
            final int total = todo.size();
            main.post(new Runnable() {
                @Override public void run() {
                    progress.setIndeterminate(false);
                    progress.setMax(total);
                    progress.setProgress(index);
                    status.setText(getString(R.string.status_installing_one,
                            getString(c.nameRes), index + 1, total));
                }
            });
            try {
                installOne(installer, "suite/" + c.assetName, c.packageName,
                        i == todo.size() - 1);
                lastFailByPackage.remove(c.packageName);
                // Flip that row to Installed before permissions / next package.
                main.post(new Runnable() {
                    @Override public void run() {
                        refreshUi();
                        progress.setVisibility(View.VISIBLE);
                        progress.setIndeterminate(false);
                        progress.setMax(total);
                        progress.setProgress(index + 1);
                        status.setText(getString(R.string.status_permissions_one,
                                getString(c.nameRes), index + 1, total));
                        btnInstall.setEnabled(false);
                    }
                });
                // Prompt permissions for this component before the next install.
                awaitPermsAfterInstall(c, index + 1, total);
            } catch (Exception e) {
                String msg = e.getMessage() == null ? e.getClass().getSimpleName() : e.getMessage();
                lastFailByPackage.put(c.packageName, msg);
                throw e;
            }
        }
        main.post(new Runnable() {
            @Override public void run() {
                progress.setProgress(todo.size());
            }
        });
    }

    private void installOne(PackageInstaller installer, String assetPath, String packageName,
                            boolean last) throws Exception {
        PackageInstaller.SessionParams params =
                new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        params.setAppPackageName(packageName);
        int sessionId = installer.createSession(params);
        PackageInstaller.Session session = installer.openSession(sessionId);
        try {
            try (InputStream in = getAssets().open(assetPath);
                 OutputStream out = session.openWrite("base.apk", 0, -1)) {
                byte[] buf = new byte[256 * 1024];
                int n;
                while ((n = in.read(buf)) >= 0) {
                    out.write(buf, 0, n);
                }
                session.fsync(out);
            }
            Intent callback = new Intent(this, InstallResultReceiver.class);
            callback.setAction(ACTION_INSTALL_STATUS);
            callback.putExtra("lw_last", last);
            callback.putExtra("lw_asset", assetPath);
            callback.putExtra("lw_package", packageName);
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 31) {
                flags |= PendingIntent.FLAG_MUTABLE;
            }
            PendingIntent pi = PendingIntent.getBroadcast(this, sessionId, callback, flags);
            InstallGate.begin();
            session.commit(pi.getIntentSender());
            session = null;
            InstallGate.await(180000);
            int st = InstallGate.lastStatus();
            String msg = InstallGate.lastMessage();
            if (st != PackageInstaller.STATUS_SUCCESS) {
                throw new IllegalStateException(msg == null ? ("status=" + st) : msg);
            }
        } finally {
            if (session != null) {
                try { session.abandon(); } catch (Exception ignored) {}
            }
        }
    }

    private void showInstallFinishedStatus(List<ComponentDef> justInstalled) {
        if (allSuiteOk()) {
            status.setText(R.string.status_done);
            return;
        }
        if (justInstalled != null && justInstalled.size() == 1) {
            status.setText(getString(R.string.status_component_done,
                    getString(justInstalled.get(0).nameRes)));
            return;
        }
        status.setText(R.string.status_ready);
    }

    /**
     * Launch this component's LwPerms screen (Step X of Y) and block the install
     * thread until the user returns to Manager.
     */
    private void awaitPermsAfterInstall(final ComponentDef c, final int step, final int total)
            throws InterruptedException {
        PermGate.begin();
        main.post(new Runnable() {
            @Override public void run() {
                status.setText(getString(R.string.status_permissions_one,
                        getString(c.nameRes), step, total));
                Intent i = new Intent();
                i.setComponent(new ComponentName(c.packageName, LW_PERMS_ACTIVITY));
                // Must NOT use NEW_TASK — we need onActivityResult back here.
                i.putExtra("lw_return_to_caller", true);
                i.putExtra("lw_open_watchmanager", false);
                i.putExtra("lw_step_index", step);
                i.putExtra("lw_step_total", total);
                try {
                    startActivityForResult(i, REQ_PERMS);
                } catch (Exception e) {
                    Toast.makeText(MainActivity.this,
                            "Could not open permissions for " + getString(c.nameRes),
                            Toast.LENGTH_LONG).show();
                    PermGate.complete();
                }
            }
        });
        PermGate.await(600000);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_PERMS) {
            PermGate.complete();
        } else if (requestCode == LwSupportLogs.REQUEST_PLUGIN_DIAG) {
            LwSupportLogs.onPluginDiagResult(this, resultCode, data);
        }
    }

    private void handleInstallCallback(Intent intent) {
        if (intent == null) return;
        if (!ACTION_INSTALL_STATUS.equals(intent.getAction())) return;
        int installStatus = intent.getIntExtra(PackageInstaller.EXTRA_STATUS,
                PackageInstaller.STATUS_FAILURE);
        String msg = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE);
        String pkg = intent.getStringExtra("lw_package");
        // Success UI / per-component perms / Open are owned by the install thread.
        // Only take over on hard failure so we do not race interleaved LwPerms.
        if (installStatus == PackageInstaller.STATUS_SUCCESS) {
            if (pkg != null) lastFailByPackage.remove(pkg);
            return;
        }
        if (installStatus != PackageInstaller.STATUS_PENDING_USER_ACTION) {
            installing = false;
            PermGate.complete(); // unblock if we were about to ask perms
            if (pkg != null) {
                lastFailByPackage.put(pkg, msg == null ? String.valueOf(installStatus) : msg);
            }
            btnInstall.setEnabled(true);
            btnReinstall.setEnabled(true);
            btnUninstallAll.setEnabled(true);
            progress.setVisibility(View.GONE);
            status.setText(getString(R.string.status_failed,
                    msg == null ? String.valueOf(installStatus) : msg));
            refreshUi();
        }
    }

    private void handleUninstallCallback(Intent intent) {
        if (intent == null) return;
        if (!ACTION_UNINSTALL_STATUS.equals(intent.getAction())) return;
        int statusCode = intent.getIntExtra(PackageInstaller.EXTRA_STATUS,
                PackageInstaller.STATUS_FAILURE);
        if (statusCode == PackageInstaller.STATUS_PENDING_USER_ACTION) {
            Intent confirm = intent.getParcelableExtra(Intent.EXTRA_INTENT);
            if (confirm != null) {
                try {
                    startActivity(confirm);
                } catch (Exception e) {
                    Toast.makeText(this, "Could not open uninstall confirmation",
                            Toast.LENGTH_LONG).show();
                }
            }
            return;
        }
        String pkg = intent.getStringExtra("lw_uninstall_package");
        if (pkg == null) pkg = awaitingUninstallPkg;
        if (statusCode == PackageInstaller.STATUS_SUCCESS) {
            if (pkg != null) removeFromUninstallQueue(pkg);
            awaitingUninstallPkg = null;
            uninstallRecheckAttempts = 0;
            launchNextUninstall();
        } else {
            // User cancelled or failure — stop the queue.
            awaitingUninstallPkg = null;
            uninstallQueue.clear();
            uninstalling = false;
            refreshUi();
        }
    }

    private void confirmUninstallOne(final ComponentDef c) {
        new AlertDialog.Builder(this)
                .setMessage(getString(R.string.confirm_uninstall_one, getString(c.nameRes)))
                .setPositiveButton(R.string.confirm_uninstall_positive,
                        new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface dialog, int which) {
                                uninstallQueue.clear();
                                uninstallQueue.add(c.packageName);
                                uninstalling = true;
                                launchNextUninstall();
                            }
                        })
                .setNegativeButton(R.string.confirm_cancel, null)
                .show();
    }

    private void confirmUninstallAll() {
        new AlertDialog.Builder(this)
                .setMessage(R.string.confirm_uninstall_all)
                .setPositiveButton(R.string.confirm_uninstall_positive,
                        new DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(DialogInterface dialog, int which) {
                                uninstallQueue.clear();
                                for (ComponentDef c : UNINSTALL_ORDER) {
                                    if (isInstalled(c.packageName) && isSuitePackage(c.packageName)) {
                                        uninstallQueue.add(c.packageName);
                                    }
                                }
                                if (uninstallQueue.isEmpty()) {
                                    refreshUi();
                                    return;
                                }
                                uninstalling = true;
                                launchNextUninstall();
                            }
                        })
                .setNegativeButton(R.string.confirm_cancel, null)
                .show();
    }

    private void removeFromUninstallQueue(String pkg) {
        while (uninstallQueue.remove(pkg)) {
            // remove all copies
        }
    }

    private void launchNextUninstall() {
        while (!uninstallQueue.isEmpty()) {
            String pkg = uninstallQueue.get(0);
            if (!isSuitePackage(pkg) || PKG_SETUP.equals(pkg) || !isInstalled(pkg)) {
                uninstallQueue.remove(0);
                continue;
            }
            awaitingUninstallPkg = pkg;
            status.setText(R.string.status_uninstalling);
            btnInstall.setEnabled(false);
            btnReinstall.setEnabled(false);
            btnUninstallAll.setEnabled(false);
            if (!startUninstall(pkg)) {
                awaitingUninstallPkg = null;
                uninstallQueue.clear();
                uninstalling = false;
                Toast.makeText(this, "Could not open uninstall for " + pkg, Toast.LENGTH_LONG).show();
                refreshUi();
            }
            return;
        }
        awaitingUninstallPkg = null;
        uninstalling = false;
        refreshUi();
    }

    /**
     * Prefer PackageInstaller.uninstall (Manager is installer-of-record for suite APKs).
     * Fall back to ACTION_DELETE / UNINSTALL_PACKAGE system sheet.
     */
    private boolean startUninstall(String pkg) {
        try {
            Intent callback = new Intent(this, MainActivity.class);
            callback.setAction(ACTION_UNINSTALL_STATUS);
            callback.putExtra("lw_uninstall_package", pkg);
            callback.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP);
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 31) {
                flags |= PendingIntent.FLAG_MUTABLE;
            }
            PendingIntent pi = PendingIntent.getActivity(
                    this, Math.abs(pkg.hashCode()) | 0x750000, callback, flags);
            getPackageManager().getPackageInstaller().uninstall(pkg, pi.getIntentSender());
            return true;
        } catch (Exception first) {
            try {
                Intent i = new Intent(Intent.ACTION_DELETE);
                i.setData(Uri.fromParts("package", pkg, null));
                i.addCategory(Intent.CATEGORY_DEFAULT);
                i.putExtra(Intent.EXTRA_RETURN_RESULT, true);
                startActivity(i);
                return true;
            } catch (Exception second) {
                try {
                    Intent i = new Intent(Intent.ACTION_UNINSTALL_PACKAGE);
                    i.setData(Uri.fromParts("package", pkg, null));
                    i.putExtra(Intent.EXTRA_RETURN_RESULT, true);
                    startActivity(i);
                    return true;
                } catch (Exception third) {
                    return false;
                }
            }
        }
    }

    /**
     * After returning from a system uninstall sheet (or delayed recheck):
     * continue if the awaited package is gone; stop if the user cancelled.
     * Samsung package removal often lags past the first onResume, so we poll
     * a few times before treating "still installed" as cancel.
     */
    private void finishAwaitingUninstall(boolean fromPackageRemoved) {
        if (!uninstalling || awaitingUninstallPkg == null) {
            if (!installing) refreshUi();
            return;
        }
        String pkg = awaitingUninstallPkg;
        if (!isInstalled(pkg) || fromPackageRemoved) {
            uninstallRecheckAttempts = 0;
            removeFromUninstallQueue(pkg);
            awaitingUninstallPkg = null;
            launchNextUninstall();
            return;
        }
        uninstallRecheckAttempts++;
        // ~0.6s + 0.8s + 1.2s ≈ 2.6s of grace for the system remover.
        if (uninstallRecheckAttempts < 3) {
            main.postDelayed(uninstallRecheck, 400 + uninstallRecheckAttempts * 400);
            return;
        }
        // Still installed after polls — user cancelled the system sheet.
        uninstallRecheckAttempts = 0;
        awaitingUninstallPkg = null;
        uninstallQueue.clear();
        uninstalling = false;
        refreshUi();
    }

    /** True when Legacy Plugin NotificationListener is in enabled_notification_listeners. */
    private boolean isNotificationListenerEnabled() {
        try {
            String flat = Settings.Secure.getString(getContentResolver(),
                    "enabled_notification_listeners");
            if (flat == null || flat.length() == 0) return false;
            return flat.toLowerCase().contains(NL_FLAT_HINT.toLowerCase());
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Post-suite step: Notification Listener access (≠ POST_NOTIFICATIONS).
     * Deep-links Settings; Skip continues into the perm chain / Open.
     */
    private void promptNotificationAccessThenOpen() {
        if (!isInstalled(PKG_ACCESSORY)
                || !isInstalled(PKG_WEARABLE)
                || !isInstalled(PKG_PLUGIN)) {
            Toast.makeText(this, "Suite install incomplete — reopen Manager and install again",
                    Toast.LENGTH_LONG).show();
            return;
        }
        if (isNotificationListenerEnabled()) {
            openPermissionChainThenWatchmanager();
            return;
        }
        status.setText(R.string.status_notification_access);
        new AlertDialog.Builder(this)
                .setTitle(R.string.nl_title)
                .setMessage(R.string.nl_message)
                .setPositiveButton(R.string.nl_open_settings, new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface dialog, int which) {
                        pendingOpenAfterNl = true;
                        try {
                            startActivity(new Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS));
                        } catch (Exception e) {
                            pendingOpenAfterNl = false;
                            Toast.makeText(MainActivity.this,
                                    "Could not open notification access settings",
                                    Toast.LENGTH_LONG).show();
                            openPermissionChainThenWatchmanager();
                        }
                    }
                })
                .setNeutralButton(R.string.nl_skip, new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface dialog, int which) {
                        openPermissionChainThenWatchmanager();
                    }
                })
                .setCancelable(false)
                .show();
    }

    /**
     * PackageInstaller cannot grant runtime perms across packages. After install,
     * walk accessory → wearable → gearoplugin permission gates, then open Legacy Wearable.
     */
    private void openPermissionChainThenWatchmanager() {
        if (!isInstalled(PKG_ACCESSORY)
                || !isInstalled(PKG_WEARABLE)
                || !isInstalled(PKG_PLUGIN)) {
            Toast.makeText(this, "Suite install incomplete — reopen Manager and install again",
                    Toast.LENGTH_LONG).show();
            return;
        }
        try {
            startActivity(buildFullPermChain());
            finish();
        } catch (Exception e) {
            Toast.makeText(this,
                    "Could not open permission setup. Reopen Manager and tap Open Legacy Wearable.",
                    Toast.LENGTH_LONG).show();
        }
    }

    /**
     * accessory LwPerms → watchmanager LwPerms → gearoplugin LwPerms → WM launch.
     */
    private Intent buildFullPermChain() {
        Intent acc = new Intent();
        acc.setComponent(new ComponentName(PKG_ACCESSORY, LW_PERMS_ACTIVITY));
        acc.putExtra("lw_next_package", PKG_WEARABLE);
        acc.putExtra("lw_next_activity", LW_PERMS_ACTIVITY);
        acc.putExtra("lw_chain_package", PKG_PLUGIN);
        acc.putExtra("lw_chain_activity", LW_PERMS_ACTIVITY);
        acc.putExtra("lw_open_watchmanager", true);
        acc.putExtra("lw_step_index", 1);
        acc.putExtra("lw_step_total", 3);
        acc.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        return acc;
    }

    private void openLegacyWearable() {
        if (isInstalled(PKG_ACCESSORY)
                && isInstalled(PKG_WEARABLE)
                && isInstalled(PKG_PLUGIN)) {
            promptNotificationAccessThenOpen();
            return;
        }
        Toast.makeText(this, "Suite install incomplete — install missing components first",
                Toast.LENGTH_LONG).show();
    }

    static long readEmbeddedVersionCodeForReport(MainActivity activity, String assetName) {
        return activity.readEmbeddedVersionCode(assetName);
    }

    static String formatInstallFailuresForReport() {
        MainActivity a = sInstanceForReport;
        if (a == null || a.lastFailByPackage.isEmpty()) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> e : a.lastFailByPackage.entrySet()) {
            sb.append(e.getKey()).append('=').append(e.getValue()).append('\n');
        }
        return sb.toString();
    }

    private static final class ComponentDef {
        final int nameRes;
        final int descRes;
        final String packageName;
        final String assetName;

        ComponentDef(int nameRes, int descRes, String packageName, String assetName) {
            this.nameRes = nameRes;
            this.descRes = descRes;
            this.packageName = packageName;
            this.assetName = assetName;
        }
    }
}
