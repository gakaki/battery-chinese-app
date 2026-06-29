package com.xiaomi.push;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
class ca extends al.a {
    final /* synthetic */ bx a;

    ca(bx bxVar) {
        this.a = bxVar;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return "10053";
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.a.f613a != null) {
            this.a.f613a.b(this.a.f610a);
            this.a.b("delete_time");
        }
    }
}
