package com.g.gysdk.a;

import android.os.Build;
import android.text.TextUtils;
import com.taobao.weex.common.WXConfig;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.Collection;
import java.util.HashSet;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class al {

    private static class a {
        private static final al a = new al();
    }

    public static al a() {
        return a.a;
    }

    private JSONObject b(boolean z) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(WXConfig.appName, d.b().b);
        jSONObject.put("pkgName", d.b().a);
        jSONObject.put("verCode", String.valueOf(d.b().d));
        jSONObject.put("verName", d.b().f424c);
        jSONObject.put("sdkVersion", d.f438c);
        jSONObject.put("signatures", d.b().e);
        jSONObject.put(AbsoluteConst.XML_CHANNEL, d.f);
        return jSONObject;
    }

    private JSONObject c(boolean z) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        String strA = z ? "" : am.a("dim-2-1-1-1");
        String strA2 = z ? "" : am.a("dim-2-1-1-3");
        String strA3 = z ? "" : am.a("dim-2-1-1-4");
        String strA4 = z ? "" : am.a("dim-2-1-2-1");
        String strA5 = z ? "" : am.a("dim-2-1-2-3");
        String strA6 = z ? "" : am.a("dim-2-1-2-4");
        String strA7 = z ? "" : am.a("dim-2-1-6-1");
        String strA8 = z ? "" : am.a("dim-2-1-6-3");
        String strA9 = z ? "" : am.a("dim-2-1-6-4");
        String strA10 = z ? "" : am.a("dim-2-1-7-1");
        String strA11 = z ? "" : am.a("dim-2-1-8-1");
        HashSet hashSet = new HashSet();
        if (!TextUtils.isEmpty(strA)) {
            hashSet.add(strA);
        }
        if (!TextUtils.isEmpty(strA2)) {
            hashSet.add(strA2);
        }
        if (!TextUtils.isEmpty(strA3)) {
            hashSet.add(strA3);
        }
        JSONArray jSONArray = new JSONArray((Collection) hashSet);
        HashSet hashSet2 = new HashSet();
        if (!TextUtils.isEmpty(strA4)) {
            hashSet2.add(strA4);
        }
        if (!TextUtils.isEmpty(strA5)) {
            hashSet2.add(strA5);
        }
        if (!TextUtils.isEmpty(strA6)) {
            hashSet2.add(strA6);
        }
        JSONArray jSONArray2 = new JSONArray((Collection) hashSet2);
        HashSet hashSet3 = new HashSet();
        if (!TextUtils.isEmpty(strA7)) {
            hashSet3.add(strA7);
        }
        if (!TextUtils.isEmpty(strA8)) {
            hashSet3.add(strA8);
        }
        if (!TextUtils.isEmpty(strA9)) {
            hashSet3.add(strA9);
        }
        JSONArray jSONArray3 = new JSONArray((Collection) hashSet3);
        jSONObject.put("androidId", strA10);
        jSONObject.put("masterImei", strA);
        jSONObject.put("imei", jSONArray);
        jSONObject.put("imsi", jSONArray2);
        jSONObject.put("iccid", jSONArray3);
        jSONObject.put("masterImsi", strA4);
        jSONObject.put("masterIccid", strA7);
        jSONObject.put("androidAdId", strA11);
        jSONObject.put("systemVersion", Build.VERSION.RELEASE);
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("brand", Build.BRAND);
        jSONObject2.put("vSdkInt", String.valueOf(Build.VERSION.SDK_INT));
        jSONObject2.put("model", Build.MODEL);
        jSONObject.put("build", jSONObject2);
        return jSONObject;
    }

    public JSONObject a(boolean z) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("appid", d.e);
        jSONObject.put("cid", d.g);
        jSONObject.put("phoneType", d.d);
        jSONObject.put("appInfo", b(z));
        jSONObject.put(com.alipay.sdk.m.t.e.p, c(z));
        jSONObject.put("sensor", new JSONArray());
        return jSONObject;
    }
}
