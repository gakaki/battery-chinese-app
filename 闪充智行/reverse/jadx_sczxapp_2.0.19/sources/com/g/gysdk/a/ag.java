package com.g.gysdk.a;

import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.g.gysdk.a.ai;
import com.getui.gtc.base.http.Interceptor;
import com.getui.gtc.base.http.MediaType;
import com.getui.gtc.base.http.Request;
import com.getui.gtc.base.http.RequestBody;
import java.security.NoSuchAlgorithmException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ag {

    private static class a extends ai.b {
        protected a(String str, String str2, ax axVar, String str3) throws JSONException, NoSuchAlgorithmException {
            this.a.put("baseInfo", al.a().a(false));
            this.a.put("phone", str);
            this.a.put(BindingXConstants.KEY_TOKEN, str2);
            this.a.put("operatorType", axVar.i);
            this.a.put("newOperatorType", axVar.g);
            this.a.put("operatorVersion", "v3");
            this.a.put("processId", str3);
        }
    }

    public static class b extends ai.d {
        private b(String str) throws JSONException {
            super(str);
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

    public static b a(String str, String str2, ax axVar, String str3) {
        try {
            Request.Builder builderTag = new Request.Builder().method("POST").body(RequestBody.create(MediaType.parse("application/json; charset=utf-8"), new a(str, str2, axVar, str3).toString())).tag("pn verify");
            Interceptor interceptorA = d.a(true);
            builderTag.cryptInterceptor(interceptorA);
            return new b(ai.a("gy.as", interceptorA != null ? "/v1/gy/ct_login/token_validate" : "/v1/gy/inencrypt/ct_login/token_validate", builderTag, -1, null));
        } catch (Throwable th) {
            ap.e("pn verify error", th);
            return null;
        }
    }
}
