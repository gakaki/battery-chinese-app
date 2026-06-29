package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
class gg implements Runnable {
    final /* synthetic */ gd a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f888a;

    gg(gd gdVar, String str) {
        this.a = gdVar;
        this.f888a = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        cv.a().a(this.f888a, true);
    }
}
