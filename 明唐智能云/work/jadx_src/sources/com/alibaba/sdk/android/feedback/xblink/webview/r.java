package com.alibaba.sdk.android.feedback.xblink.webview;

import android.view.View;
import com.alibaba.sdk.android.feedback.util.UTWrapper;
import com.mtxny.ibms.Web;

/* JADX INFO: loaded from: classes.dex */
class r implements View.OnClickListener {
    final /* synthetic */ String a;
    final /* synthetic */ XBHybridWebView b;

    r(XBHybridWebView xBHybridWebView, String str) {
        this.b = xBHybridWebView;
        this.a = str;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.b.loadUrl(Web.METHOD_PROFIX + this.a);
        UTWrapper.commitEvent(UTWrapper.FB_OPEN_HISTORY);
    }
}
