package com.alibaba.sdk.android.feedback.impl;

import android.text.TextUtils;
import com.alibaba.sdk.android.feedback.util.UTWrapper;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
final class e implements Callable {
    final /* synthetic */ Callable a;

    e(Callable callable) {
        this.a = callable;
    }

    @Override // java.util.concurrent.Callable
    public Object call() {
        try {
            if (this.a != null) {
                this.a.call();
            }
        } catch (Exception unused) {
        }
        if (!TextUtils.isEmpty(FeedbackAPI.mConfig)) {
            return null;
        }
        UTWrapper.commitErrEvent(UTWrapper.OPEN_FB_ACTIVITY_FAILED, "get config error");
        return null;
    }
}
