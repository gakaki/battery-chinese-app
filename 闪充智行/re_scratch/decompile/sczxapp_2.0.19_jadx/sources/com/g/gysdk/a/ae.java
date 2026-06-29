package com.g.gysdk.a;

import android.text.TextUtils;
import android.util.Pair;
import com.g.gysdk.a.ai;
import com.getui.gtc.base.http.Interceptor;
import com.getui.gtc.base.http.MediaType;
import com.getui.gtc.base.http.Request;
import com.getui.gtc.base.http.RequestBody;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.DHInterface.IApp;
import java.security.NoSuchAlgorithmException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ae {

    public static class a extends Pair<String, String> {
        public final boolean a;
        public final String b;

        private a(String str, String str2, String str3, boolean z) {
            super(str, str2);
            this.a = z;
            this.b = str3;
        }

        public static a a(String str, String str2, String str3) {
            return a(str, str2, str3, false);
        }

        public static a a(String str, String str2, String str3, boolean z) {
            if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3)) {
                return null;
            }
            return new a(str, str2, str3, z);
        }

        @Override // android.util.Pair
        public String toString() {
            return "Key{builtin=" + this.a + ", agent='" + this.b + "', appId=" + ((String) this.first) + ", appKey=" + ((String) this.second) + Operators.BLOCK_END;
        }
    }

    private static class b extends ai.b {
        protected b(boolean z) throws JSONException, NoSuchAlgorithmException {
            if (TextUtils.isEmpty(d.h)) {
                this.a.put("registerId", ae.b());
            }
            this.a.put("oaid", z ? "" : am.a("dim-2-1-5-1"));
            this.a.put("baseInfo", al.a().a(z));
        }
    }

    public static class c extends ai.d {
        private String b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f420c;
        private a d;
        private a e;
        private a f;
        private long g;

        private c(String str) throws JSONException {
            super(str);
            int iE = e();
            if (iE == 1000 || iE == 29001 || iE == 29002) {
                JSONObject jSONObject = f().getJSONObject("data");
                this.b = jSONObject.optString("gyuid", "");
                this.f420c = jSONObject.optString("cid", "");
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("ct");
                if (jSONObjectOptJSONObject != null) {
                    this.d = a.a(jSONObjectOptJSONObject.optString("id"), jSONObjectOptJSONObject.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObjectOptJSONObject.optString("agent", ax.CT.i));
                }
                JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("cu2");
                if (jSONObjectOptJSONObject2 != null) {
                    this.f = a.a(jSONObjectOptJSONObject2.optString("id"), jSONObjectOptJSONObject2.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObjectOptJSONObject2.optString("agent", ax.CU.i));
                }
                JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("cm");
                if (jSONObjectOptJSONObject3 != null) {
                    this.e = a.a(jSONObjectOptJSONObject3.optString("id"), jSONObjectOptJSONObject3.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObjectOptJSONObject3.optString("agent", ax.CM.i));
                }
                this.g = 2592000L;
                try {
                    this.g = jSONObject.optLong("parameterCacheTtl", 2592000L);
                } catch (Throwable th) {
                    ap.c("parameterCacheTtl", th);
                }
            }
        }

        public String a() {
            return this.b;
        }

        public a b() {
            return this.d;
        }

        public a c() {
            return this.f;
        }

        public a d() {
            return this.e;
        }

        @Override // com.g.gysdk.a.ai.d
        public /* bridge */ /* synthetic */ int e() {
            return super.e();
        }

        @Override // com.g.gysdk.a.ai.d
        public /* bridge */ /* synthetic */ JSONObject f() {
            return super.f();
        }

        @Override // com.g.gysdk.a.ai.c
        public /* bridge */ /* synthetic */ String g() {
            return super.g();
        }

        public long h() {
            return this.g;
        }
    }

    public static c a(boolean z) {
        try {
            Request.Builder builderTag = new Request.Builder().method("POST").body(RequestBody.create(MediaType.parse("application/json; charset=utf-8"), new b(z).toString())).tag("do register isLite=" + z);
            Interceptor interceptorA = d.a(true);
            builderTag.cryptInterceptor(interceptorA);
            return new c(ai.a("gy.as", interceptorA != null ? "/v2/gy/register" : "/v1/gy/inencrypt/register", builderTag, -1, null));
        } catch (Throwable th) {
            ap.e("register error", th);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b() {
        return "A-" + am.a("dim-2-1-1-1") + Operators.SUB + d.g + Operators.SUB + System.currentTimeMillis();
    }
}
