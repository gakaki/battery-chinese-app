package com.xiaomi.push;

import com.xiaomi.push.al;
import com.xiaomi.push.cj;

/* JADX INFO: loaded from: classes2.dex */
class ck extends al.a {
    final /* synthetic */ cj a;

    ck(cj cjVar) {
        this.a = cjVar;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return "100957";
    }

    @Override // java.lang.Runnable
    public void run() {
        synchronized (this.a.f625a) {
            if (this.a.f625a.size() > 0) {
                if (this.a.f625a.size() > 1) {
                    this.a.a(this.a.f625a);
                } else {
                    this.a.b((cj.a) this.a.f625a.get(0));
                }
                this.a.f625a.clear();
                System.gc();
            }
        }
    }
}
