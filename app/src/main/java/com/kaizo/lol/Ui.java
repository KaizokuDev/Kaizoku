package com.kaizo.lol;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.View;
import android.view.Window;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

final class Ui {

    static final int BG = Color.parseColor("#0b0b0c");
    static final int APP = Color.parseColor("#0b0b0c");
    static final int SIDE = Color.parseColor("#ee1a1a1e");
    static final int SURFACE = Color.parseColor("#161617");
    static final int LINE = Color.parseColor("#14ffffff");
    static final int LINE2 = Color.parseColor("#22ffffff");
    static final int TEXT = Color.parseColor("#f2f2f3");
    static final int MUTED = Color.parseColor("#8c8c93");
    static final int FAINT = Color.parseColor("#55555c");
    static final int LEAF = Color.parseColor("#ae4bfa");
    static final int LEAF_DARK = Color.parseColor("#8f3dcd");
    static final int LEAF_SOFT = Color.parseColor("#2a2440");
    static final int INK = Color.parseColor("#130a1c");
    static final int LOGO_BG = Color.parseColor("#ded4f0");
    static final int CODE_BG = Color.parseColor("#161617");
    static final int CODE_TEXT = Color.parseColor("#a0a0a8");
    static final int PRESS = Color.parseColor("#232325");
    private static final int TRACK_OFF = Color.parseColor("#303033");
    private static final int KNOB = Color.parseColor("#e6e6e8");
    static final int C_BLUE = Color.parseColor("#4a9cf6");
    static final int C_ORANGE = Color.parseColor("#f0a63a");
    static final int C_TEAL = Color.parseColor("#2bb7a6");
    static final int C_RED = Color.parseColor("#ef4a56");
    static final int C_GREEN = Color.parseColor("#38c172");
    static final int C_STEEL = Color.parseColor("#7b8794");
    static final int CLEAR = 0;

    private Ui() {}

