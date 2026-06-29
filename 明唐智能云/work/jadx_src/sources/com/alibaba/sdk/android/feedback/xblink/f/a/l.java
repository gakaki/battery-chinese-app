package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.os.Handler;
import android.os.Looper;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
class l implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ String b;
    final /* synthetic */ k c;

    l(k kVar, String str, String str2) {
        this.c = kVar;
        this.a = str;
        this.b = str2;
    }

    @Override // java.lang.Runnable
    public void run() throws Throwable {
        Runnable nVar;
        byte[] bArrA = new com.alibaba.sdk.android.feedback.util.a.b(this.a).a();
        Handler handler = new Handler(Looper.getMainLooper());
        if (bArrA != null) {
            this.c.a(com.alibaba.sdk.android.feedback.util.j.b, this.b, bArrA);
            if (this.c.e == null) {
                this.c.e = new com.alibaba.sdk.android.feedback.util.a();
            }
            if (this.c.e.b()) {
                this.c.e.a();
            }
            this.c.e.a(new File(com.alibaba.sdk.android.feedback.util.j.b + File.separator + this.b).getAbsolutePath(), this.c.f);
            nVar = new m(this);
        } else {
            nVar = new n(this);
        }
        handler.post(nVar);
    }
}
