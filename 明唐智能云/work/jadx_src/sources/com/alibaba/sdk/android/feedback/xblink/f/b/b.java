package com.alibaba.sdk.android.feedback.xblink.f.b;

/* JADX INFO: loaded from: classes.dex */
public class b extends com.alibaba.sdk.android.feedback.xblink.f.a {
    private com.alibaba.sdk.android.feedback.xblink.f.b d = null;

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        return true;
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public void b() {
        d().a("WXPage.onPaused", "{}");
        super.b();
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public void c() {
        super.c();
        d().a("WXPage.onResumed", "{}");
    }

    public synchronized com.alibaba.sdk.android.feedback.xblink.f.b d() {
        if (this.d == null) {
            this.d = new com.alibaba.sdk.android.feedback.xblink.f.b(this.b, "");
        }
        return this.d;
    }
}
