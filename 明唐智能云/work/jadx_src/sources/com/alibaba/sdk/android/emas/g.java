package com.alibaba.sdk.android.emas;

import android.text.TextUtils;
import com.umeng.umcrash.UMCrash;
import java.nio.charset.Charset;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: EmasSingleLog.java */
/* JADX INFO: loaded from: classes.dex */
public class g {
    String h;
    String i;
    long timestamp;

    public g(String str, String str2, long j) {
        this.i = str;
        this.h = str2;
        this.timestamp = j;
    }

    public int length() {
        return this.h.getBytes(Charset.forName("UTF-8")).length;
    }

    public JSONObject a() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(com.heytap.mcssdk.constant.b.k, this.i);
            jSONObject.put("rawLog", this.h);
            jSONObject.put(UMCrash.SP_KEY_TIMESTAMP, this.timestamp);
            return jSONObject;
        } catch (JSONException unused) {
            return null;
        }
    }

    public static g a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return null;
        }
        String strOptString = jSONObject.optString(com.heytap.mcssdk.constant.b.k);
        String strOptString2 = jSONObject.optString("rawLog");
        long jOptLong = jSONObject.optLong(UMCrash.SP_KEY_TIMESTAMP);
        if (TextUtils.isEmpty(strOptString) || TextUtils.isEmpty(strOptString2) || jOptLong == 0) {
            return null;
        }
        return new g(strOptString, strOptString2, jOptLong);
    }
}
