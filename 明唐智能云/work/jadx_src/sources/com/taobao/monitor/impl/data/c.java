package com.taobao.monitor.impl.data;

import android.view.View;
import android.webkit.WebView;

/* JADX INFO: compiled from: DefaultWebView.java */
/* JADX INFO: loaded from: classes2.dex */
public class c extends AbsWebView {
    public static final c a = new c();

    private c() {
    }

    @Override // com.taobao.monitor.impl.data.AbsWebView, com.taobao.monitor.impl.data.IWebView
    public boolean isWebView(View view) {
        return view instanceof WebView;
    }

    @Override // com.taobao.monitor.impl.data.AbsWebView
    public int getProgress(View view) {
        return ((WebView) view).getProgress();
    }
}
