package com.g.gysdk;

import com.g.gysdk.a.ao;
import com.g.gysdk.a.ap;
import com.g.gysdk.a.aq;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private final GyCallBack a;
    private boolean b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicBoolean f415c = new AtomicBoolean(false);
    private final AtomicBoolean d = new AtomicBoolean(false);
    private long e = System.currentTimeMillis();

    public a(GyCallBack gyCallBack, boolean z) {
        this.a = gyCallBack;
        this.b = z;
    }

    public static void a(a aVar, b bVar) {
        a(true, aVar, bVar);
    }

    public static void a(boolean z, a aVar, b bVar) {
        if (aVar == null) {
            ap.e(new IllegalStateException("Error callback null!!!"));
        } else {
            aVar.a(z, bVar);
        }
    }

    private void a(boolean z, final b bVar) {
        if (bVar == null) {
            ap.e(new IllegalStateException("callback response null"));
            return;
        }
        if (this.f415c.get()) {
            ap.c(new IllegalStateException("callback stopped before"));
            return;
        }
        if (!z) {
            this.d.set(true);
        } else if (!this.f415c.compareAndSet(false, true)) {
            ap.c(new IllegalStateException("callback stopped before2"));
            return;
        } else if (!this.d.compareAndSet(false, true)) {
            ap.a("callback called before");
            return;
        }
        bVar.a(this.e);
        if (this.a != null) {
            aq.a(aq.b.UI, new Runnable() { // from class: com.g.gysdk.a.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (bVar.a()) {
                            a.this.a.onSuccess(bVar.c());
                        } else {
                            a.this.a.onFailed(bVar.c());
                        }
                    } catch (Throwable th) {
                        ao.a("gyCallBack exception:", th);
                    }
                }
            });
        }
        if (this.b) {
            com.g.gysdk.a.b.a(bVar.d(), bVar.g(), bVar.e(), bVar.f());
            return;
        }
        if (bVar.c() == null) {
            ap.e(new IllegalStateException("response.getResponse() == null"));
            return;
        }
        ap.a("no biLog, code:" + bVar.c().getCode() + "response:" + bVar.c().toString());
    }

    public void a() {
        this.e = System.currentTimeMillis();
    }

    public void a(boolean z) {
        this.b = z;
    }
}
