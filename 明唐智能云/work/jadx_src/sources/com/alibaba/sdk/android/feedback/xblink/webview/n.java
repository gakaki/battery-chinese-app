package com.alibaba.sdk.android.feedback.xblink.webview;

import android.view.View;
import android.webkit.WebView;

/* JADX INFO: loaded from: classes.dex */
class n implements View.OnLongClickListener {
    final /* synthetic */ XBHybridWebView a;

    n(XBHybridWebView xBHybridWebView) {
        this.a = xBHybridWebView;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        WebView.HitTestResult hitTestResult;
        try {
            hitTestResult = this.a.getHitTestResult();
        } catch (Exception unused) {
            hitTestResult = null;
        }
        if (hitTestResult == null) {
            return false;
        }
        if (!com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            return true;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.a("HybridWebView", "Long click on WebView, " + hitTestResult.getExtra());
        return true;
    }
}
