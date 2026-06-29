package com.g.gysdk.a;

import android.text.TextUtils;
import com.g.gysdk.a.ai;
import com.g.gysdk.a.d;
import com.getui.gtc.base.http.Interceptor;
import com.getui.gtc.base.http.MediaType;
import com.getui.gtc.base.http.Request;
import com.getui.gtc.base.http.RequestBody;
import io.dcloud.common.constant.AbsoluteConst;
import java.security.NoSuchAlgorithmException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class af {

    private static class a extends ai.b {
        protected a(String str, String str2, long j, ax axVar, String str3, String str4) throws JSONException, NoSuchAlgorithmException {
            this.a.put("oaid", am.a("dim-2-1-5-1"));
            this.a.put("baseInfo", al.a().a(false));
            this.a.put("operatorType", axVar.i);
            this.a.put("newOperatorType", axVar.g);
            this.a.put("lineImsi", "");
            this.a.put("operatorVersion", "v3");
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("processId", str);
            jSONObject.put(AbsoluteConst.JSON_SHARE_ACCESSTOKEN, str2);
            jSONObject.put("atExpiresIn", j);
            jSONObject.put("pm", com.g.gysdk.b.c(str4));
            if (!TextUtils.isEmpty(str3)) {
                jSONObject.put("authCode", str3);
            }
            this.a.put("ecountInfo", jSONObject);
        }
    }

    public static void a(String str, String str2, long j, ax axVar, String str3, String str4) {
        if (d.a(d.a.NOT_TOKEN_UPLOAD)) {
            ap.e("demo not token_upload");
            return;
        }
        try {
            Request.Builder builderTag = new Request.Builder().method("POST").body(RequestBody.create(MediaType.parse("application/json; charset=utf-8"), new a(str, str2, j, axVar, str3, str4).toString())).tag("upload login token");
            Interceptor interceptorA = d.a(true);
            builderTag.cryptInterceptor(interceptorA);
            ai.a("gy.as", interceptorA != null ? "/v1/gy/ct_login/token_upload" : "/v1/gy/inencrypt/ct_login/token_upload", builderTag, -1, null, new ai.e() { // from class: com.g.gysdk.a.af.1
                @Override // com.g.gysdk.a.ai.e
                public void a(String str5) {
                }

                @Override // com.g.gysdk.a.ai.e
                public void a(Throwable th) {
                }
            });
        } catch (Throwable th) {
            ap.e("upload login token error", th);
        }
    }
}