    static int dp(Context ctx, float v) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, ctx.getResources().getDisplayMetrics()));
    }

    static LinearLayout column(Context ctx) {
        LinearLayout ll = new LinearLayout(ctx);
        ll.setOrientation(LinearLayout.VERTICAL);
        return ll;
    }

    static LinearLayout rowBox(Context ctx) {
        LinearLayout ll = new LinearLayout(ctx);
        ll.setOrientation(LinearLayout.HORIZONTAL);
        ll.setGravity(0x10);
        return ll;
    }

    static TextView text(Context ctx, CharSequence s, int sizeSp, int color) {
        TextView tv = new TextView(ctx);
        tv.setText(s);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        tv.setTextColor(color);
        return tv;
    }

    static TextView title(Context ctx, CharSequence s) {
        TextView tv = text(ctx, s.toString().toLowerCase(), 21, TEXT);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        return tv;
    }

    static TextView subtitle(Context ctx, CharSequence s) {
        return text(ctx, s, 12, MUTED);
    }

    static TextView mono(Context ctx, CharSequence s, int sizeSp, int color) {
        TextView tv = text(ctx, s, sizeSp, color);
        tv.setTypeface(Typeface.MONOSPACE);
        return tv;
    }

    static GradientDrawable box(int color, int stroke, int radius) {
        return box(color, stroke, radius, 0);
    }

    static GradientDrawable box(int color, int stroke, int radius, int strokeWidth) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(radius);
        if (stroke != 0) {
            int w = strokeWidth > 0 ? strokeWidth : Math.max(1, radius / 0xa);
            g.setStroke(w, stroke);
        }
        return g;
    }

    static StateListDrawable press(Drawable normal, Drawable pressed) {
        StateListDrawable s = new StateListDrawable();
        s.addState(new int[]{0x10100a7}, pressed);
        s.addState(new int[]{0x101009c}, pressed);
        s.addState(new int[]{}, normal);
        return s;
    }

    static Button button(Context ctx, CharSequence label) {
        Button b = new Button(ctx);
        b.setAllCaps(false);
        b.setText(label);
        b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        b.setTextColor(TEXT);
        b.setGravity(0x11);
        Drawable normal = box(SURFACE, LINE2, dp(ctx, 9f));
        Drawable pressed = box(PRESS, LINE2, dp(ctx, 9f));
        b.setBackground(press(normal, pressed));
        b.setPadding(dp(ctx, 16f), dp(ctx, 9f), dp(ctx, 16f), dp(ctx, 9f));
        b.setMinHeight(dp(ctx, 42f));
        b.setMinimumHeight(dp(ctx, 42f));
        b.setStateListAnimator(null);
        return b;
    }

    static Button primary(Context ctx, CharSequence label) {
        Button b = button(ctx, label);
        b.setTextColor(INK);
        b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        Drawable normal = box(LEAF, 0, dp(ctx, 10f));
        Drawable pressed = box(LEAF_DARK, 0, dp(ctx, 10f));
        b.setBackground(press(normal, pressed));
        b.setPadding(dp(ctx, 26f), dp(ctx, 13f), dp(ctx, 26f), dp(ctx, 13f));
        b.setMinHeight(dp(ctx, 48f));
        b.setMinimumHeight(dp(ctx, 48f));
        return b;
    }

    static void pill(Context ctx, Button b, boolean active) {
        b.setTextColor(active ? INK : TEXT);
        b.setTypeface(Typeface.DEFAULT, active ? 1 : 0);
        if (active) {
            Drawable normal = box(LEAF, 0, dp(ctx, 9f));
            Drawable pressed = box(LEAF_DARK, 0, dp(ctx, 9f));
            b.setBackground(press(normal, pressed));
        } else {
            Drawable normal = box(SURFACE, LINE2, dp(ctx, 9f));
            Drawable pressed = box(PRESS, LINE2, dp(ctx, 9f));
            b.setBackground(press(normal, pressed));
        }
    }

    static void confirm(Context ctx, CharSequence title, CharSequence message, CharSequence confirmLabel, CharSequence cancelLabel, Runnable action) {
        Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout box = column(ctx);
        box.setBackground(box(SURFACE, LINE2, dp(ctx, 16.0f)));
        int pad = dp(ctx, 20.0f);
        box.setPadding(pad, pad, pad, pad);
        box.addView(title(ctx, title));
        TextView sub = subtitle(ctx, message);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(-2, -2);
        subLp.topMargin = dp(ctx, 10.0f);
        box.addView(sub, subLp);
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(0);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(-1, -2);
        rowLp.topMargin = dp(ctx, 18.0f);
        box.addView(row, rowLp);
        if (cancelLabel != null) {
            Button cancelBtn = button(ctx, cancelLabel);
            LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
            cLp.rightMargin = dp(ctx, 8.0f);
            row.addView(cancelBtn, cLp);
            cancelBtn.setOnClickListener(new Kz.DismissClick(dialog));
        }
        Button okBtn = primary(ctx, confirmLabel);
        LinearLayout.LayoutParams okLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        if (cancelLabel != null) {
            okLp.leftMargin = dp(ctx, 8.0f);
        }
        row.addView(okBtn, okLp);
        okBtn.setOnClickListener(new Kz.ConfirmClick(dialog, action));
        dialog.setContentView(box);
        dialog.getWindow().setBackgroundDrawable(new ColorDrawable(0));
        dialog.setCancelable(true);
        dialog.show();
        dialog.getWindow().setLayout(dp(ctx, 300.0f), -2);
    }

    static EditText field(Context ctx, String hint) {
        EditText e = new EditText(ctx);
        e.setHint(hint);
        e.setSingleLine(true);
        e.setImeOptions(0x10000000);
        e.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
        e.setTextColor(TEXT);
        e.setHintTextColor(FAINT);
        StateListDrawable s = new StateListDrawable();
        s.addState(new int[]{0x101009c}, box(SURFACE, LEAF, dp(ctx, 9f), dp(ctx, 2f)));
        s.addState(new int[]{}, box(SURFACE, LINE2, dp(ctx, 9f), Math.max(1, dp(ctx, 1f))));
        e.setBackground(s);
        e.setPadding(dp(ctx, 13f), dp(ctx, 11f), dp(ctx, 13f), dp(ctx, 11f));
        return e;
    }

    static ImageView icon(Context ctx, int res, int sizeDp, int tint) {
        ImageView iv = new ImageView(ctx);
        iv.setImageResource(res);
        iv.setColorFilter(tint, PorterDuff.Mode.SRC_IN);
        iv.setLayoutParams(new LinearLayout.LayoutParams(dp(ctx, sizeDp), dp(ctx, sizeDp)));
        return iv;
    }

    static TextView badge(Context ctx, CharSequence s, int color, int bg) {
        TextView tv = text(ctx, s, 12, color);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setBackground(box(bg, 0, dp(ctx, 99f)));
        tv.setPadding(dp(ctx, 10f), dp(ctx, 4f), dp(ctx, 10f), dp(ctx, 4f));
        return tv;
    }

    static LinearLayout card(Context ctx) {
        LinearLayout c = column(ctx);
        c.setBackground(box(CLEAR, CLEAR, dp(ctx, 12f)));
        c.setPadding(dp(ctx, 4f), dp(ctx, 4f), dp(ctx, 4f), dp(ctx, 4f));
        return c;
    }

    static LinearLayout panel(Context ctx) {
        LinearLayout c = column(ctx);
        c.setBackground(box(CLEAR, CLEAR, dp(ctx, 12f)));
        c.setPadding(dp(ctx, 18f), dp(ctx, 16f), dp(ctx, 18f), dp(ctx, 16f));
        return c;
    }

    static LinearLayout codePanel(Context ctx) {
        LinearLayout c = column(ctx);
        c.setBackground(box(CODE_BG, LINE, dp(ctx, 12f)));
        c.setPadding(dp(ctx, 16f), dp(ctx, 14f), dp(ctx, 16f), dp(ctx, 14f));
        return c;
    }

    static LinearLayout listRow(Context ctx, Drawable lead, CharSequence titleText, CharSequence subText, View trailing) {
        LinearLayout row = rowBox(ctx);
        row.setMinimumHeight(dp(ctx, 48f));
        row.setPadding(dp(ctx, 6f), dp(ctx, 13f), dp(ctx, 6f), dp(ctx, 13f));
        if (lead != null) {
            ImageView iv = new ImageView(ctx);
            iv.setImageDrawable(lead);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, 36f), dp(ctx, 36f));
            lp.rightMargin = dp(ctx, 13f);
            row.addView(iv, lp);
        }
        LinearLayout col = column(ctx);
        TextView t = text(ctx, titleText, 14, TEXT);
        t.setTypeface(Typeface.create("sans-serif-medium", 0));
        t.setMaxLines(1);
        t.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(t);
        if (subText != null) {
            TextView sub = text(ctx, subText, 12, MUTED);
            sub.setMaxLines(1);
            sub.setEllipsize(TextUtils.TruncateAt.END);
            col.addView(sub);
        }
        LinearLayout.LayoutParams grow = new LinearLayout.LayoutParams(0, -2, 1f);
        row.addView(col, grow);
        if (trailing != null) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
            lp.leftMargin = dp(ctx, 13f);
            row.addView(trailing, lp);
        }
        return row;
    }

    static LinearLayout iconRow(Context ctx, int iconRes, CharSequence titleText, CharSequence subText, View trailing) {
        LinearLayout row = listRow(ctx, null, titleText, subText, trailing);
        FrameLayout slot = new FrameLayout(ctx);
        ImageView iv = icon(ctx, iconRes, 18, tintFor(iconRes));
        FrameLayout.LayoutParams ip = new FrameLayout.LayoutParams(dp(ctx, 18f), dp(ctx, 18f), 0x11);
        slot.addView(iv, ip);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(ctx, 22f), dp(ctx, 22f));
        lp.rightMargin = dp(ctx, 13f);
        row.addView(slot, 0, lp);
        return row;
    }

    static void ripple(View v) {
        v.setBackgroundResource(R.drawable.row_ripple);
        v.setClickable(true);
    }

    static View rule(Context ctx) {
        View v = new View(ctx);
        v.setBackgroundColor(LINE);
        v.setLayoutParams(new LinearLayout.LayoutParams(-1, Math.max(1, dp(ctx, 1f))));
        return v;
    }

    static Drawable tabBg(Context ctx, boolean active) {
        if (active) {
            return box(Color.parseColor("#24ffffff"), CLEAR, dp(ctx, 13f));
        }
        return ctx.getDrawable(R.drawable.row_ripple);
    }

    static int tintFor(int res) {
        if (res == R.drawable.ic_power) return LEAF;
        if (res == R.drawable.ic_tweaks) return LEAF;
        if (res == R.drawable.ic_device) return C_BLUE;
        if (res == R.drawable.ic_onroot) return C_BLUE;
        if (res == R.drawable.ic_pc) return C_BLUE;
        if (res == R.drawable.ic_tools) return C_BLUE;
        if (res == R.drawable.ic_hide) return C_TEAL;
        if (res == R.drawable.ic_check) return C_TEAL;
        if (res == R.drawable.ic_sound_off) return C_ORANGE;
        if (res == R.drawable.ic_sound_on) return C_ORANGE;
        return C_STEEL;
    }

    static final class Switch extends View {
        private boolean on;
        private final Paint paint = new Paint(1);

        Switch(Context ctx, boolean on) {
            super(ctx);
            this.on = on;
            setClickable(true);
            setFocusable(true);
        }

        boolean isOn() {
            return on;
        }

        void setOn(boolean v) {
            if (on != v) {
                on = v;
                invalidate();
            }
        }

        void toggle() {
            setOn(!on);
        }

        protected void onMeasure(int w, int h) {
            setMeasuredDimension(dp(getContext(), 38f), dp(getContext(), 22f));
        }

        protected void onDraw(Canvas c) {
            float height = getHeight();
            float r = height / 2f;
            paint.setColor(on ? LEAF : TRACK_OFF);
            c.drawRoundRect(0f, 0f, getWidth(), height, r, r, paint);
            paint.setColor(KNOB);
            float kr = r - dp(getContext(), 2f);
            float cx = on ? getWidth() - r : r;
            c.drawCircle(cx, r, kr, paint);
        }
    }
}
