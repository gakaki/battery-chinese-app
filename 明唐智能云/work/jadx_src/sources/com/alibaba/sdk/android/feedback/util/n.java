package com.alibaba.sdk.android.feedback.util;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class n implements Runnable {
    final /* synthetic */ boolean a;
    final /* synthetic */ Context b;

    n(boolean z, Context context) {
        this.a = z;
        this.b = context;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a) {
            l.e(this.b);
        } else {
            l.f(this.b);
        }
    }
}
