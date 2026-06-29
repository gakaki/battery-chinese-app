package com.xiaomi.push.service;

import com.xiaomi.push.fj;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
final class aq implements Runnable {
    final /* synthetic */ List a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ boolean f1367a;

    aq(List list, boolean z) {
        this.a = list;
        this.f1367a = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        boolean zB = ap.b("www.baidu.com:80");
        Iterator it = this.a.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            zB = zB || ap.b((String) it.next());
            if (zB && !this.f1367a) {
                break;
            }
        }
        fj.a(zB ? 1 : 2);
    }
}
