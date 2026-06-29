package com.alibaba.sdk.android.feedback.impl;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
final class f implements Callable {
    final /* synthetic */ Callable a;

    f(Callable callable) {
        this.a = callable;
    }

    @Override // java.util.concurrent.Callable
    public Object call() throws Exception {
        Callable callable = this.a;
        if (callable == null) {
            return null;
        }
        callable.call();
        return null;
    }
}
