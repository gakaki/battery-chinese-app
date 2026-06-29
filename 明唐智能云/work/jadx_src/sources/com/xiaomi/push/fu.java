package com.xiaomi.push;

import com.xiaomi.mipush.sdk.Constants;
import com.xiaomi.push.dx;
import com.xiaomi.push.fw;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class fu implements gi {
    public static boolean a = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fw f858a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private SimpleDateFormat f861a = new SimpleDateFormat("hh:mm:ss aaa");

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private a f857a = null;
    private a b = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fz f859a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final String f860a = "[Slim] ";

    class a implements gb, gj {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        String f862a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f863a;

        a(boolean z) {
            this.f863a = true;
            this.f863a = z;
            this.f862a = z ? " RCV " : " Sent ";
        }

        @Override // com.xiaomi.push.gb
        public void a(fl flVar) {
            StringBuilder sb;
            String string;
            if (fu.a) {
                sb = new StringBuilder();
                sb.append("[Slim] ");
                sb.append(fu.this.f861a.format(new Date()));
                sb.append(this.f862a);
                string = flVar.toString();
            } else {
                sb = new StringBuilder();
                sb.append("[Slim] ");
                sb.append(fu.this.f861a.format(new Date()));
                sb.append(this.f862a);
                sb.append(" Blob [");
                sb.append(flVar.m537a());
                sb.append(Constants.ACCEPT_TIME_SEPARATOR_SP);
                sb.append(flVar.a());
                sb.append(Constants.ACCEPT_TIME_SEPARATOR_SP);
                sb.append(com.xiaomi.push.service.bd.a(flVar.e()));
                string = "]";
            }
            sb.append(string);
            com.xiaomi.channel.commonutils.logger.b.c(sb.toString());
            if (flVar == null || flVar.a() != 99999) {
                return;
            }
            String strM537a = flVar.m537a();
            fl flVar2 = null;
            if (!this.f863a) {
                if ("BIND".equals(strM537a)) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("build binded result for loopback.");
                    dx.d dVar = new dx.d();
                    dVar.a(true);
                    dVar.c("login success.");
                    dVar.b(com.taobao.agoo.a.a.b.JSON_SUCCESS);
                    dVar.a(com.taobao.agoo.a.a.b.JSON_SUCCESS);
                    fl flVar3 = new fl();
                    flVar3.a(dVar.a(), (String) null);
                    flVar3.a((short) 2);
                    flVar3.a(99999);
                    flVar3.a("BIND", (String) null);
                    flVar3.a(flVar.e());
                    flVar3.b((String) null);
                    flVar3.c(flVar.g());
                    flVar2 = flVar3;
                } else if (!"UBND".equals(strM537a) && "SECMSG".equals(strM537a)) {
                    fl flVar4 = new fl();
                    flVar4.a(99999);
                    flVar4.a("SECMSG", (String) null);
                    flVar4.c(flVar.g());
                    flVar4.a(flVar.e());
                    flVar4.a(flVar.m539a());
                    flVar4.b(flVar.f());
                    flVar4.a(flVar.m542a(com.xiaomi.push.service.bg.a().a(String.valueOf(99999), flVar.g()).h), (String) null);
                    flVar2 = flVar4;
                }
            }
            if (flVar2 != null) {
                for (Map.Entry<gb, fw.a> entry : fu.this.f858a.m560a().entrySet()) {
                    if (fu.this.f857a != entry.getKey()) {
                        entry.getValue().a(flVar2);
                    }
                }
            }
        }

        @Override // com.xiaomi.push.gb
        public void a(gn gnVar) {
            StringBuilder sb;
            String strMo575a;
            if (fu.a) {
                sb = new StringBuilder();
                sb.append("[Slim] ");
                sb.append(fu.this.f861a.format(new Date()));
                sb.append(this.f862a);
                sb.append(" PKT ");
                strMo575a = gnVar.mo575a();
            } else {
                sb = new StringBuilder();
                sb.append("[Slim] ");
                sb.append(fu.this.f861a.format(new Date()));
                sb.append(this.f862a);
                sb.append(" PKT [");
                sb.append(gnVar.k());
                sb.append(Constants.ACCEPT_TIME_SEPARATOR_SP);
                sb.append(gnVar.j());
                strMo575a = "]";
            }
            sb.append(strMo575a);
            com.xiaomi.channel.commonutils.logger.b.c(sb.toString());
        }

        @Override // com.xiaomi.push.gj
        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean mo555a(gn gnVar) {
            return true;
        }
    }

    public fu(fw fwVar) {
        this.f858a = null;
        this.f858a = fwVar;
        a();
    }

    private void a() {
        this.f857a = new a(true);
        this.b = new a(false);
        fw fwVar = this.f858a;
        a aVar = this.f857a;
        fwVar.a(aVar, aVar);
        fw fwVar2 = this.f858a;
        a aVar2 = this.b;
        fwVar2.b(aVar2, aVar2);
        this.f859a = new fv(this);
    }
}
