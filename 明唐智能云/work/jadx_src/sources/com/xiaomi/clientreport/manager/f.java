package com.xiaomi.clientreport.manager;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
class f extends al.a {
    final /* synthetic */ a a;

    f(a aVar) {
        this.a = aVar;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return "100889";
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a.b() > 0) {
            this.a.f485a.execute(new g(this));
        }
    }
}
