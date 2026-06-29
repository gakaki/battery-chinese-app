package com.xiaomi.push;

import android.content.Context;
import com.xiaomi.push.bl;
import com.xiaomi.push.jl;
import com.xiaomi.push.service.XMPushService;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public class fh {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f824a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fg f826a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f827a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f828a = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private bl f825a = bl.a();

    static class a {
        static final fh a = new fh();
    }

    private fa a(bl.a aVar) {
        if (aVar.f603a == 0) {
            if (aVar.f604a instanceof fa) {
                return (fa) aVar.f604a;
            }
            return null;
        }
        fa faVarM532a = m532a();
        faVarM532a.a(ez.CHANNEL_STATS_COUNTER.a());
        faVarM532a.c(aVar.f603a);
        faVarM532a.c(aVar.f605a);
        return faVarM532a;
    }

    private fb a(int i) {
        ArrayList arrayList = new ArrayList();
        fb fbVar = new fb(this.f827a, arrayList);
        if (!bj.e(this.f826a.f821a)) {
            fbVar.a(j.k(this.f826a.f821a));
        }
        jn jnVar = new jn(i);
        jf jfVarA = new jl.a().a(jnVar);
        try {
            fbVar.b(jfVarA);
        } catch (iz unused) {
        }
        LinkedList<bl.a> linkedListM349a = this.f825a.m349a();
        while (linkedListM349a.size() > 0) {
            try {
                fa faVarA = a(linkedListM349a.getLast());
                if (faVarA != null) {
                    faVarA.b(jfVarA);
                }
                if (jnVar.a_() > i) {
                    break;
                }
                if (faVarA != null) {
                    arrayList.add(faVarA);
                }
                linkedListM349a.removeLast();
            } catch (iz | NoSuchElementException unused2) {
            }
        }
        return fbVar;
    }

    public static fg a() {
        fg fgVar;
        synchronized (a.a) {
            fgVar = a.a.f826a;
        }
        return fgVar;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static fh m530a() {
        return a.a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private void m531a() {
        if (!this.f828a || System.currentTimeMillis() - this.f824a <= this.a) {
            return;
        }
        this.f828a = false;
        this.f824a = 0L;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    synchronized fa m532a() {
        fa faVar;
        faVar = new fa();
        faVar.a(bj.m342a((Context) this.f826a.f821a));
        faVar.f798a = (byte) 0;
        faVar.f802b = 1;
        faVar.d((int) (System.currentTimeMillis() / 1000));
        return faVar;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    synchronized fb m533a() {
        fb fbVarA;
        fbVarA = null;
        if (b()) {
            fbVarA = a(bj.e(this.f826a.f821a) ? 750 : 375);
        }
        return fbVarA;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m534a(int i) {
        if (i > 0) {
            int i2 = i * 1000;
            if (i2 > 604800000) {
                i2 = 604800000;
            }
            if (this.a == i2 && this.f828a) {
                return;
            }
            this.f828a = true;
            this.f824a = System.currentTimeMillis();
            this.a = i2;
            com.xiaomi.channel.commonutils.logger.b.c("enable dot duration = " + i2 + " start = " + this.f824a);
        }
    }

    synchronized void a(fa faVar) {
        this.f825a.a(faVar);
    }

    public synchronized void a(XMPushService xMPushService) {
        this.f826a = new fg(xMPushService);
        this.f827a = "";
        com.xiaomi.push.service.bv.a().a(new fi(this));
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m535a() {
        return this.f828a;
    }

    boolean b() {
        m531a();
        return this.f828a && this.f825a.m348a() > 0;
    }
}
