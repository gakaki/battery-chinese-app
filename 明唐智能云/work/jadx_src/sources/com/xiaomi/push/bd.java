package com.xiaomi.push;

import android.os.IBinder;
import com.xiaomi.push.bb;

/* JADX INFO: loaded from: classes2.dex */
class bd implements Runnable {
    final /* synthetic */ IBinder a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ bb.b f597a;

    bd(bb.b bVar, IBinder iBinder) {
        this.f597a = bVar;
        this.a = iBinder;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            String packageName = bb.this.f592a.getPackageName();
            String strB = bb.this.b();
            bb.a aVar = new bb.a();
            aVar.f596a = bb.c.a(this.a, packageName, strB, "GUID");
            aVar.b = bb.c.a(this.a, packageName, strB, "OUID");
            aVar.c = bb.c.a(this.a, packageName, strB, "DUID");
            aVar.d = bb.c.a(this.a, packageName, strB, "AUID");
            bb.this.f594a = aVar;
            bb.this.m340b();
            bb.this.f591a = 2;
            synchronized (bb.this.f595a) {
                try {
                    bb.this.f595a.notifyAll();
                } catch (Exception unused) {
                }
            }
        } catch (Exception unused2) {
            bb.this.m340b();
            bb.this.f591a = 2;
            synchronized (bb.this.f595a) {
                try {
                    bb.this.f595a.notifyAll();
                } catch (Exception unused3) {
                }
            }
        } catch (Throwable th) {
            bb.this.m340b();
            bb.this.f591a = 2;
            synchronized (bb.this.f595a) {
                try {
                    bb.this.f595a.notifyAll();
                } catch (Exception unused4) {
                }
                throw th;
            }
        }
    }
}
