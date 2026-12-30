package com.legacywearable.perm;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

/**
 * First-run permission gate for Legacy Wearable suite packages.
 * Manager opens this after each component install (return-to-caller) or as a
 * labeled Step X of Y chain before opening Legacy Wearable.
 */
public class LwPermsActivity extends Activity {
    public static final String EXTRA_NEXT_PACKAGE = "lw_next_package";
    public static final String EXTRA_NEXT_ACTIVITY = "lw_next_activity";
    /** Optional second hop after EXTRA_NEXT_* (promoted to next when starting the first hop). */
    public static final String EXTRA_CHAIN_PACKAGE = "lw_chain_package";
    public static final String EXTRA_CHAIN_ACTIVITY = "lw_chain_activity";
    public static final String EXTRA_OPEN_WATCHMANAGER = "lw_open_watchmanager";
    /** When true, finish back to the caller (Manager) — do not chain or open WM. */
    public static final String EXTRA_RETURN_TO_CALLER = "lw_return_to_caller";
    /** 1-based step index for batched / chained flows (0 = omit). */
    public static final String EXTRA_STEP_INDEX = "lw_step_index";
    public static final String EXTRA_STEP_TOTAL = "lw_step_total";

    private static final int REQ = 0x4c57; // 'LW' primary GATE+ASK_EXTRA
    private static final int REQ_SMS = 0x4c53; // 'LS' plugin SMS second-step

