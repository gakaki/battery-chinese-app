package com.xiaomi.push;

import com.xiaomi.push.ff;
import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.bg;

/* JADX INFO: loaded from: classes2.dex */
class fc implements bg.b.a {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fw f813a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private XMPushService f814a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private bg.b f815a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f817a = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private bg.c f816a = bg.c.binding;

    fc(XMPushService xMPushService, bg.b bVar) {
        this.f814a = xMPushService;
        this.f815a = bVar;
    }

    private void b() {
        this.f815a.b(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        ez ezVar;
        b();
        if (this.f817a && this.a != 11) {
            fa faVarM532a = fh.m530a().m532a();
            int i = fe.a[this.f816a.ordinal()];
            if (i == 1) {
                int i2 = this.a;
                if (i2 == 17) {
                    ezVar = ez.BIND_TCP_READ_TIMEOUT;
                } else if (i2 == 21) {
                    ezVar = ez.BIND_TIMEOUT;
                } else {
                    try {
                        ff.a aVarC = ff.c(fh.a().a());
                        faVarM532a.f799a = aVarC.a.a();
                        faVarM532a.c(aVarC.f818a);
                    } catch (NullPointerException unused) {
                        faVarM532a = null;
                    }
                }
                faVarM532a.f799a = ezVar.a();
            } else if (i == 3) {
                ezVar = ez.BIND_SUCCESS;
                faVarM532a.f799a = ezVar.a();
            }
            if (faVarM532a != null) {
                faVarM532a.b(this.f813a.mo559a());
                faVarM532a.d(this.f815a.f1397b);
                faVarM532a.f802b = 1;
                try {
                    faVarM532a.a((byte) Integer.parseInt(this.f815a.g));
                } catch (NumberFormatException unused2) {
                }
                fh.m530a().a(faVarM532a);
            }
        }
    }

    void a() {
        this.f815a.a(this);
        this.f813a = this.f814a.m796a();
    }

    @Override // com.xiaomi.push.service.bg.b.a
    public void a(bg.c cVar, bg.c cVar2, int i) {
        if (!this.f817a && cVar == bg.c.binding) {
            this.f816a = cVar2;
            this.a = i;
            this.f817a = true;
        }
        this.f814a.a(new fd(this, 4));
    }
}
