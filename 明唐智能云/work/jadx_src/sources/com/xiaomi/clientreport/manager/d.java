package com.xiaomi.clientreport.manager;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
class d extends al.a {
    final /* synthetic */ a a;

    d(a aVar) {
        this.a = aVar;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return "100888";
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a.a() > 0) {
            this.a.f485a.execute(new e(this));
        }
    }
}