    private TextView statusLine;
    private boolean awaitingResult;
    private boolean finishingFlow;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (LwRuntimePerms.hasCritical(this)) {
            continueFlow();
            return;
        }
        setContentView(buildUi());
        refreshStatus();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (finishingFlow) return;
        if (LwRuntimePerms.hasCritical(this)) {
            continueFlow();
            return;
        }
        if (statusLine != null) {
            refreshStatus();
        }
    }

    private View buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.BLACK);
        int pad = dp(28);
        root.setPadding(pad, pad, pad, pad);
        root.setGravity(Gravity.CENTER_HORIZONTAL);

        TextView title = new TextView(this);
        title.setText(componentTitle());
        title.setTextColor(Color.WHITE);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 24);
        title.setPadding(0, dp(36), 0, dp(8));
        root.addView(title, matchWrap());

        TextView step = new TextView(this);
        step.setText(stepSubtitle());
        step.setTextColor(0xFFE0E0E0);
        step.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        step.setPadding(0, 0, 0, dp(16));
        root.addView(step, matchWrap());

        TextView body = new TextView(this);
        body.setText(bodyCopy());
        body.setTextColor(0xFFB0B0B0);
        body.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        body.setLineSpacing(dp(3), 1f);
        root.addView(body, matchWrap());

        statusLine = new TextView(this);
        statusLine.setTextColor(0xFFFFB74D);
        statusLine.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        statusLine.setPadding(0, dp(16), 0, 0);
        statusLine.setLineSpacing(dp(2), 1f);
        root.addView(statusLine, matchWrap());

        Button go = new Button(this);
        go.setText("Continue");
        go.setAllCaps(false);
        go.setTextColor(Color.WHITE);
        go.setBackgroundColor(0xFFB01C2E);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        lp.topMargin = dp(28);
        go.setLayoutParams(lp);
        go.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { ask(); }
        });
        root.addView(go);

        Button settings = new Button(this);
        settings.setText("Open app settings");
        settings.setAllCaps(false);
        settings.setTextColor(Color.WHITE);
        settings.setBackgroundColor(0xFF333333);
        LinearLayout.LayoutParams lpS = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        lpS.topMargin = dp(12);
        settings.setLayoutParams(lpS);
        settings.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { openAppSettings(); }
        });
        root.addView(settings);

        Button skip = new Button(this);
        skip.setText(returnToCaller() ? "Skip for now" : "Exit");
        skip.setAllCaps(false);
        skip.setTextColor(Color.WHITE);
        skip.setBackgroundColor(0xFF222222);
        LinearLayout.LayoutParams lp2 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
        lp2.topMargin = dp(12);
        skip.setLayoutParams(lp2);
        skip.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (returnToCaller()) {
                    // Let Manager continue installing other components; Open stays fail-closed.
                    setResult(RESULT_CANCELED);
                    finish();
                    return;
                }
                Toast.makeText(LwPermsActivity.this,
                        "Permissions are required before pairing can finish.",
                        Toast.LENGTH_LONG).show();
                finish();
            }
        });
        root.addView(skip);
        return root;
    }

    private String bodyCopy() {
        String needs;
        if (isAccessory()) {
            needs = "Nearby devices / Bluetooth, Location, and Notifications";
        } else if ("com.legacywearable.gearoplugin".equals(getPackageName())) {
            needs = "Nearby devices / Bluetooth, Location (While using the app), Phone, Notifications, contacts, call logs, calendar, microphone, photos and media, and reading SMS (asked after the other prompts)";
        } else {
            needs = "Nearby devices / Bluetooth, Location (While using the app), Phone, and Notifications";
        }
        if (returnToCaller()) {
            return "Grant permissions for this component, then you will return to Manager"
                    + (stepTotal() > 1 ? " for the next install step." : ".")
                    + "\n\nNeeds: " + needs + ".\n\nTap Continue and choose Allow on every system prompt."
                    + ("com.legacywearable.gearoplugin".equals(getPackageName())
                        ? "\n\nFor background weather and Find my phone, later set Location to “Allow all the time” in this component’s app settings."
                        : "");
        }
        if (stepTotal() > 1) {
            return "Needs: " + needs + ".\n\nThis is step " + stepIndex() + " of " + stepTotal()
                    + " — one screen per suite component.\n\nTap Continue and choose Allow on every system prompt.";
        }
        return "Needs: " + needs + ".\n\nTap Continue and choose Allow on every system prompt.";
    }

    private void refreshStatus() {
        // Show GATE first; extras are optional for pairing but still listed if missing.
        List<String> gate = LwRuntimePerms.missing(this, LwRuntimePerms.GATE);
        List<String> miss = LwRuntimePerms.missingAsk(this);
        if (gate.isEmpty() && miss.isEmpty()) {
            statusLine.setText("All required permissions granted.");
            statusLine.setTextColor(0xFF81C784);
            return;
        }
        if (gate.isEmpty()) {
            statusLine.setTextColor(0xFF81C784);
            statusLine.setText("Pairing-ready. Optional still useful:\n• " + humanize(miss));
            return;
        }
        statusLine.setTextColor(0xFFFFB74D);
        statusLine.setText("Still needed:\n• " + humanize(gate));
    }

    private static String humanize(List<String> perms) {
        List<String> labels = new ArrayList<String>();
        for (String p : perms) {
            if (p == null) continue;
            if (p.contains("BLUETOOTH")) labels.add("Nearby devices / Bluetooth");
            else if (p.contains("LOCATION")) labels.add("Location");
            else if (p.contains("CALL_LOG") || p.contains("OUTGOING_CALLS")) labels.add("Call logs");
            else if (p.contains("PHONE")) labels.add("Phone");
            else if (p.contains("SMS")) labels.add("SMS");
            else if (p.contains("CONTACTS")) labels.add("Contacts");
            else if (p.contains("NOTIFICATION")) labels.add("Notifications");
            else if (p.contains("CALENDAR")) labels.add("Calendar");
            else if (p.contains("GET_ACCOUNTS")) labels.add("Contacts");
            else if (p.contains("RECORD_AUDIO")) labels.add("Microphone");
            else if (p.contains("READ_MEDIA") || p.contains("STORAGE")) labels.add("Photos and media");
            else labels.add(p.replace("android.permission.", ""));
        }
        List<String> uniq = new ArrayList<String>();
        for (String l : labels) {
            if (!uniq.contains(l)) uniq.add(l);
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < uniq.size(); i++) {
            if (i > 0) sb.append("\n• ");
            sb.append(uniq.get(i));
        }
        return sb.toString();
    }

    private void ask() {
        if (awaitingResult) return;
        // Primary ask = GATE + ASK_EXTRA (no SMS). SMS is a second step on plugin only.
        List<String> miss = LwRuntimePerms.missingAsk(this);
        if (miss.isEmpty()) {
            if (askSmsIfNeeded()) return;
            continueFlow();
            return;
        }
        boolean anyBlocked = false;
        for (String p : miss) {
            if (!shouldShowRequestPermissionRationale(p)
                    && checkSelfPermission(p) != android.content.pm.PackageManager.PERMISSION_GRANTED) {
                if (awaitingResult || getPreferences(MODE_PRIVATE).getBoolean("lw_asked_once", false)) {
                    anyBlocked = true;
                    break;
                }
            }
        }
        getPreferences(MODE_PRIVATE).edit().putBoolean("lw_asked_once", true).apply();
        if (anyBlocked) {
            Toast.makeText(this,
                    "Enable the listed permissions in App info, then return here.",
                    Toast.LENGTH_LONG).show();
            openAppSettings();
            return;
        }
        awaitingResult = true;
        requestPermissions(miss.toArray(new String[0]), REQ);
    }

    /** Plugin-only second step, kept apart from the primary batch. */
    private boolean askSmsIfNeeded() {
        if (!"com.legacywearable.gearoplugin".equals(getPackageName())) return false;
        List<String> sms = LwRuntimePerms.missingSms(this);
        if (sms.isEmpty()) return false;
        if (getPreferences(MODE_PRIVATE).getBoolean("lw_sms_asked_once", false)) {
            // Already tried once this install — don't loop; continue with soft deny.
            return false;
        }
        getPreferences(MODE_PRIVATE).edit().putBoolean("lw_sms_asked_once", true).apply();
        awaitingResult = true;
        requestPermissions(sms.toArray(new String[0]), REQ_SMS);
        return true;
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        awaitingResult = false;
        if (requestCode == REQ_SMS) {
            refreshStatus();
            // SMS is soft — never block pairing / continue after the second step.
            continueFlow();
            return;
        }
        if (requestCode != REQ) return;
        refreshStatus();
        if (LwRuntimePerms.hasCritical(this)) {
            // GATE ok — ask SMS next on plugin, else continue (ASK_EXTRA may be partial).
            if (askSmsIfNeeded()) return;
            continueFlow();
            return;
        }
        List<String> miss = LwRuntimePerms.missing(this, LwRuntimePerms.GATE);
        Toast.makeText(this,
                "Still need: " + humanize(miss).replace("\n• ", ", "),
                Toast.LENGTH_LONG).show();
    }

    private void openAppSettings() {
        Intent i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
        i.setData(Uri.parse("package:" + getPackageName()));
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        try {
            startActivity(i);
        } catch (Exception e) {
            Toast.makeText(this, "Open Settings → Apps → " + componentTitle() + " → Permissions",
                    Toast.LENGTH_LONG).show();
        }
    }

    private void continueFlow() {
        if (finishingFlow) return;
        if (!LwRuntimePerms.hasCritical(this)) {
            if (statusLine == null) {
                setContentView(buildUi());
            }
            refreshStatus();
            Toast.makeText(this,
                    "Still need: " + humanize(LwRuntimePerms.missing(this, LwRuntimePerms.GATE))
                            .replace("\n• ", ", "),
                    Toast.LENGTH_LONG).show();
            return;
        }

        Intent i = getIntent();
        if (returnToCaller()) {
            finishingFlow = true;
            setResult(RESULT_OK);
            finish();
            return;
        }

        String nextPkg = i != null ? i.getStringExtra(EXTRA_NEXT_PACKAGE) : null;
        String nextAct = i != null ? i.getStringExtra(EXTRA_NEXT_ACTIVITY) : null;
        String chainPkg = i != null ? i.getStringExtra(EXTRA_CHAIN_PACKAGE) : null;
        String chainAct = i != null ? i.getStringExtra(EXTRA_CHAIN_ACTIVITY) : null;
        boolean openWm = i == null || i.getBooleanExtra(EXTRA_OPEN_WATCHMANAGER, true);
        int step = stepIndex();
        int total = stepTotal();

        if (!isAllowedTarget(chainPkg, chainAct)) {
            chainPkg = null;
            chainAct = null;
        }
        if (isAllowedTarget(nextPkg, nextAct)) {
            Intent next = new Intent();
            next.setComponent(new ComponentName(nextPkg, nextAct));
            next.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            next.putExtra(EXTRA_OPEN_WATCHMANAGER, openWm);
            if (chainPkg != null && chainAct != null) {
                next.putExtra(EXTRA_NEXT_PACKAGE, chainPkg);
                next.putExtra(EXTRA_NEXT_ACTIVITY, chainAct);
            }
            if (step > 0 && total > 0) {
                next.putExtra(EXTRA_STEP_INDEX, step + 1);
                next.putExtra(EXTRA_STEP_TOTAL, total);
            }
            try {
                finishingFlow = true;
                startActivity(next);
            } catch (Exception e) {
                finishingFlow = false;
                Toast.makeText(this, "Could not continue. Open Legacy Wearable Manager and try again.", Toast.LENGTH_LONG).show();
                return;
            }
        } else if (openWm) {
            if (!LwRuntimePerms.packageHasCritical(this, "com.legacywearable.accessory")
                    && !"com.legacywearable.accessory".equals(getPackageName())) {
                Intent acc = new Intent();
                acc.setComponent(new ComponentName(
                        "com.legacywearable.accessory",
                        "com.legacywearable.perm.LwPermsActivity"));
                acc.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                acc.putExtra(EXTRA_OPEN_WATCHMANAGER, true);
                if (total > 0) {
                    acc.putExtra(EXTRA_STEP_INDEX, 1);
                    acc.putExtra(EXTRA_STEP_TOTAL, total);
                }
                try {
                    finishingFlow = true;
                    startActivity(acc);
                } catch (Exception e) {
                    finishingFlow = false;
                    Toast.makeText(this,
                            "Allow Bluetooth for Legacy Accessory, then open Legacy Wearable again.",
                            Toast.LENGTH_LONG).show();
                    return;
                }
                finish();
                return;
            }
            Intent launch = getPackageManager()
                    .getLaunchIntentForPackage("com.legacywearable.watchmanager");
            if (launch != null) {
                launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                finishingFlow = true;
                startActivity(launch);
            }
        }
        finishingFlow = true;
        finish();
    }

    /** This activity is exported, so only known suite screens may be launched from extras. */
    private static boolean isAllowedTarget(String pkg, String act) {
        if (pkg == null || act == null) return false;
        boolean plugin = "com.legacywearable.gearoplugin".equals(pkg);
        if (!plugin && !"com.legacywearable.accessory".equals(pkg)
                && !"com.legacywearable.watchmanager".equals(pkg)) {
            return false;
        }
        if (LwPermsActivity.class.getName().equals(act)) return true;
        return plugin && ("com.samsung.android.gearoplugin.activity.HMRootActivity".equals(act)
                || "com.samsung.android.gearoplugin.activity.HMLaunchActivity".equals(act));
    }

    private boolean returnToCaller() {
        Intent i = getIntent();
        return i != null && i.getBooleanExtra(EXTRA_RETURN_TO_CALLER, false);
    }

    private int stepIndex() {
        Intent i = getIntent();
        return i != null ? i.getIntExtra(EXTRA_STEP_INDEX, 0) : 0;
    }

    private int stepTotal() {
        Intent i = getIntent();
        return i != null ? i.getIntExtra(EXTRA_STEP_TOTAL, 0) : 0;
    }

    private boolean isAccessory() {
        return "com.legacywearable.accessory".equals(getPackageName());
    }

    private String componentTitle() {
        String pkg = getPackageName();
        if ("com.legacywearable.accessory".equals(pkg)) return "Legacy Accessory";
        if ("com.legacywearable.watchmanager".equals(pkg)) return "Legacy Wearable App";
        if ("com.legacywearable.gearoplugin".equals(pkg)) return "Legacy Plugin";
        return pkg;
    }

    private String stepSubtitle() {
        int step = stepIndex();
        int total = stepTotal();
        if (step > 0 && total > 0) {
            return "Permissions · Step " + step + " of " + total;
        }
        return "Permissions for this component";
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private static LinearLayout.LayoutParams matchWrap() {
        return new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }
}
