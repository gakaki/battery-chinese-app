package com.alibaba.sdk.android.feedback.xblink.f.a;

/* JADX INFO: loaded from: classes.dex */
class s implements Runnable {
    final /* synthetic */ q a;

    s(q qVar) {
        this.a = qVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
        mVar.a("HY_FAILED");
        if (this.a.a.g != null) {
            this.a.a.g.b(mVar);
        }
    }
}
