package com.alibaba.sdk.android.feedback.util;

/* JADX INFO: loaded from: classes.dex */
class h implements Runnable {
    final /* synthetic */ c a;

    h(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a.e != null) {
            this.a.e.getLooper().quit();
            this.a.e = null;
        }
    }
}
