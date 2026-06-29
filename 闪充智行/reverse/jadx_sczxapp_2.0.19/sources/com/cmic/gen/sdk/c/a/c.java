package com.cmic.gen.sdk.c.a;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class c implements b {
    private b a;
    private com.cmic.gen.sdk.c.d.c b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.cmic.gen.sdk.c.b f381c = new com.cmic.gen.sdk.c.b();

    public void a(b bVar) {
        this.a = bVar;
    }

    @Override // com.cmic.gen.sdk.c.a.b
    public void a(com.cmic.gen.sdk.c.c.c cVar, com.cmic.gen.sdk.c.d.c cVar2, com.cmic.gen.sdk.a aVar) {
        b(cVar, cVar2, aVar);
    }

    public void b(final com.cmic.gen.sdk.c.c.c cVar, final com.cmic.gen.sdk.c.d.c cVar2, final com.cmic.gen.sdk.a aVar) {
        if (this.a != null) {
            this.b = new com.cmic.gen.sdk.c.d.c() { // from class: com.cmic.gen.sdk.c.a.c.1
                @Override // com.cmic.gen.sdk.c.d.c
                public void a(com.cmic.gen.sdk.c.d.a aVar2) {
                    if (!cVar.j()) {
                        cVar2.a(aVar2);
                        return;
                    }
                    com.cmic.gen.sdk.e.c.a("RetryAndRedirectInterceptor", "retry: " + cVar.a());
                    c.this.b(cVar, cVar2, aVar);
                }

                @Override // com.cmic.gen.sdk.c.d.c
                public void a(com.cmic.gen.sdk.c.d.b bVar) {
                    if (bVar.d()) {
                        c.this.b(c.this.f381c.a(cVar, bVar, aVar), cVar2, aVar);
                    } else if (TextUtils.isEmpty(c.this.f381c.a())) {
                        cVar2.a(bVar);
                    } else {
                        c.this.b(c.this.f381c.b(cVar, bVar, aVar), cVar2, aVar);
                    }
                }
            };
            if (cVar.g()) {
                this.a.a(cVar, this.b, aVar);
            } else {
                cVar2.a(com.cmic.gen.sdk.c.d.a.a(200025));
            }
        }
    }
}
