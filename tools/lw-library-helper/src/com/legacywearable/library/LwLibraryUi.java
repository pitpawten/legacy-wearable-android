package com.legacywearable.library;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;

import com.samsung.android.gearoplugin.localstore.LocalPackageRecord;
import com.samsung.android.gearoplugin.localstore.LocalStore;

import java.io.File;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Library screen: three top-level lists (All / Faces / Apps),
 * compact rows with a status pill (Phone only / On watch / Both), and an anchored
 * pop-out with the row's actions. Dark palette matches stock Apps screens.
 * Hosted by {@link LwLibraryFragment}; the title/back arrow come from the activity
 * toolbar (initActionBar) and Import is a toolbar menu item.
 */
public final class LwLibraryUi {
    private static final String TAG = "LwLibraryUi";
    private static final int ID_ROOT = 0x4C570001;
    private static final int ID_LIST = 0x4C570002;
    private static final int ID_BANNER = 0x4C570003;
    private static final int ID_EMPTY = 0x4C570004;
    private static final int TAB_ALL = 0x4C570010;
    private static final int TAB_FACE = 0x4C570011;
    private static final int TAB_APP = 0x4C570012;
    private static final int TAB_ALL_LINE = 0x4C570020;
    private static final int TAB_FACE_LINE = 0x4C570021;
    private static final int TAB_APP_LINE = 0x4C570022;
    private static final int MENU_IMPORT = 0x4C570030;

    private static final String ACTION_WATCH_INSTALLED =
            "com.legacywearable.gearoplugin.ACTION_WATCH_INSTALLED";
    private static final String ACTION_WAPP_INSTALLED =
            "com.legacywearable.gearoplugin.ACTION_WAPP_IS_INSTALLED";
    private static final String ACTION_MASTER_UNINSTALLED =
            "com.legacywearable.gearoplugin.ACTION_MASTER_APP_UNINSTALLED_NOTI";

    // Stock dark palette (daynight_dark_theme_* / gm_color_primary).
    private static final int C_BG = 0xFF000000;
    private static final int C_CARD = 0xFF171717;
    private static final int C_TEXT = 0xFFFAFAFA;
    private static final int C_SUB = 0xFF909090;
    private static final int C_DIM = 0xFF8A8A8A;
    private static final int C_DIVIDER = 0x26D4D4D4;
    private static final int C_ACCENT = 0xFFF2951D;
    private static final int C_PRESSED = 0xFF2A2A2D;
    private static final int C_POPUP = 0xFF2B2B2F;
    private static final int C_DANGER = 0xFFFF6B5E;
    private static final int C_WARN = 0xFFFFB74D;
    private static final int C_BANNER_BG = 0xFF4A3A10;
    private static final int C_BANNER_FG = 0xFFFFD27A;
    private static final int C_PILL_PHONE_BG = 0xFF3A3A3E;
    private static final int C_PILL_PHONE_FG = 0xFFD6D6DA;
    private static final int C_PILL_WATCH_BG = 0xFF1F4FB6;
    private static final int C_PILL_BOTH_BG = 0xFF217A43;

    private static String sFilter = LwLibraryRow.FILTER_ALL;
    private static BroadcastReceiver sInstallReceiver;
    private static View sBoundRoot;
    private static final Handler sHandler = new Handler(Looper.getMainLooper());
    private static PopupWindow sPopup;
    /** Ops in flight (row shows a spinner until inventory settles). */
    private static String sPendingUninstallId;
    private static String sPendingUninstallName;
    private static String sPendingInstallId;

    private LwLibraryUi() {}

    // ------------------------------------------------------------------ lifecycle

