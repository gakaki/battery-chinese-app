package com.cmic.gen.sdk.c.a;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import com.cmic.gen.sdk.e.n;
import com.cmic.gen.sdk.e.r;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class d implements b {
    private b a;

    public void a(b bVar) {
        this.a = bVar;
    }

    @Override // com.cmic.gen.sdk.c.a.b
    public void a(final com.cmic.gen.sdk.c.c.c cVar, final com.cmic.gen.sdk.c.d.c cVar2, final com.cmic.gen.sdk.a aVar) {
        if (!cVar.b()) {
            b(cVar, cVar2, aVar);
        } else {
            final r rVarA = r.a((Context) null);
            rVarA.a(new r.a() { // from class: com.cmic.gen.sdk.c.a.d.1
                private final AtomicBoolean f = new AtomicBoolean(false);

                @Override // com.cmic.gen.sdk.e.r.a
                public void a(final Network network, final ConnectivityManager.NetworkCallback networkCallback) {
                    if (this.f.getAndSet(true)) {
                        return;
                    }
                    n.a(new n.a(null, aVar) { // from class: com.cmic.gen.sdk.c.a.d.1.1
                        @Override // com.cmic.gen.sdk.e.n.a
                        protected void a() {
                            if (network != null) {
                                com.cmic.gen.sdk.e.c.b("WifiChangeInterceptor", "onAvailable");
                                cVar.a(network);
                                d.this.b(cVar, cVar2, aVar);
                            } else {
                                cVar2.a(com.cmic.gen.sdk.c.d.a.a(102508));
                            }
                            rVarA.a(networkCallback);
                        }
                    });
                }
            });
        }
    }

    public void b(com.cmic.gen.sdk.c.c.c cVar, final com.cmic.gen.sdk.c.d.c cVar2, com.cmic.gen.sdk.a aVar) {
        b bVar = this.a;
        if (bVar != null) {
            bVar.a(cVar, new com.cmic.gen.sdk.c.d.c() { // from class: com.cmic.gen.sdk.c.a.d.2
                @Override // com.cmic.gen.sdk.c.d.c
                public void a(com.cmic.gen.sdk.c.d.a aVar2) {
                    cVar2.a(aVar2);
                }

                @Override // com.cmic.gen.sdk.c.d.c
                public void a(com.cmic.gen.sdk.c.d.b bVar2) {
                    cVar2.a(bVar2);
                }
            }, aVar);
        }
    }
}
