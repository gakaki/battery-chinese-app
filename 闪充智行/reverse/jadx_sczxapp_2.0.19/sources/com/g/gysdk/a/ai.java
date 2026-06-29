package com.g.gysdk.a;

import android.text.TextUtils;
import com.g.gysdk.a.aq;
import com.getui.gtc.base.crypt.CryptTools;
import com.getui.gtc.base.http.GtHttpClient;
import com.getui.gtc.base.http.LoggerInterceptor;
import com.getui.gtc.base.http.Request;
import io.dcloud.common.util.Md5Utils;
import java.security.NoSuchAlgorithmException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ai {
    private static final GtHttpClient a = new GtHttpClient.Builder().addInterceptor(new LoggerInterceptor(ap.a())).build();

    public interface a {
        boolean a(String str);
    }

    protected static abstract class b {
        protected JSONObject a;

        protected b() throws JSONException, NoSuchAlgorithmException {
            this.a = null;
            this.a = new JSONObject();
            if (!TextUtils.isEmpty(com.g.gysdk.a.d.h)) {
                this.a.put("gyuid", com.g.gysdk.a.d.h);
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            this.a.put(com.alipay.sdk.m.x.a.k, String.valueOf(jCurrentTimeMillis));
            this.a.put("sign", CryptTools.digestToHexString(Md5Utils.ALGORITHM, (com.g.gysdk.a.d.e + com.g.gysdk.a.d.b().a + jCurrentTimeMillis).getBytes()));
            this.a.put("gtsdkCid", am.a());
            this.a.put("oneId", am.b());
        }

        public String toString() {
            return this.a.toString();
        }
    }

    protected static abstract class c {
        private final JSONObject a;
        private final int b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final String f422c;

        protected c(String str) throws JSONException {
            this.f422c = str;
            JSONObject jSONObject = new JSONObject(str);
            this.a = jSONObject;
            this.b = jSONObject.optInt("errno", -1);
        }

        public String g() {
            return this.f422c;
        }

        protected int i() {
            return this.b;
        }

        protected JSONObject j() {
            return this.a;
        }
    }

    protected static abstract class d extends c {
        protected final JSONObject a;
        private final int b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final String f423c;

        protected d(String str) throws JSONException {
            super(str);
            if (i() != 0) {
                this.a = null;
                this.b = -1;
                this.f423c = "";
            } else {
                JSONObject jSONObject = j().getJSONObject("data");
                this.a = jSONObject;
                this.b = jSONObject.optInt("result", -1);
                this.f423c = jSONObject.optString("msg", "");
            }
        }

        public int e() {
            return this.b;
        }

        public JSONObject f() {
            return this.a;
        }
    }

    public interface e {
        void a(String str);

        void a(Throwable th);
    }

    /* JADX WARN: Code restructure failed: missing block: B:23:0x0091, code lost:
    
        com.g.gysdk.a.aj.b(r3, r6);
        com.g.gysdk.a.ap.a("requestSync success, confirmServer " + r3 + " = " + r6);
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x00b0, code lost:
    
        return r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(java.lang.String r3, java.lang.String r4, com.getui.gtc.base.http.Request.Builder r5, int r6, com.g.gysdk.a.ai.a r7) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 244
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.g.gysdk.a.ai.a(java.lang.String, java.lang.String, com.getui.gtc.base.http.Request$Builder, int, com.g.gysdk.a.ai$a):java.lang.String");
    }

    public static void a(final String str, final String str2, final Request.Builder builder, final int i, final a aVar, final e eVar) {
        aq.a(aq.b.Work, new Runnable() { // from class: com.g.gysdk.a.ai.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    String strA = ai.a(str, str2, builder, i, aVar);
                    e eVar2 = eVar;
                    if (eVar2 != null) {
                        eVar2.a(strA);
                    }
                } catch (Throwable th) {
                    ap.e("requestAsync error", th);
                    e eVar3 = eVar;
                    if (eVar3 != null) {
                        eVar3.a(th);
                    }
                }
            }
        });
    }

    private static boolean a(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("data") || jSONObject.has("errcode") || jSONObject.has("errmsg")) {
                return false;
            }
            return !jSONObject.has("errno");
        } catch (Throwable unused) {
            ap.c("needSwitchServer 数据结构不合法");
            return true;
        }
    }
}