    public static View onCreateView(Object fragment, Context context, ViewGroup container, String typeExtra) {
        if (context == null) {
            return null;
        }
        if (typeExtra != null && typeExtra.length() > 0) {
            sFilter = normalizeFilter(typeExtra);
        }
        try {
            Activity act = resolveActivity(fragment, context);
            if (act != null && act.getIntent() != null) {
                String fromIntent = act.getIntent().getStringExtra("lw_library_type");
                if (fromIntent != null && fromIntent.length() > 0) {
                    sFilter = normalizeFilter(fromIntent);
                }
            }
        } catch (Exception ignored) {
        }

        LinearLayout root = new LinearLayout(context);
        root.setId(ID_ROOT);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root.setBackgroundColor(C_BG);
        root.setPadding(dp(context, 12), 0, dp(context, 12), 0);

        root.addView(buildTabs(context, root));

        TextView banner = new TextView(context);
        banner.setId(ID_BANNER);
        banner.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        banner.setTextColor(C_BANNER_FG);
        banner.setBackground(round(C_BANNER_BG, dp(context, 12)));
        banner.setPadding(dp(context, 14), dp(context, 10), dp(context, 14), dp(context, 10));
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.setMargins(0, dp(context, 8), 0, dp(context, 4));
        banner.setLayoutParams(blp);
        banner.setVisibility(View.GONE);
        root.addView(banner);

        ScrollView scroll = new ScrollView(context);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        LinearLayout holder = new LinearLayout(context);
        holder.setOrientation(LinearLayout.VERTICAL);
        holder.setPadding(0, dp(context, 8), 0, dp(context, 24));

        LinearLayout list = new LinearLayout(context);
        list.setId(ID_LIST);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setBackground(round(C_CARD, dp(context, 26)));
        holder.addView(list, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout empty = new LinearLayout(context);
        empty.setId(ID_EMPTY);
        empty.setOrientation(LinearLayout.VERTICAL);
        empty.setGravity(Gravity.CENTER_HORIZONTAL);
        empty.setPadding(0, dp(context, 56), 0, 0);
        empty.setVisibility(View.GONE);
        holder.addView(empty, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        scroll.addView(holder);
        root.addView(scroll);

        refresh(root, context);
        bindInstallReceiver(context, root);
        return root;
    }

    public static void onResume(Object fragment, View root) {
        if (root == null) {
            return;
        }
        Context context = root.getContext();
        bindInstallReceiver(context, root);
        refresh(root, context);
    }

    public static void onDestroyView(Object fragment, View root) {
        dismissPopup();
        unbindInstallReceiver(root != null ? root.getContext() : null);
        sBoundRoot = null;
    }

    /** Toolbar menu: Import (the title + back arrow come from initActionBar). */
    public static void onCreateOptionsMenu(Menu menu) {
        if (menu == null) {
            return;
        }
        MenuItem item = menu.add(0, MENU_IMPORT, 0, "Import");
        item.setShowAsAction(MenuItem.SHOW_AS_ACTION_ALWAYS);
    }

    /** @return true if consumed */
    public static boolean onOptionsItemSelected(Object fragment, View root, MenuItem item) {
        if (item == null || item.getItemId() != MENU_IMPORT) {
            return false;
        }
        Context ctx = root != null ? root.getContext() : null;
        Activity act = resolveActivity(fragment, ctx);
        Log.i(TAG, "Import tapped fragment=" + (fragment != null) + " activity=" + (act != null));
        LwLibraryActions.startImport(fragment, act);
        return true;
    }

    public static void onActivityResult(Object fragment, View root, int requestCode, int resultCode, Intent data) {
        Log.i(TAG, "onActivityResult req=" + requestCode + " result=" + resultCode
                + " data=" + (data != null) + " root=" + (root != null));
        if (requestCode != LwLibraryActions.REQ_IMPORT) {
            return;
        }
        if (root == null) {
            Log.w(TAG, "onActivityResult: rootView null");
            return;
        }
        Context context = root.getContext();
        if (resultCode != Activity.RESULT_OK) {
            LwLibraryActions.toast(context, "Import cancelled");
            return;
        }
        if (data == null) {
            LwLibraryActions.toast(context, "Import failed: no file");
            return;
        }
        sFilter = LwLibraryRow.FILTER_ALL;
        LwLibraryActions.ImportSummary sum = LwLibraryActions.handleImportResult(context, data);
        String msg;
        if (sum.ok > 0 && sum.fail == 0) {
            msg = "Imported " + sum.ok;
        } else if (sum.ok > 0) {
            msg = "Imported " + sum.ok + ", failed " + sum.fail
                    + (sum.lastError.length() > 0 ? (": " + sum.lastError) : "");
        } else {
            msg = "Import failed"
                    + (sum.lastError.length() > 0 ? (": " + sum.lastError) : "");
        }
        Log.i(TAG, msg);
        LwLibraryActions.toast(context, msg);
        refresh(root, context);
    }

    // ------------------------------------------------------------------ rendering

    public static void refresh(View root, Context context) {
        if (root == null || context == null) {
            return;
        }
        dismissPopup();
        TextView banner = (TextView) root.findViewById(ID_BANNER);
        if (banner != null) {
            if (!LwWatchInventory.isConnected(context)) {
                banner.setText("Watch not connected \u2014 Install and Uninstall need a connection.");
                banner.setVisibility(View.VISIBLE);
            } else {
                banner.setVisibility(View.GONE);
            }
        }
        LinearLayout list = (LinearLayout) root.findViewById(ID_LIST);
        LinearLayout empty = (LinearLayout) root.findViewById(ID_EMPTY);
        if (list == null) {
            return;
        }
        list.removeAllViews();
        List<LwLibraryRow> all;
        try {
            all = LwLibraryCatalog.load(context);
        } catch (Exception e) {
            Log.e(TAG, "catalog load failed", e);
            all = java.util.Collections.emptyList();
        }
        updateTabs(root, all);
        List<LwLibraryRow> shown = LwLibraryCatalog.filter(all, sFilter);
        boolean none = shown.isEmpty();
        list.setVisibility(none ? View.GONE : View.VISIBLE);
        if (empty != null) {
            empty.removeAllViews();
            if (none) {
                buildEmpty(context, root, empty, all.isEmpty());
            }
            empty.setVisibility(none ? View.VISIBLE : View.GONE);
        }
        for (int i = 0; i < shown.size(); i++) {
            if (i > 0) {
                list.addView(divider(context));
            }
            list.addView(buildRow(context, root, shown.get(i)));
        }
    }

    private static void buildEmpty(final Context context, final View root, LinearLayout empty, boolean library) {
        TextView t = new TextView(context);
        t.setText(library ? "Nothing in your Library yet" : "Nothing here");
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        t.setTextColor(C_TEXT);
        t.setGravity(Gravity.CENTER);
        empty.addView(t);
        TextView s = new TextView(context);
        s.setText("Import a .wgt or .tpk to get started");
        s.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        s.setTextColor(C_SUB);
        s.setGravity(Gravity.CENTER);
        s.setPadding(0, dp(context, 6), 0, dp(context, 18));
        empty.addView(s);
        TextView b = new TextView(context);
        b.setText("Import");
        b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setTextColor(Color.WHITE);
        b.setGravity(Gravity.CENTER);
        b.setBackground(round(C_ACCENT, dp(context, 24)));
        b.setPadding(dp(context, 40), dp(context, 12), dp(context, 40), dp(context, 12));
        b.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                Activity act = resolveActivity(null, context);
                LwLibraryActions.startImport(null, act);
            }
        });
        empty.addView(b);
    }

    private static View buildTabs(Context context, final LinearLayout root) {
        LinearLayout tabs = new LinearLayout(context);
        tabs.setOrientation(LinearLayout.HORIZONTAL);
        tabs.addView(tab(context, TAB_ALL, TAB_ALL_LINE, "All", LwLibraryRow.FILTER_ALL));
        tabs.addView(tab(context, TAB_FACE, TAB_FACE_LINE, "Faces", LwLibraryRow.FILTER_FACE));
        tabs.addView(tab(context, TAB_APP, TAB_APP_LINE, "Apps", LwLibraryRow.FILTER_APP));
        return tabs;
    }

    private static View tab(final Context context, int id, int lineId, String label, final String filter) {
        LinearLayout col = new LinearLayout(context);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView t = new TextView(context);
        t.setId(id);
        t.setText(label);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        t.setGravity(Gravity.CENTER);
        t.setPadding(0, dp(context, 14), 0, dp(context, 10));
        col.addView(t, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        View line = new View(context);
        line.setId(lineId);
        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(context, 3));
        llp.setMargins(dp(context, 18), 0, dp(context, 18), 0);
        col.addView(line, llp);
        col.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                sFilter = filter;
                View r = findRoot(v);
                refresh(r, context);
            }
        });
        return col;
    }

    private static void updateTabs(View root, List<LwLibraryRow> all) {
        int faces = 0;
        int apps = 0;
        for (int i = 0; i < all.size(); i++) {
            LwLibraryRow r = all.get(i);
            if (r == null || r.name == null || r.name.length() == 0) {
                continue;
            }
            if (r.matchesFilter(LwLibraryRow.FILTER_FACE)) {
                faces++;
            } else if (r.matchesFilter(LwLibraryRow.FILTER_APP)) {
                apps++;
            }
        }
        styleTab(root, TAB_ALL, TAB_ALL_LINE, "All", faces + apps, LwLibraryRow.FILTER_ALL.equals(sFilter));
        styleTab(root, TAB_FACE, TAB_FACE_LINE, "Faces", faces, LwLibraryRow.FILTER_FACE.equals(sFilter));
        styleTab(root, TAB_APP, TAB_APP_LINE, "Apps", apps, LwLibraryRow.FILTER_APP.equals(sFilter));
    }

    private static void styleTab(View root, int id, int lineId, String label, int count, boolean on) {
        TextView t = (TextView) root.findViewById(id);
        View line = root.findViewById(lineId);
        if (t != null) {
            t.setText(label + "  " + count);
            t.setTextColor(on ? C_TEXT : C_DIM);
            t.setTypeface(null, on ? Typeface.BOLD : Typeface.NORMAL);
        }
        if (line != null) {
            line.setBackgroundColor(on ? C_ACCENT : Color.TRANSPARENT);
        }
    }

    private static View divider(Context context) {
        View d = new View(context);
        d.setBackgroundColor(C_DIVIDER);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 1);
        lp.setMargins(dp(context, 70), 0, dp(context, 16), 0);
        d.setLayoutParams(lp);
        return d;
    }

    private static View buildRow(final Context context, final View root, final LwLibraryRow row) {
        final LinearLayout line = new LinearLayout(context);
        line.setOrientation(LinearLayout.HORIZONTAL);
        line.setGravity(Gravity.CENTER_VERTICAL);
        line.setMinimumHeight(dp(context, 58));
        line.setPadding(dp(context, 14), dp(context, 6), dp(context, 16), dp(context, 6));
        line.setBackground(new ColorDrawable(Color.TRANSPARENT));

        line.addView(buildIcon(context, row));

        LinearLayout texts = new LinearLayout(context);
        texts.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tlp.setMargins(dp(context, 14), 0, dp(context, 8), 0);
        line.addView(texts, tlp);

        TextView name = new TextView(context);
        name.setText(row.name);
        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17);
        name.setTextColor(C_TEXT);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        texts.addView(name);

        TextView sub = new TextView(context);
        sub.setText(subtitle(row));
        sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        sub.setTextColor(C_SUB);
        sub.setSingleLine(true);
        sub.setEllipsize(android.text.TextUtils.TruncateAt.END);
        texts.addView(sub);

        line.addView(buildStatus(context, row));

        line.setClickable(true);
        line.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                showPopup(context, root, line, row);
            }
        });
        return line;
    }

    private static CharSequence subtitle(LwLibraryRow row) {
        StringBuilder sb = new StringBuilder();
        if (row.isFace()) {
            sb.append("Face");
        } else if (LwWatchInventory.KIND_IME.equals(row.watchKind)) {
            sb.append("Keyboard");
        } else {
            sb.append("App");
        }
        if (row.version != null && row.version.length() > 0) {
            sb.append(" \u00B7 v").append(row.version);
        }
        if (row.preload) {
            sb.append(" \u00B7 built-in");
        }
        String extra = "";
        boolean failed = row.record != null
                && LocalPackageRecord.STATUS_FAILED.equals(row.record.lastInstallStatus);
        if (failed) {
            extra = " \u00B7 Install failed";
        } else if (row.compatWarning != null && row.compatWarning.length() > 0) {
            extra = " \u00B7 " + row.compatWarning;
        }
        if (extra.length() == 0) {
            return sb.toString();
        }
        SpannableString ss = new SpannableString(sb.toString() + extra);
        ss.setSpan(new ForegroundColorSpan(failed ? C_DANGER : C_WARN),
                sb.length(), ss.length(), Spannable.SPAN_EXCLUSIVE_EXCLUSIVE);
        return ss;
    }

    private static View buildStatus(Context context, LwLibraryRow row) {
        boolean installing = row.id != null && row.id.equals(sPendingInstallId);
        boolean uninstalling = row.id != null && row.id.equals(sPendingUninstallId);
        if (installing || uninstalling) {
            LinearLayout box = new LinearLayout(context);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER_VERTICAL);
            ProgressBar pb = new ProgressBar(context);
            pb.setIndeterminate(true);
            try {
                pb.getIndeterminateDrawable().setColorFilter(C_ACCENT,
                        android.graphics.PorterDuff.Mode.SRC_IN);
            } catch (Exception ignored) {
            }
            box.addView(pb, new LinearLayout.LayoutParams(dp(context, 18), dp(context, 18)));
            TextView t = new TextView(context);
            t.setText(installing ? "Installing\u2026" : "Uninstalling\u2026");
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            t.setTextColor(C_ACCENT);
            t.setPadding(dp(context, 8), 0, 0, 0);
            box.addView(t);
            return box;
        }
        TextView pill = new TextView(context);
        int bg;
        int fg = Color.WHITE;
        String label;
        if (LwLibraryRow.STATE_PHONE.equals(row.state)) {
            bg = C_PILL_PHONE_BG;
            fg = C_PILL_PHONE_FG;
            label = "Phone only";
        } else if (LwLibraryRow.STATE_BOTH.equals(row.state)) {
            bg = C_PILL_BOTH_BG;
            label = "Both";
        } else {
            bg = C_PILL_WATCH_BG;
            label = "On watch";
        }
        pill.setText(label);
        pill.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        pill.setTextColor(fg);
        pill.setTypeface(Typeface.DEFAULT_BOLD);
        pill.setGravity(Gravity.CENTER);
        pill.setBackground(round(bg, dp(context, 12)));
        pill.setPadding(dp(context, 12), dp(context, 3), dp(context, 12), dp(context, 3));
        return pill;
    }

    private static View buildIcon(Context context, LwLibraryRow row) {
        int size = dp(context, 40);
        Bitmap bmp = loadPreview(context, row);
        if (bmp != null) {
            android.widget.ImageView iv = new android.widget.ImageView(context);
            iv.setImageBitmap(bmp);
            iv.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
            iv.setClipToOutline(true);
            iv.setOutlineProvider(new ViewOutlineProvider() {
                public void getOutline(View view, Outline outline) {
                    outline.setOval(0, 0, view.getWidth(), view.getHeight());
                }
            });
            iv.setLayoutParams(new LinearLayout.LayoutParams(size, size));
            return iv;
        }
        int hue = Math.abs((row.id == null ? row.name : row.id).hashCode()) % 360;
        int color = Color.HSVToColor(new float[]{hue, 0.55f, 0.75f});
        TextView t = new TextView(context);
        String n = row.name == null ? "?" : row.name.trim();
        t.setText(n.length() == 0 ? "?" : n.substring(0, 1).toUpperCase(Locale.US));
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setTextColor(Color.WHITE);
        t.setGravity(Gravity.CENTER);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        if (row.isFace()) {
            // watch-face look: dark dial with a colored bezel ring
            g.setColor(0xFF101010);
            g.setStroke(dp(context, 3), color);
        } else {
            g.setColor(color);
        }
        t.setBackground(g);
        t.setLayoutParams(new LinearLayout.LayoutParams(size, size));
        return t;
    }

    private static Bitmap loadPreview(Context context, LwLibraryRow row) {
        try {
            if (row.record == null || row.previewFile == null || row.previewFile.length() == 0) {
                return null;
            }
            File f = LocalStore.previewFile(context, row.id);
            if (f == null || !f.isFile() || f.length() > 2L * 1024L * 1024L) {
                return null;
            }
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inSampleSize = 2;
            return BitmapFactory.decodeFile(f.getAbsolutePath(), o);
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------------ pop-out

    private static void dismissPopup() {
        PopupWindow p = sPopup;
        sPopup = null;
        if (p != null) {
            try {
                p.dismiss();
            } catch (Exception ignored) {
            }
        }
    }

    private static void showPopup(final Context context, final View root, final View anchor, final LwLibraryRow row) {
        dismissPopup();
        if (row.id != null && (row.id.equals(sPendingInstallId) || row.id.equals(sPendingUninstallId))) {
            LwLibraryActions.toast(context, "Working on " + row.name + "\u2026");
            return;
        }
        boolean connected = LwWatchInventory.isConnected(context);
        LinearLayout menu = new LinearLayout(context);
        menu.setOrientation(LinearLayout.VERTICAL);
        menu.setBackground(round(C_POPUP, dp(context, 16)));
        menu.setPadding(0, dp(context, 6), 0, dp(context, 6));

        final boolean phoneOnly = LwLibraryRow.STATE_PHONE.equals(row.state);
        final boolean onWatch = LwLibraryRow.STATE_WATCH.equals(row.state)
                || LwLibraryRow.STATE_BOTH.equals(row.state);
        final boolean hasFile = row.hasLocalFile();

        if (phoneOnly) {
            addMenuItem(context, menu, "Install", C_TEXT, !connected, new Runnable() {
                public void run() {
                    doInstall(context, root, row);
                }
            });
        }
        if (onWatch) {
            addMenuItem(context, menu, "Uninstall from watch", C_TEXT, !connected, new Runnable() {
                public void run() {
                    beginUninstall(context, root, row);
                }
            });
        }
        if (hasFile) {
            addMenuItem(context, menu, "Export file", C_TEXT, false, new Runnable() {
                public void run() {
                    String err = LwLibraryActions.export(context, row);
                    if (err != null) {
                        LwLibraryActions.toast(context, err);
                    }
                }
            });
            addMenuItem(context, menu, "Remove from Library", C_DANGER, false, new Runnable() {
                public void run() {
                    confirmRemove(context, root, row);
                }
            });
        }
        View sep = new View(context);
        sep.setBackgroundColor(C_DIVIDER);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 1);
        slp.setMargins(dp(context, 12), dp(context, 4), dp(context, 12), dp(context, 4));
        menu.addView(sep, slp);
        addMenuItem(context, menu, "Details", C_DIM, false, new Runnable() {
            public void run() {
                showDetails(context, row);
            }
        });

        final int width = dp(context, 260);
        final PopupWindow pw = new PopupWindow(menu, width, ViewGroup.LayoutParams.WRAP_CONTENT, true);
        pw.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        pw.setOutsideTouchable(true);
        pw.setElevation(dp(context, 12));
        anchor.setBackgroundColor(C_PRESSED);
        pw.setOnDismissListener(new PopupWindow.OnDismissListener() {
            public void onDismiss() {
                anchor.setBackground(new ColorDrawable(Color.TRANSPARENT));
                if (sPopup == pw) {
                    sPopup = null;
                }
            }
        });
        sPopup = pw;
        try {
            int xoff = Math.max(0, anchor.getWidth() - width - dp(context, 16));
            // show just under the row, right-aligned (flips above automatically if no room)
            pw.showAsDropDown(anchor, xoff, -dp(context, 6));
        } catch (Exception e) {
            Log.w(TAG, "popup failed", e);
            sPopup = null;
        }
    }

    private static void addMenuItem(Context context, LinearLayout menu, String label, int color,
                                    boolean dimmed, final Runnable action) {
        TextView t = new TextView(context);
        t.setText(label);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        t.setTextColor(color);
        t.setAlpha(dimmed ? 0.45f : 1f);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding(dp(context, 20), 0, dp(context, 20), 0);
        t.setMinHeight(dp(context, 48));
        t.setClickable(true);
        t.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                dismissPopup();
                action.run();
            }
        });
        menu.addView(t, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    // ------------------------------------------------------------------ actions

    private static void doInstall(Context context, View root, LwLibraryRow row) {
        String err = LwLibraryActions.install(context, row);
        if (err != null) {
            LwLibraryActions.toast(context, err);
            refresh(root, context);
            return;
        }
        LwLibraryActions.toast(context, "Install started");
        sPendingInstallId = row.id;
        sPendingUninstallId = null;
        refresh(root, context);
        scheduleRefreshPasses(root, context);
    }

    private static void beginUninstall(final Context context, final View root, final LwLibraryRow row) {
        // Watch-only (no Library file): same warning for faces and apps, PreLoad included.
        if (row.uninstallNeedsFileWarning()) {
            String detail = row.name + " is only on the watch (no Library file). "
                    + "After uninstall, Galaxy Store cannot restock it.";
            if (row.preload) {
                detail = detail + " This looks like a built-in / pre-installed package.";
            }
            detail = detail + " Import a .wgt/.tpk first if you may want it again.";
            confirm(context, "Uninstall without a Library file?", detail, "Uninstall anyway",
                    new Runnable() {
                        public void run() {
                            runUninstall(context, root, row);
                        }
                    });
            return;
        }
        confirm(context, "Uninstall from watch?", row.name, "Uninstall", new Runnable() {
            public void run() {
                runUninstall(context, root, row);
            }
        });
    }

    private static void runUninstall(Context context, View root, LwLibraryRow row) {
        String err = LwLibraryActions.uninstall(context, row);
        if (err != null) {
            LwLibraryActions.toast(context, err);
            refresh(root, context);
            return;
        }
        LwLibraryActions.toast(context, "Uninstall started");
        sPendingUninstallId = row.id;
        sPendingUninstallName = row.name;
        sPendingInstallId = null;
        refresh(root, context);
        scheduleRefreshPasses(root, context);
    }

    private static void confirmRemove(final Context context, final View root, final LwLibraryRow row) {
        String msg = LwLibraryRow.STATE_BOTH.equals(row.state)
                ? row.name + " stays installed on the watch; only the Library copy is deleted."
                : row.name + " will be deleted from your Library.";
        confirm(context, "Remove from Library?", msg, "Remove", new Runnable() {
            public void run() {
                boolean ok = LwLibraryActions.removeFromLibrary(context, row);
                LwLibraryActions.toast(context, ok ? "Removed" : "Remove failed");
                refresh(root, context);
            }
        });
    }

    private static void showDetails(Context context, LwLibraryRow row) {
        StringBuilder sb = new StringBuilder();
        sb.append("Package: ").append(row.id).append('\n');
        sb.append("Status: ").append(row.stateLabel()).append('\n');
        if (row.version != null && row.version.length() > 0) {
            sb.append("Version: ").append(row.version).append('\n');
        }
        if (row.record != null) {
            if (row.record.sizeBytes > 0) {
                sb.append("Size: ").append(formatSize(row.record.sizeBytes)).append('\n');
            }
            if (row.record.fileName != null && row.record.fileName.length() > 0) {
                sb.append("File: ").append(row.record.fileName).append('\n');
            }
            String st = row.record.lastInstallStatus;
            if (st != null && !LocalPackageRecord.STATUS_NONE.equals(st)) {
                sb.append("Last install: ").append(st);
                if (row.record.lastInstallError != null && row.record.lastInstallError.length() > 0) {
                    sb.append(" (").append(row.record.lastInstallError).append(')');
                }
                sb.append('\n');
            }
        } else {
            sb.append("No Library file (installed on the watch only)\n");
        }
        if (row.compatWarning != null && row.compatWarning.length() > 0) {
            sb.append("Note: ").append(row.compatWarning).append('\n');
        }
        confirm(context, row.name, sb.toString().trim(), null, null);
    }

    private static String formatSize(long bytes) {
        if (bytes >= 1024L * 1024L) {
            return String.format(Locale.US, "%.1f MB", bytes / (1024.0 * 1024.0));
        }
        return Math.max(1, bytes / 1024L) + " KB";
    }

    // ------------------------------------------------------------------ async refresh

    private static void scheduleRefreshPasses(final View root, final Context context) {
        final int[] delays = new int[]{2000, 5000, 10000, 18000, 30000};
        for (int i = 0; i < delays.length; i++) {
            final int pass = i + 1;
            final boolean last = i == delays.length - 1;
            sHandler.postDelayed(new Runnable() {
                public void run() {
                    Log.i(TAG, "post-op refresh pass " + pass);
                    checkPendingOps(context);
                    if (last && (sPendingInstallId != null || sPendingUninstallId != null)) {
                        // Stop spinning; inventory never caught up.
                        LwLibraryActions.toast(context, "Still working \u2014 check the watch");
                        sPendingInstallId = null;
                        sPendingUninstallId = null;
                        sPendingUninstallName = null;
                    }
                    View r = sBoundRoot != null ? sBoundRoot : root;
                    refresh(r, context);
                }
            }, delays[i]);
        }
    }

    /** Toast success once inventory catches up after install/uninstall. */
    private static void checkPendingOps(Context context) {
        if (context == null) {
            return;
        }
        if (sPendingUninstallId != null) {
            Map<String, LwWatchInventory.Entry> watch = LwWatchInventory.load(context);
            if (!watch.containsKey(sPendingUninstallId)) {
                String label = sPendingUninstallName != null && sPendingUninstallName.length() > 0
                        ? sPendingUninstallName : sPendingUninstallId;
                LwLibraryActions.toast(context, "Uninstalled " + label);
                Log.i(TAG, "uninstall confirmed gone: " + sPendingUninstallId);
                sPendingUninstallId = null;
                sPendingUninstallName = null;
            }
        }
        if (sPendingInstallId != null) {
            Map<String, LwWatchInventory.Entry> watch = LwWatchInventory.load(context);
            if (watch.containsKey(sPendingInstallId)) {
                LwLibraryActions.toast(context, "Install complete");
                Log.i(TAG, "install confirmed present: " + sPendingInstallId);
                sPendingInstallId = null;
            }
        }
    }

    private static void bindInstallReceiver(Context context, final View root) {
        if (context == null || root == null) {
            return;
        }
        sBoundRoot = root;
        if (sInstallReceiver != null) {
            return;
        }
        sInstallReceiver = new BroadcastReceiver() {
            public void onReceive(Context ctx, Intent intent) {
                Log.i(TAG, "install/uninstall broadcast: "
                        + (intent != null ? intent.getAction() : "null"));
                View r = sBoundRoot;
                if (r != null) {
                    checkPendingOps(r.getContext());
                    refresh(r, r.getContext());
                }
            }
        };
        IntentFilter filter = new IntentFilter();
        filter.addAction(ACTION_WATCH_INSTALLED);
        filter.addAction(ACTION_WAPP_INSTALLED);
        filter.addAction(ACTION_MASTER_UNINSTALLED);
        try {
            context.getApplicationContext().registerReceiver(sInstallReceiver, filter);
            Log.i(TAG, "registered install/uninstall broadcast receiver");
        } catch (Exception e) {
            Log.w(TAG, "registerReceiver failed", e);
            sInstallReceiver = null;
        }
    }

    private static void unbindInstallReceiver(Context context) {
        if (sInstallReceiver == null) {
            return;
        }
        try {
            Context app = context != null ? context.getApplicationContext() : null;
            if (app != null) {
                app.unregisterReceiver(sInstallReceiver);
            }
        } catch (Exception ignored) {
        }
        sInstallReceiver = null;
    }

    // ------------------------------------------------------------------ helpers

    private static void confirm(Context context, String title, String message, String okLabel,
                                final Runnable ok) {
        try {
            AlertDialog.Builder b = new AlertDialog.Builder(context)
                    .setTitle(title)
                    .setMessage(message);
            if (ok != null) {
                b.setPositiveButton(okLabel != null ? okLabel : context.getString(android.R.string.ok),
                        new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface d, int w) {
                                ok.run();
                            }
                        });
                b.setNegativeButton(android.R.string.cancel, null);
            } else {
                b.setPositiveButton(android.R.string.ok, null);
            }
            b.show();
        } catch (Exception e) {
            if (ok != null) {
                ok.run();
            } else {
                LwLibraryActions.toast(context, title + ": " + message);
            }
        }
    }

    private static GradientDrawable round(int color, int radiusPx) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(radiusPx);
        return g;
    }

    private static View findRoot(View v) {
        View cur = v;
        while (cur.getParent() instanceof View) {
            View p = (View) cur.getParent();
            if (p.getId() == ID_ROOT) {
                return p;
            }
            cur = p;
        }
        return cur;
    }

    private static String normalizeFilter(String raw) {
        String t = raw.toLowerCase(Locale.US);
        if (t.indexOf("face") >= 0) {
            return LwLibraryRow.FILTER_FACE;
        }
        if (t.indexOf("app") >= 0) {
            return LwLibraryRow.FILTER_APP;
        }
        return LwLibraryRow.FILTER_ALL;
    }

    private static Activity resolveActivity(Object fragment, Context context) {
        if (fragment != null) {
            try {
                Object act = fragment.getClass().getMethod("getActivity").invoke(fragment);
                if (act instanceof Activity) {
                    return (Activity) act;
                }
            } catch (Exception ignored) {
            }
        }
        return tryActivity(context);
    }

    private static Activity tryActivity(Context context) {
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context != null && context.getApplicationContext() != context) {
            try {
                Method getBase = context.getClass().getMethod("getBaseContext");
                Object base = getBase.invoke(context);
                if (base instanceof Activity) {
                    return (Activity) base;
                }
            } catch (Exception ignored) {
            }
        }
        return null;
    }

    private static int dp(Context context, int value) {
        return Math.round(TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, value, context.getResources().getDisplayMetrics()));
    }
}
