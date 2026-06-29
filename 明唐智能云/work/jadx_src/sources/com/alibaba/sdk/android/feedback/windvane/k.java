package com.alibaba.sdk.android.feedback.windvane;

import android.app.Activity;
import android.content.Intent;
import android.view.View;
import com.alibaba.sdk.android.feedback.xblink.f.m;

/* JADX INFO: loaded from: classes.dex */
public class k {
    private static final String a = k.class.getSimpleName();
    private Activity b;
    private View d;
    private Object c = null;
    private boolean e = false;

    public k(Activity activity, View view) {
        this.b = activity;
        this.d = view;
    }

    public void a(int i, int i2, Intent intent) {
        new m();
        com.alibaba.sdk.android.feedback.xblink.i.g.a(a, "WXPageAction take bar scan callback,requestCode: " + i + ";resultCode: " + i2);
    }

    public boolean a() {
        return this.e;
    }

    public void b() {
        if (this.c != null) {
            m mVar = new m();
            mVar.a();
            com.alibaba.sdk.android.feedback.xblink.f.c.a(this.c, "WXPageAction.onBack", mVar.b());
        }
    }
}
