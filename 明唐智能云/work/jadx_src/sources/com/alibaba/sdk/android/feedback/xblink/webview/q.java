package com.alibaba.sdk.android.feedback.xblink.webview;

import android.app.Activity;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
class q implements View.OnClickListener {
    final /* synthetic */ XBHybridWebView a;

    q(XBHybridWebView xBHybridWebView) {
        this.a = xBHybridWebView;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        try {
            ((Activity) this.a.context).finish();
        } catch (Exception unused) {
        }
    }
}
