package com.vivo.push;

import android.text.TextUtils;
import com.vivo.push.util.z;

/* JADX INFO: compiled from: PushClientManager.java */
/* JADX INFO: loaded from: classes2.dex */
final class f implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ e b;

    f(e eVar, String str) {
        this.b = eVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.b.h == null || TextUtils.isEmpty(this.a) || !z.b(this.b.h, this.b.h.getPackageName(), this.a)) {
            return;
        }
        this.b.i();
    }
}
