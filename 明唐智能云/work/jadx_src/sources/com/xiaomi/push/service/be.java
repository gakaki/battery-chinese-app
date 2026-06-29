package com.xiaomi.push.service;

import android.text.TextUtils;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.taobao.accs.utl.BaseMonitor;
import com.xiaomi.push.cv;
import com.xiaomi.push.df;
import com.xiaomi.push.dx;
import com.xiaomi.push.ez;
import com.xiaomi.push.fj;
import com.xiaomi.push.fl;
import com.xiaomi.push.fx;
import com.xiaomi.push.gk;
import com.xiaomi.push.gl;
import com.xiaomi.push.gm;
import com.xiaomi.push.gn;
import com.xiaomi.push.hb;
import com.xiaomi.push.service.bg;
import java.util.Date;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class be {
    private XMPushService a;

    be(XMPushService xMPushService) {
        this.a = xMPushService;
    }

    private void a(gk gkVar) {
        String strC = gkVar.c();
        if (TextUtils.isEmpty(strC)) {
            return;
        }
        String[] strArrSplit = strC.split(";");
        com.xiaomi.push.cr crVarA = cv.a().a(fx.a(), false);
        if (crVarA == null || strArrSplit.length <= 0) {
            return;
        }
        crVarA.a(strArrSplit);
        this.a.a(20, (Exception) null);
        this.a.a(true);
    }

    private void b(gn gnVar) {
        bg.b bVarA;
        String strL = gnVar.l();
        String strK = gnVar.k();
        if (TextUtils.isEmpty(strL) || TextUtils.isEmpty(strK) || (bVarA = bg.a().a(strK, strL)) == null) {
            return;
        }
        hb.a(this.a, bVarA.f1394a, hb.a(gnVar.mo575a()), true, true, System.currentTimeMillis());
    }

    private void c(fl flVar) {
        bg.b bVarA;
        String strG = flVar.g();
        String string = Integer.toString(flVar.a());
        if (TextUtils.isEmpty(strG) || TextUtils.isEmpty(string) || (bVarA = bg.a().a(string, strG)) == null) {
            return;
        }
        hb.a(this.a, bVarA.f1394a, flVar.c(), true, true, System.currentTimeMillis());
    }

    public void a(fl flVar) {
        if (5 != flVar.a()) {
            c(flVar);
        }
        try {
            b(flVar);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a("handle Blob chid = " + flVar.a() + " cmd = " + flVar.m537a() + " packetid = " + flVar.e() + " failure ", e);
        }
    }

    public void a(gn gnVar) {
        if (!"5".equals(gnVar.k())) {
            b(gnVar);
        }
        String strK = gnVar.k();
        if (TextUtils.isEmpty(strK)) {
            strK = "1";
            gnVar.l("1");
        }
        if (strK.equals(MessageService.MSG_DB_READY_REPORT)) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Received wrong packet with chid = 0 : " + gnVar.mo575a());
        }
        if (gnVar instanceof gl) {
            gk gkVarA = gnVar.a("kick");
            if (gkVarA != null) {
                String strL = gnVar.l();
                String strA = gkVarA.a("type");
                String strA2 = gkVarA.a("reason");
                com.xiaomi.channel.commonutils.logger.b.m235a("kicked by server, chid=" + strK + " res=" + bg.b.a(strL) + " type=" + strA + " reason=" + strA2);
                if (!"wait".equals(strA)) {
                    this.a.a(strK, strL, 3, strA2, strA);
                    bg.a().m848a(strK, strL);
                    return;
                }
                bg.b bVarA = bg.a().a(strK, strL);
                if (bVarA != null) {
                    this.a.a(bVarA);
                    bVarA.a(bg.c.unbind, 3, 0, strA2, strA);
                    return;
                }
                return;
            }
        } else if (gnVar instanceof gm) {
            gm gmVar = (gm) gnVar;
            if ("redir".equals(gmVar.b())) {
                gk gkVarA2 = gmVar.a(DispatchConstants.HOSTS);
                if (gkVarA2 != null) {
                    a(gkVarA2);
                    return;
                }
                return;
            }
        }
        this.a.m801b().a(this.a, strK, gnVar);
    }

    public void b(fl flVar) {
        StringBuilder sb;
        String strM484a;
        String string;
        bg.c cVar;
        int i;
        int i2;
        String strM537a = flVar.m537a();
        if (flVar.a() != 0) {
            String string2 = Integer.toString(flVar.a());
            if (!"SECMSG".equals(flVar.m537a())) {
                if (!"BIND".equals(strM537a)) {
                    if ("KICK".equals(strM537a)) {
                        dx.g gVarA = dx.g.a(flVar.m541a());
                        String strG = flVar.g();
                        String strM479a = gVarA.m479a();
                        String strM481b = gVarA.m481b();
                        com.xiaomi.channel.commonutils.logger.b.m235a("kicked by server, chid=" + string2 + " res= " + bg.b.a(strG) + " type=" + strM479a + " reason=" + strM481b);
                        if (!"wait".equals(strM479a)) {
                            this.a.a(string2, strG, 3, strM481b, strM479a);
                            bg.a().m848a(string2, strG);
                            return;
                        }
                        bg.b bVarA = bg.a().a(string2, strG);
                        if (bVarA != null) {
                            this.a.a(bVarA);
                            bVarA.a(bg.c.unbind, 3, 0, strM481b, strM479a);
                            return;
                        }
                        return;
                    }
                    return;
                }
                dx.d dVarA = dx.d.a(flVar.m541a());
                String strG2 = flVar.g();
                bg.b bVarA2 = bg.a().a(string2, strG2);
                if (bVarA2 == null) {
                    return;
                }
                if (dVarA.m458a()) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("SMACK: channel bind succeeded, chid=" + flVar.a());
                    bVarA2.a(bg.c.binded, 1, 0, (String) null, (String) null);
                    return;
                }
                String strM457a = dVarA.m457a();
                if (BaseMonitor.ALARM_POINT_AUTH.equals(strM457a)) {
                    if ("invalid-sig".equals(dVarA.m459b())) {
                        com.xiaomi.channel.commonutils.logger.b.m235a("SMACK: bind error invalid-sig token = " + bVarA2.c + " sec = " + bVarA2.h);
                        fj.a(0, ez.BIND_INVALID_SIG.a(), 1, null, 0);
                    }
                    cVar = bg.c.unbind;
                    i = 1;
                    i2 = 5;
                } else {
                    if (!"cancel".equals(strM457a)) {
                        if ("wait".equals(strM457a)) {
                            this.a.a(bVarA2);
                            bVarA2.a(bg.c.unbind, 1, 7, dVarA.m459b(), strM457a);
                        }
                        string = "SMACK: channel bind failed, chid=" + string2 + " reason=" + dVarA.m459b();
                        com.xiaomi.channel.commonutils.logger.b.m235a(string);
                    }
                    cVar = bg.c.unbind;
                    i = 1;
                    i2 = 7;
                }
                bVarA2.a(cVar, i, i2, dVarA.m459b(), strM457a);
                bg.a().m848a(string2, strG2);
                string = "SMACK: channel bind failed, chid=" + string2 + " reason=" + dVarA.m459b();
                com.xiaomi.channel.commonutils.logger.b.m235a(string);
            }
            if (!flVar.m540a()) {
                this.a.m801b().a(this.a, string2, flVar);
                return;
            }
            sb = new StringBuilder();
            sb.append("Recv SECMSG errCode = ");
            sb.append(flVar.b());
            sb.append(" errStr = ");
            strM484a = flVar.m544c();
        } else {
            if ("PING".equals(strM537a)) {
                byte[] bArrM541a = flVar.m541a();
                if (bArrM541a != null && bArrM541a.length > 0) {
                    dx.j jVarA = dx.j.a(bArrM541a);
                    if (jVarA.m492b()) {
                        bv.a().a(jVarA.m490a());
                    }
                }
                if (!"com.xiaomi.xmsf".equals(this.a.getPackageName())) {
                    this.a.m798a();
                }
                if ("1".equals(flVar.e())) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("received a server ping");
                } else {
                    fj.b();
                }
                this.a.m802b();
                return;
            }
            if ("SYNC".equals(strM537a)) {
                if ("CONF".equals(flVar.m543b())) {
                    bv.a().a(dx.b.a(flVar.m541a()));
                    return;
                }
                if (TextUtils.equals("U", flVar.m543b())) {
                    dx.k kVarA = dx.k.a(flVar.m541a());
                    df.a(this.a).a(kVarA.m494a(), kVarA.m497b(), new Date(kVarA.m493a()), new Date(kVarA.m496b()), kVarA.c() * 1024, kVarA.e());
                    fl flVar2 = new fl();
                    flVar2.a(0);
                    flVar2.a(flVar.m537a(), "UCA");
                    flVar2.a(flVar.e());
                    XMPushService xMPushService = this.a;
                    xMPushService.a(new bt(xMPushService, flVar2));
                    return;
                }
                if (!TextUtils.equals("P", flVar.m543b())) {
                    return;
                }
                dx.i iVarA = dx.i.a(flVar.m541a());
                fl flVar3 = new fl();
                flVar3.a(0);
                flVar3.a(flVar.m537a(), "PCA");
                flVar3.a(flVar.e());
                dx.i iVar = new dx.i();
                if (iVarA.m488a()) {
                    iVar.a(iVarA.m487a());
                }
                flVar3.a(iVar.a(), (String) null);
                XMPushService xMPushService2 = this.a;
                xMPushService2.a(new bt(xMPushService2, flVar3));
                sb = new StringBuilder();
                sb.append("ACK msgP: id = ");
                strM484a = flVar.e();
            } else {
                if (!"NOTIFY".equals(flVar.m537a())) {
                    return;
                }
                dx.h hVarA = dx.h.a(flVar.m541a());
                sb = new StringBuilder();
                sb.append("notify by server err = ");
                sb.append(hVarA.c());
                sb.append(" desc = ");
                strM484a = hVarA.m484a();
            }
        }
        sb.append(strM484a);
        string = sb.toString();
        com.xiaomi.channel.commonutils.logger.b.m235a(string);
    }
}
