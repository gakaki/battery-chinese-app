package com.alibaba.sdk.android.feedback.impl;

import com.alibaba.sdk.android.feedback.util.UiUtils;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
final class d implements Callable {
    final /* synthetic */ Callable a;

    d(Callable callable) {
        this.a = callable;
    }

    @Override // java.util.concurrent.Callable
    public Object call() {
        if (com.alibaba.sdk.android.feedback.a.a.a().equals(FeedbackAPI.mConfig)) {
            return null;
        }
        UiUtils.openFeedackActivity(com.alibaba.sdk.android.feedback.a.b.n(), com.alibaba.sdk.android.feedback.a.b.l());
        try {
            if (this.a == null) {
                return null;
            }
            this.a.call();
            return null;
        } catch (Exception unused) {
            return null;
        }
    }
}
