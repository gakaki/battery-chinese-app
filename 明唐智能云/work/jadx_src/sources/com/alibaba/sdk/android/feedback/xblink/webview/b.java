package com.alibaba.sdk.android.feedback.xblink.webview;

/* JADX INFO: loaded from: classes.dex */
class b extends com.alibaba.sdk.android.feedback.xblink.f.a {
    final /* synthetic */ HybridPlusWebView d;

    private b(HybridPlusWebView hybridPlusWebView) {
        this.d = hybridPlusWebView;
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        if (!"htmlFinsh".equals(str)) {
            return false;
        }
        this.d.mHandler.sendEmptyMessage(1016);
        if (!com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
            return true;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.c("HybridPlusWebView", "dom ready time:" + (System.currentTimeMillis() - this.d.beginTime));
        return true;
    }
}
