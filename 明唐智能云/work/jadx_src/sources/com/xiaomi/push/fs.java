package com.xiaomi.push;

import android.os.SystemClock;
import android.text.TextUtils;
import com.xiaomi.push.dx;
import com.xiaomi.push.fw;
import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.bg;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public class fs extends gd {
    private fn a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fo f854a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Thread f855a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private byte[] f856a;

    public fs(XMPushService xMPushService, fx fxVar) {
        super(xMPushService, fxVar);
    }

    private fl a(boolean z) {
        fr frVar = new fr();
        if (z) {
            frVar.a("1");
        }
        byte[] bArrM536a = fj.m536a();
        if (bArrM536a != null) {
            dx.j jVar = new dx.j();
            jVar.a(a.a(bArrM536a));
            frVar.a(jVar.a(), (String) null);
        }
        return frVar;
    }

    private void h() throws gh {
        try {
            this.a = new fn(this.f884a.getInputStream(), this, this.f869a);
            this.f854a = new fo(this.f884a.getOutputStream(), this);
            ft ftVar = new ft(this, "Blob Reader (" + this.b + ")");
            this.f855a = ftVar;
            ftVar.start();
        } catch (Exception e) {
            throw new gh("Error to init reader and writer", e);
        }
    }

    @Override // com.xiaomi.push.gd
    /* JADX INFO: renamed from: a */
    protected synchronized void mo570a() {
        h();
        this.f854a.a();
    }

    @Override // com.xiaomi.push.gd
    protected synchronized void a(int i, Exception exc) {
        if (this.a != null) {
            this.a.b();
            this.a = null;
        }
        if (this.f854a != null) {
            try {
                this.f854a.b();
            } catch (Exception e) {
                com.xiaomi.channel.commonutils.logger.b.a(e);
            }
            this.f854a = null;
            this.f856a = null;
            super.a(i, exc);
        } else {
            this.f856a = null;
            super.a(i, exc);
        }
    }

    void a(fl flVar) {
        if (flVar == null) {
            return;
        }
        if (flVar.m540a()) {
            com.xiaomi.channel.commonutils.logger.b.m235a("[Slim] RCV blob chid=" + flVar.a() + "; id=" + flVar.e() + "; errCode=" + flVar.b() + "; err=" + flVar.m544c());
        }
        if (flVar.a() == 0) {
            if ("PING".equals(flVar.m537a())) {
                com.xiaomi.channel.commonutils.logger.b.m235a("[Slim] RCV ping id=" + flVar.e());
                g();
            } else if ("CLOSE".equals(flVar.m537a())) {
                c(13, null);
            }
        }
        Iterator<fw.a> it = this.f873a.values().iterator();
        while (it.hasNext()) {
            it.next().a(flVar);
        }
    }

    @Override // com.xiaomi.push.fw
    @Deprecated
    public void a(gn gnVar) throws gh {
        b(fl.a(gnVar, (String) null));
    }

    @Override // com.xiaomi.push.fw
    public synchronized void a(bg.b bVar) {
        fk.a(bVar, c(), this);
    }

    @Override // com.xiaomi.push.fw
    public synchronized void a(String str, String str2) {
        fk.a(str, str2, this);
    }

    @Override // com.xiaomi.push.gd
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    protected void mo550a(boolean z) throws gh {
        if (this.f854a == null) {
            throw new gh("The BlobWriter is null.");
        }
        fl flVarA = a(z);
        com.xiaomi.channel.commonutils.logger.b.m235a("[Slim] SND ping id=" + flVarA.e());
        b(flVarA);
        f();
    }

    @Override // com.xiaomi.push.gd, com.xiaomi.push.fw
    public void a(fl[] flVarArr) throws gh {
        for (fl flVar : flVarArr) {
            b(flVar);
        }
    }

    @Override // com.xiaomi.push.fw
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean mo551a() {
        return true;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    synchronized byte[] m552a() {
        if (this.f856a == null && !TextUtils.isEmpty(this.f870a)) {
            String strM855a = com.xiaomi.push.service.bv.m855a();
            this.f856a = com.xiaomi.push.service.bp.a(this.f870a.getBytes(), (this.f870a.substring(this.f870a.length() / 2) + strM855a.substring(strM855a.length() / 2)).getBytes());
        }
        return this.f856a;
    }

    @Override // com.xiaomi.push.fw
    public void b(fl flVar) throws gh {
        fo foVar = this.f854a;
        if (foVar == null) {
            throw new gh("the writer is null.");
        }
        try {
            int iA = foVar.a(flVar);
            this.d = SystemClock.elapsedRealtime();
            String strF = flVar.f();
            if (!TextUtils.isEmpty(strF)) {
                hb.a(this.f869a, strF, iA, false, true, System.currentTimeMillis());
            }
            Iterator<fw.a> it = this.f876b.values().iterator();
            while (it.hasNext()) {
                it.next().a(flVar);
            }
        } catch (Exception e) {
            throw new gh(e);
        }
    }

    void b(gn gnVar) {
        if (gnVar == null) {
            return;
        }
        Iterator<fw.a> it = this.f873a.values().iterator();
        while (it.hasNext()) {
            it.next().a(gnVar);
        }
    }
}
