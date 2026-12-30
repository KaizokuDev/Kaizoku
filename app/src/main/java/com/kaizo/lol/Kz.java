package com.kaizo.lol;

import android.app.Dialog;
import android.content.DialogInterface;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;

public final class Kz {

    private Kz() {}

    public static final class Click implements View.OnClickListener {
        final MainActivity a;
        final int id;

        Click(MainActivity a, int id) {
            this.a = a;
            this.id = id;
        }

        public void onClick(View v) {
            a.kzClick(id, v);
        }
    }

    public static final class Hover implements View.OnHoverListener {
        final MainActivity a;
        final int id;

        Hover(MainActivity a, int id) {
            this.a = a;
            this.id = id;
        }

        public boolean onHover(View v, MotionEvent e) {
            a.kzHover(id, e);
            return false;
        }
    }

    static final class HideLabel implements Runnable {
        final TextView label;

        HideLabel(TextView label) {
            this.label = label;
        }

        public void run() {
            label.setVisibility(View.GONE);
        }
    }

    static final class HideNotice implements Runnable {
        final TextView label;

        HideNotice(TextView label) {
            this.label = label;
        }

        public void run() {
            label.animate()
                    .translationY(-(float) Ui.dp(label.getContext(), 40.0f))
                    .alpha(0.0f)
                    .setDuration(0xa0)
                    .start();
        }
    }

    static final class RunClick implements Runnable {
        final DialogInterface.OnClickListener listener;

        RunClick(DialogInterface.OnClickListener listener) {
            this.listener = listener;
        }

        public void run() {
            listener.onClick(null, 0);
        }
    }

    static final class DismissClick implements View.OnClickListener {
        final Dialog dialog;

        DismissClick(Dialog dialog) {
            this.dialog = dialog;
        }

        public void onClick(View v) {
            dialog.dismiss();
        }
    }

    static final class ConfirmClick implements View.OnClickListener {
        final Dialog dialog;
        final Runnable action;

        ConfirmClick(Dialog dialog, Runnable action) {
            this.dialog = dialog;
            this.action = action;
        }

        public void onClick(View v) {
            dialog.dismiss();
            if (action != null) {
                action.run();
            }
        }
    }
}
