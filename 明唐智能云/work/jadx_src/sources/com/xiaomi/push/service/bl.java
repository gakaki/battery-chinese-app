package com.xiaomi.push.service;

import android.content.Context;
import android.net.Uri;
import android.os.Build;
import com.xiaomi.push.cv;
import com.xiaomi.push.dw;
import com.xiaomi.push.dx;
import com.xiaomi.push.ez;
import com.xiaomi.push.fh;
import com.xiaomi.push.fj;
import com.xiaomi.push.fw;
import com.xiaomi.push.gy;
import com.xiaomi.push.service.bv;
import java.io.IOException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class bl extends bv.a implements cv.a {
    private long a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private XMPushService f1403a;

    static class a implements cv.b {
        a() {
        }

        @Override // com.xiaomi.push.cv.b
        public String a(String str) throws IOException {
            Uri.Builder builderBuildUpon = Uri.parse(str).buildUpon();
            builderBuildUpon.appendQueryParameter("sdkver", String.valueOf(48));
            builderBuildUpon.appendQueryParameter("osver", String.valueOf(Build.VERSION.SDK_INT));
            builderBuildUpon.appendQueryParameter("os", gy.a(Build.MODEL + ":" + Build.VERSION.INCREMENTAL));
            builderBuildUpon.appendQueryParameter("mi", String.valueOf(com.xiaomi.push.v.a()));
            String string = builderBuildUpon.toString();
            com.xiaomi.channel.commonutils.logger.b.c("fetch bucket from : " + string);
            URL url = new URL(string);
            int port = url.getPort() == -1 ? 80 : url.getPort();
            try {
                long jCurrentTimeMillis = System.currentTimeMillis();
                String strA = com.xiaomi.push.bj.a(com.xiaomi.push.v.m894a(), url);
                fj.a(url.getHost() + ":" + port, (int) (System.currentTimeMillis() - jCurrentTimeMillis), null);
                return strA;
            } catch (IOException e) {
                fj.a(url.getHost() + ":" + port, -1, e);
                throw e;
            }
        }
    }

    static class b extends cv {
        protected b(Context context, com.xiaomi.push.cu cuVar, cv.b bVar, String str) {
            super(context, cuVar, bVar, str);
        }

        @Override // com.xiaomi.push.cv
        protected String a(ArrayList<String> arrayList, String str, String str2, boolean z) throws IOException {
            try {
                if (fh.m530a().m535a()) {
                    str2 = bv.m855a();
                }
                return super.a(arrayList, str, str2, z);
            } catch (IOException e) {
                fj.a(0, ez.GSLB_ERR.a(), 1, null, com.xiaomi.push.bj.c(a) ? 1 : 0);
                throw e;
            }
        }
    }

    bl(XMPushService xMPushService) {
        this.f1403a = xMPushService;
    }

    public static void a(XMPushService xMPushService) {
        bl blVar = new bl(xMPushService);
        bv.a().a(blVar);
        synchronized (cv.class) {
            cv.a(blVar);
            cv.a(xMPushService, null, new a(), MessageService.MSG_DB_READY_REPORT, "push", "2.2");
        }
    }

    @Override // com.xiaomi.push.cv.a
    public cv a(Context context, com.xiaomi.push.cu cuVar, cv.b bVar, String str) {
        return new b(context, cuVar, bVar, str);
    }

    @Override // com.xiaomi.push.service.bv.a
    public void a(dw.a aVar) {
    }

    @Override // com.xiaomi.push.service.bv.a
    public void a(dx.b bVar) {
        com.xiaomi.push.cr crVarB;
        if (bVar.m445b() && bVar.m444a() && System.currentTimeMillis() - this.a > com.heytap.mcssdk.constant.a.e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("fetch bucket :" + bVar.m444a());
            this.a = System.currentTimeMillis();
            cv cvVarA = cv.a();
            cvVarA.m402a();
            cvVarA.m405b();
            fw fwVarM796a = this.f1403a.m796a();
            if (fwVarM796a == null || (crVarB = cvVarA.b(fwVarM796a.m558a().c())) == null) {
                return;
            }
            ArrayList<String> arrayListM390a = crVarB.m390a();
            boolean z = true;
            Iterator<String> it = arrayListM390a.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                } else if (it.next().equals(fwVarM796a.mo559a())) {
                    z = false;
                    break;
                }
            }
            if (!z || arrayListM390a.isEmpty()) {
                return;
            }
            com.xiaomi.channel.commonutils.logger.b.m235a("bucket changed, force reconnect");
            this.f1403a.a(0, (Exception) null);
            this.f1403a.a(false);
        }
    }
}
