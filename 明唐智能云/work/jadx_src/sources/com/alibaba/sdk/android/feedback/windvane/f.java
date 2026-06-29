package com.alibaba.sdk.android.feedback.windvane;

import com.alibaba.sdk.android.feedback.xblink.webview.v;

/* JADX INFO: loaded from: classes.dex */
class f implements Runnable {
    final /* synthetic */ v a;
    final /* synthetic */ e b;

    f(e eVar, v vVar) {
        this.b = eVar;
        this.a = vVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.a.e();
    }
}
