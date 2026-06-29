package com.alibaba.sdk.android.feedback.impl;

import com.alibaba.sdk.android.feedback.util.UTWrapper;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
final class g implements Callable {
    final /* synthetic */ Callable a;

    g(Callable callable) {
        this.a = callable;
    }

    @Override // java.util.concurrent.Callable
    public Object call() throws Exception {
        Callable callable = this.a;
        if (callable != null) {
            callable.call();
        }
        UTWrapper.commitErrEvent(UTWrapper.OPEN_FB_FRAGMENT_FAILED, "get config error");
        return null;
    }
}
