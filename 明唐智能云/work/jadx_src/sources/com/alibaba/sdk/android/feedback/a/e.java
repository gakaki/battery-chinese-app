package com.alibaba.sdk.android.feedback.a;

import com.alibaba.sdk.android.feedback.util.IWxCallback;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class e implements Runnable {
    final /* synthetic */ Map a;
    final /* synthetic */ IWxCallback b;
    final /* synthetic */ c c;

    e(c cVar, Map map, IWxCallback iWxCallback) {
        this.c = cVar;
        this.a = map;
        this.b = iWxCallback;
    }

    @Override // java.lang.Runnable
    public void run() {
        new com.alibaba.sdk.android.feedback.util.a.b(this.a, this.b, b.k() + "/getConfiguration.do").a();
    }
}
