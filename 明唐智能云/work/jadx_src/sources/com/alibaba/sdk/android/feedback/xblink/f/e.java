package com.alibaba.sdk.android.feedback.xblink.f;

/* JADX INFO: loaded from: classes.dex */
class e implements Runnable {
    final /* synthetic */ f a;
    final /* synthetic */ String b;
    final /* synthetic */ d c;

    e(d dVar, f fVar, String str) {
        this.c = dVar;
        this.a = fVar;
        this.b = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.c.a(this.a, this.b);
    }
}
