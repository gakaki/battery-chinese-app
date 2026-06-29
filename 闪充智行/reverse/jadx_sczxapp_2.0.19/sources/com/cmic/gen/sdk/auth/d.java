package com.cmic.gen.sdk.auth;

import android.text.TextUtils;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.constant.AbsoluteConst;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class d {
    static JSONObject a(String str) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(WXModule.RESULT_CODE, "103000");
            jSONObject.put("desc", AbsoluteConst.TRUE);
            return jSONObject;
        } catch (JSONException e) {
            e.printStackTrace();
            return jSONObject;
        }
    }

    static JSONObject a(String str, com.cmic.gen.sdk.a aVar, JSONObject jSONObject) {
        String[] strArr = {"未知", "移动", "联通", "电信"};
        try {
            String strB = aVar.b("operatortype", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            jSONObject.put("operatorType", (WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(strB) || TextUtils.isEmpty(strB)) ? "103000".equals(str) ? strArr[1] : strArr[0] : strArr[Integer.parseInt(strB)]);
            return jSONObject;
        } catch (Exception e) {
            e.printStackTrace();
            return jSONObject;
        }
    }

    public static JSONObject a(String str, String str2) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(WXModule.RESULT_CODE, str);
            jSONObject.put("desc", str2);
            return jSONObject;
        } catch (Exception e) {
            e.printStackTrace();
            return jSONObject;
        }
    }

    static JSONObject a(String str, String str2, com.cmic.gen.sdk.a aVar, JSONObject jSONObject) {
        String str3;
        String str4;
        String str5;
        String str6 = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        JSONObject jSONObject2 = new JSONObject();
        try {
            int i = Integer.parseInt(aVar.b("authType", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT));
            int iC = aVar.c("networktype");
            if (i == 3) {
                if (iC == 3) {
                    str4 = "WIFI下网关鉴权";
                    str5 = "1";
                } else {
                    str4 = "网关鉴权";
                    str5 = "2";
                }
                String str7 = str5;
                str3 = str4;
                str6 = str7;
            } else {
                str3 = "其他";
            }
            jSONObject2.put(WXModule.RESULT_CODE, str);
            jSONObject2.put("authType", str6);
            jSONObject2.put("authTypeDes", str3);
            if ("103000".equals(str)) {
                if (1 == aVar.c("logintype")) {
                    jSONObject2.put("openId", aVar.b("openId"));
                    jSONObject2.put("securityphone", aVar.b("securityphone"));
                }
                jSONObject2.put(BindingXConstants.KEY_TOKEN, jSONObject.optString(BindingXConstants.KEY_TOKEN));
                jSONObject2.put("tokenExpiresIn", jSONObject.optString("tokenExpiresIn"));
            } else {
                jSONObject2.put("desc", str2);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        com.cmic.gen.sdk.e.c.b("AuthnResult", "返回参数:" + jSONObject2.toString());
        return jSONObject2;
    }

    static JSONObject b(String str, String str2) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(WXModule.RESULT_CODE, str);
            jSONObject.put("desc", str2);
            return jSONObject;
        } catch (JSONException e) {
            e.printStackTrace();
            return jSONObject;
        }
    }
}
