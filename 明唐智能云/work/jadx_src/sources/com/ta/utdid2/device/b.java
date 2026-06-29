package com.ta.utdid2.device;

import com.ta.a.c.f;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
class b {
    int d = -1;

    static boolean a(int i) {
        return i >= 0 && i != 10012;
    }

    b() {
    }

    static b a(String str) {
        JSONObject jSONObject;
        b bVar = new b();
        try {
            JSONObject jSONObject2 = new JSONObject(str);
            if (jSONObject2.has("code")) {
                bVar.d = jSONObject2.getInt("code");
            }
            if (jSONObject2.has("data") && (jSONObject = jSONObject2.getJSONObject("data")) != null && jSONObject.has("utdid")) {
                String string = jSONObject.getString("utdid");
                if (d.m205c(string)) {
                    com.ta.a.b.e.a(string);
                }
            }
            f.m202a("BizResponse", "content", str);
        } catch (JSONException e) {
            f.m202a("", e.toString());
        }
        return bVar;
    }
}
