package io.dcloud.p;

import android.text.TextUtils;
import io.dcloud.sdk.poly.api.Platform;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class a0 {
    private String a;
    private String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private JSONObject f731c;
    private JSONArray d = new JSONArray();
    private Platform e;
    private String f;
    private String g;

    public String a() {
        return this.a;
    }

    public String b() {
        return this.b;
    }

    public void c(String str) {
        this.f = str;
    }

    public String d() {
        return this.g;
    }

    public JSONObject e() {
        return this.f731c;
    }

    public Platform f() {
        return this.e;
    }

    public boolean g() {
        return !TextUtils.isEmpty(this.g);
    }

    public void a(String str) {
        this.a = str;
    }

    public void b(String str) {
        this.b = str;
    }

    public String c() {
        return this.f;
    }

    public void a(Platform platform) {
        this.e = platform;
    }

    public boolean a(JSONObject jSONObject) {
        if (jSONObject == null || jSONObject.length() <= 0) {
            return false;
        }
        this.a = jSONObject.optString("appid");
        this.d = jSONObject.optJSONArray("appidh");
        this.b = jSONObject.optString(com.alipay.sdk.m.w.a.t);
        this.f731c = jSONObject.optJSONObject("ext");
        this.g = jSONObject.optString("ada");
        try {
            if (this.f731c != null) {
                if (g()) {
                    this.f731c.put("appid", this.a);
                } else {
                    if (this.e == null) {
                        this.e = new Platform();
                    }
                    this.e.setType(this.f);
                    this.e.setPlatJson(this.f731c);
                    return true;
                }
            } else {
                if (!g()) {
                    return true;
                }
                JSONObject jSONObject2 = new JSONObject();
                this.f731c = jSONObject2;
                jSONObject2.put("appid", this.a);
            }
            return true;
        } catch (JSONException unused) {
            return true;
        }
    }
}
