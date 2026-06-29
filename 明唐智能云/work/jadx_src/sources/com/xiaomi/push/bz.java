package com.xiaomi.push;

import com.xiaomi.push.al;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes2.dex */
class bz extends al.a {
    final /* synthetic */ bx a;

    bz(bx bxVar) {
        this.a = bxVar;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return "10054";
    }

    @Override // java.lang.Runnable
    public void run() {
        com.xiaomi.channel.commonutils.logger.b.c("exec== DbSizeControlJob");
        cj.a(this.a.f610a).a(new cc(this.a.c(), new WeakReference(this.a.f610a)));
        this.a.b("check_time");
    }
}
