package com.g.gysdk.a;

import com.g.gysdk.a.ae;
import com.g.gysdk.a.ai;
import com.getui.gtc.base.http.Interceptor;
import com.getui.gtc.base.http.MediaType;
import com.getui.gtc.base.http.Request;
import com.getui.gtc.base.http.RequestBody;
import io.dcloud.common.DHInterface.IApp;
import java.security.NoSuchAlgorithmException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ad {

    private static class a extends ai.b {
        protected a(boolean z) throws JSONException, NoSuchAlgorithmException {
            this.a.put("oaid", z ? "" : am.a("dim-2-1-5-1"));
            this.a.put("baseInfo", al.a().a(z));
        }
    }

    public static class b extends ai.d {
        private ae.a b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private ae.a f419c;
        private ae.a d;
        private long e;

        private b(String str) throws JSONException {
            super(str);
            if (e() != 20000) {
                return;
            }
            JSONObject jSONObject = f().getJSONObject("data");
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("ct");
            if (jSONObjectOptJSONObject != null) {
                this.b = ae.a.a(jSONObjectOptJSONObject.optString("id"), jSONObjectOptJSONObject.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObjectOptJSONObject.optString("agent", ax.CT.i));
            }
            JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("cu2");
            if (jSONObjectOptJSONObject2 != null) {
                this.d = ae.a.a(jSONObjectOptJSONObject2.optString("id"), jSONObjectOptJSONObject2.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObjectOptJSONObject2.optString("agent", ax.CU.i));
            }
            JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("cm");
            if (jSONObjectOptJSONObject3 != null) {
                this.f419c = ae.a.a(jSONObjectOptJSONObject3.optString("id"), jSONObjectOptJSONObject3.optString(IApp.ConfigProperty.CONFIG_KEY), jSONObjectOptJSONObject3.optString("agent", ax.CM.i));
            }
            this.e = 2592000L;
            try {
                this.e = jSONObject.optLong("parameterCacheTtl", 2592000L);
            } catch (Throwable th) {
                ap.c("parameterCacheTtl", th);
            }
        }

        public ae.a a() {
            return this.b;
        }

        public ae.a b() {
            return this.d;
        }

        public ae.a c() {
            return this.f419c;
        }

        public long d() {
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
    }

    public static b a() {
        try {
            Request.Builder builderTag = new Request.Builder().method("POST").body(RequestBody.create(MediaType.parse("application/json; charset=utf-8"), new a(true).toString())).tag("do get_menukey");
            Interceptor interceptorA = d.a(true);
            builderTag.cryptInterceptor(interceptorA);
            return new b(ai.a("gy.as", interceptorA != null ? "/v1/gy/ct_login/get_menukey" : "/v1/gy/inencrypt/ct_login/get_menukey", builderTag, -1, null));
        } catch (Throwable th) {
            ap.e("get_menukey error", th);
            return null;
        }
    }
}
