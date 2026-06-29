package com.alibaba.mtl.log.d;

import android.text.TextUtils;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: ApiResponseParse.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static C0018a a(String str) {
        C0018a c0018a = new C0018a();
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has(com.taobao.agoo.a.a.b.JSON_SUCCESS)) {
                String string = jSONObject.getString(com.taobao.agoo.a.a.b.JSON_SUCCESS);
                if (!TextUtils.isEmpty(string) && string.equals(com.taobao.agoo.a.a.b.JSON_SUCCESS)) {
                    c0018a.I = true;
                }
            }
            if (jSONObject.has("ret")) {
                c0018a.ah = jSONObject.getString("ret");
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return c0018a;
    }

    /* JADX INFO: renamed from: com.alibaba.mtl.log.d.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ApiResponseParse.java */
    public static class C0018a {
        public static C0018a a = new C0018a();
        public boolean I = false;
        public String ah = null;

        public boolean g() {
            return "E0102".equalsIgnoreCase(this.ah);
        }

        public boolean h() {
            return "E0111".equalsIgnoreCase(this.ah) || "E0112".equalsIgnoreCase(this.ah);
        }
    }
}
