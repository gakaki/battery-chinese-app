package com.alibaba.sdk.android.feedback.xblink.webview;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.RelativeLayout;
import com.alibaba.sdk.android.feedback.xblink.view.WebErrorView;
import com.alibaba.sdk.android.feedback.xblink.view.WebWaitingView;

/* JADX INFO: loaded from: classes.dex */
public class v {
    private View a;
    private View b;
    private View c;
    private Context d;
    private boolean e = false;

    public v(Context context, View view) {
        this.d = context;
        this.c = view;
    }

    public void a() {
        this.e = true;
    }

    public void a(View view) {
        if (view != null) {
            this.a = view;
            view.setVisibility(8);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(14, 1);
            ViewParent parent = this.c.getParent();
            if (parent != null) {
                ((ViewGroup) parent).addView(this.a, layoutParams);
            }
        }
    }

    public void a(View view, RelativeLayout.LayoutParams layoutParams) {
        if (view != null) {
            this.a = view;
            view.setVisibility(8);
            ViewParent parent = this.c.getParent();
            if (parent != null) {
                ((ViewGroup) parent).addView(this.a, layoutParams);
            }
        }
    }

    public void b() {
        if (this.e) {
            if (this.a == null) {
                WebWaitingView webWaitingView = new WebWaitingView(this.d);
                this.a = webWaitingView;
                a(webWaitingView);
            }
            this.a.bringToFront();
            if (this.a.getVisibility() != 0) {
                this.a.setVisibility(0);
            }
        }
    }

    public void b(View view) {
        if (view != null) {
            this.b = view;
            view.setVisibility(8);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
            layoutParams.addRule(14, 1);
            ViewParent parent = this.c.getParent();
            if (parent != null) {
                ((ViewGroup) parent).addView(this.b, layoutParams);
            }
        }
    }

    public void c() {
        View view;
        if (!this.e || (view = this.a) == null || view.getVisibility() == 8) {
            return;
        }
        this.a.setVisibility(8);
    }

    public void d() {
        if (this.b == null) {
            WebErrorView webErrorView = new WebErrorView(this.d);
            this.b = webErrorView;
            b(webErrorView);
        }
        this.b.bringToFront();
        if (this.b.getVisibility() != 0) {
            this.b.setVisibility(0);
        }
    }

    public void e() {
        View view = this.b;
        if (view == null || view.getVisibility() == 8) {
            return;
        }
        this.b.setVisibility(8);
    }
}
