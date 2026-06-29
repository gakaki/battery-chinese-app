package com.cmic.gen.sdk.auth;

import android.content.Context;
import com.cmic.gen.sdk.b;
import com.cmic.gen.sdk.e.l;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static a f371c;
    private final com.cmic.gen.sdk.c.c.a a = com.cmic.gen.sdk.c.c.a.a();
    private final Context b;

    private a(Context context) {
        this.b = context.getApplicationContext();
    }

    public static a a(Context context) {
        if (f371c == null) {
            synchronized (a.class) {
                if (f371c == null) {
                    f371c = new a(context);
                }
            }
        }
        return f371c;
    }

    private void a(com.cmic.gen.sdk.a aVar) {
        String packageName = this.b.getPackageName();
        String strA = com.cmic.gen.sdk.e.d.a(l.a(this.b, packageName));
        aVar.a("apppackage", packageName);
        aVar.a("appsign", strA);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:29:0x009b  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00ee  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.cmic.gen.sdk.a r21, com.cmic.gen.sdk.auth.b r22, java.lang.String r23, java.lang.String r24, org.json.JSONObject r25) {
        /*
            Method dump skipped, instruction units count: 286
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.cmic.gen.sdk.auth.a.a(com.cmic.gen.sdk.a, com.cmic.gen.sdk.auth.b, java.lang.String, java.lang.String, org.json.JSONObject):void");
    }

    private void b(com.cmic.gen.sdk.a aVar) {
        byte[] bytes = new byte[0];
        if (aVar.b("use2048PublicKey", false)) {
            com.cmic.gen.sdk.e.c.a("AuthnBusiness", "使用2048公钥对应的对称秘钥生成方式");
            bytes = com.cmic.gen.sdk.e.a.a();
        } else {
            com.cmic.gen.sdk.e.c.a("AuthnBusiness", "使用1024公钥对应的对称秘钥生成方式");
            try {
                bytes = UUID.randomUUID().toString().substring(0, 16).getBytes("utf-8");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        byte[] bArrA = com.cmic.gen.sdk.e.a.a();
        aVar.a(b.a.a, bytes);
        aVar.a(b.a.b, bArrA);
        aVar.a("authType", "3");
    }

    public void a(com.cmic.gen.sdk.a aVar, b bVar) {
        com.cmic.gen.sdk.e.c.b("AuthnBusiness", "LoginCheck method start");
        int iC = aVar.c("logintype");
        if (!aVar.b("isCacheScrip", false)) {
            b(aVar, bVar);
            return;
        }
        String strB = aVar.b("securityphone", "");
        if (iC == 3) {
            bVar.a("103000", AbsoluteConst.TRUE, aVar, d.a(strB));
        } else {
            b(aVar, bVar);
        }
    }

    public void b(final com.cmic.gen.sdk.a aVar, final b bVar) {
        String str;
        com.cmic.gen.sdk.e.c.b("AuthnBusiness", "getScripAndToken start");
        boolean zB = aVar.b("isGotScrip", false);
        com.cmic.gen.sdk.e.c.b("AuthnBusiness", "isGotScrip = " + zB);
        if (!zB) {
            a(aVar);
            if (!aVar.b("isCacheScrip", false)) {
                b(aVar);
                if (aVar.c("networktype") == 3 && !"loginAuth".equals(aVar.b("loginMethod")) && aVar.c("logintype") != 3) {
                    aVar.a("isRisk", true);
                }
            }
            if (aVar.c("logintype") != 1) {
                str = aVar.c("logintype") == 0 ? "50" : "200";
            }
            aVar.a("userCapaid", str);
        }
        this.a.a(aVar, new com.cmic.gen.sdk.c.c.d() { // from class: com.cmic.gen.sdk.auth.a.1
            @Override // com.cmic.gen.sdk.c.c.d
            public void a(String str2, String str3, JSONObject jSONObject) {
                a.this.a(aVar, bVar, str2, str3, jSONObject);
            }
        });
    }
}
