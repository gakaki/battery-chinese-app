package com.cmic.gen.sdk.auth;

import android.content.Context;
import android.os.Handler;
import android.os.SystemClock;
import android.text.TextUtils;
import com.cmic.gen.sdk.e.e;
import com.cmic.gen.sdk.e.h;
import com.cmic.gen.sdk.e.j;
import com.cmic.gen.sdk.e.k;
import com.cmic.gen.sdk.e.m;
import com.cmic.gen.sdk.e.n;
import com.cmic.gen.sdk.e.o;
import com.cmic.gen.sdk.e.q;
import com.cmic.gen.sdk.e.r;
import com.taobao.weex.common.WXModule;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class c {
    public static final String SDK_VERSION = "quick_login_android_5.9.4";
    private static c f;
    protected final com.cmic.gen.sdk.auth.a a;
    protected final Context b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected long f373c;
    protected final Handler d;
    protected String e;
    private final Object g;

    protected class a implements Runnable {
        private final com.cmic.gen.sdk.a b;

        a(com.cmic.gen.sdk.a aVar) {
            this.b = aVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            JSONObject jSONObjectA = d.a("200023", "登录超时");
            c.this.callBackResult(jSONObjectA.optString(WXModule.RESULT_CODE, "200023"), jSONObjectA.optString("desc", "登录超时"), this.b, jSONObjectA);
        }
    }

    c(Context context) {
        this.f373c = 8000L;
        this.g = new Object();
        Context applicationContext = context.getApplicationContext();
        this.b = applicationContext;
        this.d = new Handler(applicationContext.getMainLooper());
        this.a = com.cmic.gen.sdk.auth.a.a(applicationContext);
        r.a(applicationContext);
        k.a(applicationContext);
        j.a(applicationContext);
        n.a(new n.a() { // from class: com.cmic.gen.sdk.auth.c.1
            @Override // com.cmic.gen.sdk.e.n.a
            protected void a() {
                String strB = k.b("AID", "");
                com.cmic.gen.sdk.e.c.b("AuthnHelperCore", "aid = " + strB);
                if (TextUtils.isEmpty(strB)) {
                    c.this.a();
                }
                com.cmic.gen.sdk.e.c.b("AuthnHelperCore", com.cmic.gen.sdk.e.b.a(c.this.b, true) ? "生成androidkeystore成功" : "生成androidkeystore失败");
            }
        });
    }

    private c(Context context, String str) {
        this(context);
        this.e = str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a() {
        String str = "%" + q.b();
        com.cmic.gen.sdk.e.c.b("AuthnHelperCore", "generate aid = " + str);
        k.a("AID", str);
    }

    private void a(final Context context, final String str, final com.cmic.gen.sdk.a aVar) {
        n.a(new n.a() { // from class: com.cmic.gen.sdk.auth.c.7
            @Override // com.cmic.gen.sdk.e.n.a
            protected void a() {
                if ("200023".equals(str)) {
                    SystemClock.sleep(8000L);
                }
                new com.cmic.gen.sdk.d.d().a(context, str, aVar);
            }
        });
    }

    public static c getInstance(Context context) {
        if (f == null) {
            synchronized (c.class) {
                if (f == null) {
                    f = new c(context);
                }
            }
        }
        return f;
    }

    public static c getInstance(Context context, String str) {
        if (f == null) {
            synchronized (c.class) {
                if (f == null) {
                    f = new c(context, str);
                }
            }
        }
        return f;
    }

    public static void setDebugMode(boolean z) {
        com.cmic.gen.sdk.e.c.a(z);
    }

    protected com.cmic.gen.sdk.a a(GenTokenListener genTokenListener) {
        com.cmic.gen.sdk.a aVar = new com.cmic.gen.sdk.a(64);
        String strC = q.c();
        aVar.a(new com.cmic.gen.sdk.d.b());
        aVar.a("traceId", strC);
        com.cmic.gen.sdk.e.c.a("traceId", strC);
        if (genTokenListener != null) {
            e.a(strC, genTokenListener);
        }
        return aVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void a(com.cmic.gen.sdk.a aVar) {
        final a aVar2 = new a(aVar);
        this.d.postDelayed(aVar2, this.f373c);
        this.a.a(aVar, new b() { // from class: com.cmic.gen.sdk.auth.c.5
            @Override // com.cmic.gen.sdk.auth.b
            public void a(String str, String str2, com.cmic.gen.sdk.a aVar3, JSONObject jSONObject) {
                c.this.d.removeCallbacks(aVar2);
                c.this.callBackResult(str, str2, aVar3, jSONObject);
            }
        });
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x010b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected boolean a(com.cmic.gen.sdk.a r10, java.lang.String r11, java.lang.String r12, java.lang.String r13, int r14, com.cmic.gen.sdk.auth.GenTokenListener r15) {
        /*
            Method dump skipped, instruction units count: 457
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.cmic.gen.sdk.auth.c.a(com.cmic.gen.sdk.a, java.lang.String, java.lang.String, java.lang.String, int, com.cmic.gen.sdk.auth.GenTokenListener):boolean");
    }

    public void callBackResult(String str, String str2, com.cmic.gen.sdk.a aVar, JSONObject jSONObject) {
        try {
            String strB = aVar.b("traceId");
            final int iB = aVar.b("SDKRequestCode", -1);
            if (e.a(strB)) {
                return;
            }
            synchronized (this) {
                final GenTokenListener genTokenListenerC = e.c(strB);
                if (jSONObject == null || !jSONObject.optBoolean("keepListener", false)) {
                    e.b(strB);
                }
                if (genTokenListenerC == null) {
                    return;
                }
                aVar.a("systemEndTime", SystemClock.elapsedRealtime());
                aVar.a("endtime", o.a());
                int iC = aVar.c("logintype");
                if (jSONObject == null) {
                    jSONObject = d.a(str, str2);
                }
                final JSONObject jSONObjectA = iC == 3 ? d.a(str, aVar, jSONObject) : d.a(str, str2, aVar, jSONObject);
                jSONObjectA.put("traceId", strB);
                jSONObjectA.put("scripExpiresIn", String.valueOf(h.a()));
                this.d.post(new Runnable() { // from class: com.cmic.gen.sdk.auth.c.6
                    @Override // java.lang.Runnable
                    public void run() {
                        genTokenListenerC.onGetTokenComplete(iB, jSONObjectA);
                    }
                });
                com.cmic.gen.sdk.a.c.a(this.b).a(aVar);
                if (aVar.b().j() || q.a(aVar.b())) {
                    return;
                }
                a(this.b, str, aVar);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void delScrip() {
        try {
            h.a(true, true);
            com.cmic.gen.sdk.e.c.b("AuthnHelperCore", "删除scrip");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public JSONObject getNetworkType(Context context) {
        JSONObject jSONObject = new JSONObject();
        try {
            try {
                boolean zA = m.a(this.b);
                com.cmic.gen.sdk.b.a.a().a(context, zA);
                String strA = j.a().a((String) null);
                int iA = m.a(context, zA, new com.cmic.gen.sdk.a(1));
                jSONObject.put("operatortype", strA);
                jSONObject.put("networktype", iA + "");
                StringBuilder sb = new StringBuilder("网络类型: ");
                sb.append(iA);
                com.cmic.gen.sdk.e.c.b("AuthnHelperCore", sb.toString());
                com.cmic.gen.sdk.e.c.b("AuthnHelperCore", "运营商类型: " + strA);
                return jSONObject;
            } catch (Exception unused) {
                jSONObject.put("errorDes", "发生未知错误");
                return jSONObject;
            }
        } catch (JSONException e) {
            e.printStackTrace();
            return jSONObject;
        }
    }

    public void getPhoneInfo(final String str, final String str2, final GenTokenListener genTokenListener) {
        final com.cmic.gen.sdk.a aVarA = a(genTokenListener);
        n.a(new n.a(this.b, aVarA) { // from class: com.cmic.gen.sdk.auth.c.4
            @Override // com.cmic.gen.sdk.e.n.a
            protected void a() {
                if (c.this.a(aVarA, str, str2, "preGetMobile", 3, genTokenListener)) {
                    c.this.a(aVarA);
                }
            }
        });
    }

    public void loginAuth(final String str, final String str2, final GenTokenListener genTokenListener) {
        final com.cmic.gen.sdk.a aVarA = a(genTokenListener);
        n.a(new n.a(this.b, aVarA) { // from class: com.cmic.gen.sdk.auth.c.2
            @Override // com.cmic.gen.sdk.e.n.a
            protected void a() {
                if (c.this.a(aVarA, str, str2, "loginAuth", 1, genTokenListener)) {
                    c.this.a(aVarA);
                }
            }
        });
    }

    public void mobileAuth(final String str, final String str2, final GenTokenListener genTokenListener) {
        final com.cmic.gen.sdk.a aVarA = a(genTokenListener);
        n.a(new n.a(this.b, aVarA) { // from class: com.cmic.gen.sdk.auth.c.3
            @Override // com.cmic.gen.sdk.e.n.a
            protected void a() {
                if (c.this.a(aVarA, str, str2, "mobileAuth", 0, genTokenListener)) {
                    c.this.a(aVarA);
                }
            }
        });
    }

    public void setOverTime(long j) {
        this.f373c = j;
    }
}
