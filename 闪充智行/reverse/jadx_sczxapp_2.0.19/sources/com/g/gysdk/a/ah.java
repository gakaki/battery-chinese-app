package com.g.gysdk.a;

import com.getui.gtc.base.http.MediaType;
import com.getui.gtc.base.http.Request;
import com.getui.gtc.base.http.RequestBody;
import com.taobao.weex.ui.component.WXImage;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class ah {
    public static boolean a(a aVar) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("log", aVar.d());
            Request.Builder builderTag = new Request.Builder().method("POST").body(RequestBody.create(MediaType.parse("application/json; charset=utf-8"), jSONObject.toString())).tag("business log");
            builderTag.cryptInterceptor(d.a(false));
            String strA = ai.a("gy.bs", "/gylogcenter/json/gyps/v1/type2", builderTag, -1, null);
            if (WXImage.SUCCEED.equals(new JSONObject(strA).optString("errcode"))) {
                return true;
            }
            ap.e("uploadSync failed:" + strA);
            return false;
        } catch (Throwable th) {
            ap.e("business log error", th);
            return false;
        }
    }
}
