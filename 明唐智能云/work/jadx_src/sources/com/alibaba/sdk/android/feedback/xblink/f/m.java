package com.alibaba.sdk.android.feedback.xblink.f;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class m {
    private static final String a = m.class.getSimpleName();
    private int b = 0;
    private JSONObject c = new JSONObject();

    public void a() {
        this.b = 1;
    }

    public void a(String str) {
        try {
            this.c.put("ret", str);
            this.b = -1;
        } catch (JSONException e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b(a, e + "");
        }
    }

    public void a(String str, String str2) {
        if (str == null || str2 == null) {
            return;
        }
        try {
            this.c.put(str, str2);
        } catch (JSONException e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b(a, e + "");
        }
    }

    public void a(String str, JSONObject jSONObject) {
        if (str == null || jSONObject == null) {
            return;
        }
        try {
            this.c.put(str, jSONObject);
        } catch (JSONException e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b(a, e + "");
        }
    }

    public String b() {
        JSONObject jSONObject;
        String str;
        try {
        } catch (JSONException e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b(a, e + "");
        }
        if (this.b != 1) {
            if (this.b == 0) {
                jSONObject = this.c;
                str = "HY_FAILED";
            }
            return this.c.toString().replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", "\\r").replace("\n", "\\n").replaceAll("\t", "\\t").replace("'", "");
        }
        jSONObject = this.c;
        str = "HY_SUCCESS";
        jSONObject.put("ret", str);
        return this.c.toString().replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", "\\r").replace("\n", "\\n").replaceAll("\t", "\\t").replace("'", "");
    }
}
