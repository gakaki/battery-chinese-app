package com.xiaomi.mipush.sdk;

import com.xiaomi.mipush.sdk.MiTinyDataClient;

/* JADX INFO: loaded from: classes2.dex */
class ab implements Runnable {
    final /* synthetic */ MiTinyDataClient.a.C0108a a;

    ab(MiTinyDataClient.a.C0108a c0108a) {
        this.a = c0108a;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a.f502a.size() != 0) {
            this.a.b();
        } else if (this.a.f503a != null) {
            this.a.f503a.cancel(false);
            this.a.f503a = null;
        }
    }
}
