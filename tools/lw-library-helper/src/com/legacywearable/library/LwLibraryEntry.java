package com.legacywearable.library;

import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Entry point: a stock-styled Library row on the Apps page (HMWatchAppsFragment).
 */
public final class LwLibraryEntry {
    private static final String TAG = "LwLibraryEntry";
    private static final String FRAGMENT = "com.legacywearable.library.LwLibraryFragment";
    private static final int TAG_APPS = 0x4C574150; // LWAP

    // Stock dark palette (daynight_dark_theme_* / settings_card_subtext_color)
    private static final int C_CARD = 0xFF171717;
    private static final int C_TEXT = 0xFFFAFAFA;
    private static final int C_SUB = 0xFF909090;

    private LwLibraryEntry() {}

    public static void open(Context context, String type) {
        if (context == null) {
            return;
        }
        final String filter = type == null ? LwLibraryRow.FILTER_ALL : type;
        try {
            Class<?> navigator = Class.forName("com.samsung.android.gearoplugin.activity.Navigator");
            Class<?> fragmentClass = Class.forName(FRAGMENT);
            Class<?> handlerClz = Class.forName(
                    "com.samsung.android.gearoplugin.activity.Navigator$IntentHandler");
            Object handler = java.lang.reflect.Proxy.newProxyInstance(
                    handlerClz.getClassLoader(),
                    new Class[]{handlerClz},
                    new java.lang.reflect.InvocationHandler() {
                        public Object invoke(Object proxy, java.lang.reflect.Method method, Object[] args) {
                            if ("addDataToIntent".equals(method.getName()) && args != null && args.length > 0
                                    && args[0] instanceof Intent) {
                                ((Intent) args[0]).putExtra("lw_library_type", filter);
                                ((Intent) args[0]).putExtra("fagmentExtra", filter);
                            }
                            return null;
                        }
                    });
            java.lang.reflect.Method m = navigator.getMethod(
                    "startSecondLvlFragment",
                    Context.class, Class.class, handlerClz);
            m.invoke(null, context, fragmentClass, handler);
            Log.i(TAG, "open Library type=" + filter);
        } catch (Exception e) {
            Log.e(TAG, "open Library failed", e);
            try {
                Class<?> navigator = Class.forName("com.samsung.android.gearoplugin.activity.Navigator");
                Class<?> fragmentClass = Class.forName(FRAGMENT);
                java.lang.reflect.Method m = navigator.getMethod(
                        "startSecondLvlFragment", Context.class, Class.class);
                m.invoke(null, context, fragmentClass);
            } catch (Exception e2) {
                Log.e(TAG, "open Library fallback failed", e2);
            }
        }
    }

    /**
     * Apps home: a separate stock-style card (same color, 26dp radius, 12dp side inset as
     * the settings cards) directly under the App order / Reorder card.
     */
    public static void attachAppsRow(Context context, View root) {
        if (context == null || root == null) {
            return;
        }
        if (root.findViewWithTag(Integer.valueOf(TAG_APPS)) != null) {
            return;
        }
        View anchor = findByName(context, root, "view_container");
        if (anchor == null) {
            anchor = findByName(context, root, "reorder_layout");
        }
        ViewGroup parent = null;
        int index = -1;
        if (anchor != null && anchor.getParent() instanceof ViewGroup) {
            parent = (ViewGroup) anchor.getParent();
            index = parent.indexOfChild(anchor) + 1;
        }
        if (parent == null) {
            Log.w(TAG, "Apps Library row: no anchor");
            return;
        }
        View row = makeEntryRow(context);
        parent.addView(row, index);
        Log.i(TAG, "Apps Library row attached");
    }

    private static View makeEntryRow(final Context context) {
        LinearLayout row = new LinearLayout(context);
        row.setTag(Integer.valueOf(TAG_APPS));
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(dp(context, 64));
        row.setPadding(dp(context, 20), dp(context, 10), dp(context, 16), dp(context, 10));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(C_CARD);
        bg.setCornerRadius(dp(context, 26));
        row.setBackground(bg);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.setMargins(dp(context, 12), dp(context, 12), dp(context, 12), 0);
        row.setLayoutParams(lp);

        LinearLayout texts = new LinearLayout(context);
        texts.setOrientation(LinearLayout.VERTICAL);
        row.addView(texts, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView t = new TextView(context);
        t.setText("Library");
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 17);
        t.setTextColor(C_TEXT);
        texts.addView(t);

        TextView s = new TextView(context);
        s.setText("Import, install and manage watch faces & apps");
        s.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        s.setTextColor(C_SUB);
        texts.addView(s);

        TextView chevron = new TextView(context);
        chevron.setText("\u203A");
        chevron.setTextSize(TypedValue.COMPLEX_UNIT_SP, 26);
        chevron.setTextColor(C_SUB);
        chevron.setTypeface(Typeface.DEFAULT);
        row.addView(chevron);

        row.setClickable(true);
        row.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                open(context, LwLibraryRow.FILTER_ALL);
            }
        });
        return row;
    }

    private static View findByName(Context context, View root, String name) {
        try {
            int id = context.getResources().getIdentifier(name, "id", context.getPackageName());
            if (id != 0) {
                View v = root.findViewById(id);
                if (v != null) {
                    return v;
                }
            }
        } catch (Exception ignored) {
        }
        return null;
    }

    private static int dp(Context context, int value) {
        return Math.round(TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, value, context.getResources().getDisplayMetrics()));
    }
}
