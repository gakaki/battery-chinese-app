package com.alibaba.sdk.android.feedback.xblink.webview;

import android.view.View;
import com.mtxny.ibms.Web;

/* JADX INFO: loaded from: classes.dex */
class p implements View.OnClickListener {
    final /* synthetic */ String a;
    final /* synthetic */ XBHybridWebView b;

    p(XBHybridWebView xBHybridWebView, String str) {
        this.b = xBHybridWebView;
        this.a = str;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.b.loadUrl(Web.METHOD_PROFIX + this.a);
    }
}
