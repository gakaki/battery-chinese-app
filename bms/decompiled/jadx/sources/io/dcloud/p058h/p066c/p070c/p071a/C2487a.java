package io.dcloud.p058h.p066c.p070c.p071a;

import android.text.TextUtils;
import io.dcloud.sdk.poly.api.Platform;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.a.a */
/* JADX INFO: loaded from: classes.dex */
public class C2487a {

    /* JADX INFO: renamed from: a */
    private String f6428a;

    /* JADX INFO: renamed from: b */
    private String f6429b;

    /* JADX INFO: renamed from: c */
    private JSONObject f6430c;

    /* JADX INFO: renamed from: d */
    private JSONArray f6431d = new JSONArray();

    /* JADX INFO: renamed from: e */
    private Platform f6432e;

    /* JADX INFO: renamed from: f */
    private String f6433f;

    /* JADX INFO: renamed from: g */
    private String f6434g;

    /* JADX INFO: renamed from: a */
    public String m6654a() {
        return this.f6428a;
    }

    /* JADX INFO: renamed from: a */
    public void m6655a(Platform platform) {
        this.f6432e = platform;
    }

    /* JADX INFO: renamed from: a */
    public void m6656a(String str) {
        this.f6428a = str;
    }

    /* JADX INFO: renamed from: b */
    public String m6658b() {
        return this.f6429b;
    }

    /* JADX INFO: renamed from: b */
    public void m6659b(String str) {
        this.f6429b = str;
    }

    /* JADX INFO: renamed from: c */
    public String m6660c() {
        return this.f6433f;
    }

    /* JADX INFO: renamed from: c */
    public void m6661c(String str) {
        this.f6433f = str;
    }

    /* JADX INFO: renamed from: d */
    public String m6662d() {
        return this.f6434g;
    }

    /* JADX INFO: renamed from: e */
    public JSONObject m6663e() {
        return this.f6430c;
    }

    /* JADX INFO: renamed from: f */
    public Platform m6664f() {
        return this.f6432e;
    }

    /* JADX INFO: renamed from: g */
    public boolean m6665g() {
        return !TextUtils.isEmpty(this.f6434g);
    }

    /* JADX INFO: renamed from: a */
    public boolean m6657a(JSONObject jSONObject) {
        if (jSONObject == null || jSONObject.length() <= 0) {
            return false;
        }
        this.f6428a = jSONObject.optString("appid");
        this.f6431d = jSONObject.optJSONArray("appidh");
        this.f6429b = jSONObject.optString("appkey");
        this.f6430c = jSONObject.optJSONObject("ext");
        this.f6434g = jSONObject.optString("ada");
        try {
            if (this.f6430c != null) {
                if (!m6665g()) {
                    if (this.f6432e == null) {
                        this.f6432e = new Platform();
                    }
                    this.f6432e.setType(this.f6433f);
                    this.f6432e.setPlatJson(this.f6430c);
                    return true;
                }
                this.f6430c.put("appid", this.f6428a);
            } else {
                if (!m6665g()) {
                    return true;
                }
                JSONObject jSONObject2 = new JSONObject();
                this.f6430c = jSONObject2;
                jSONObject2.put("appid", this.f6428a);
            }
            return true;
        } catch (JSONException unused) {
            return true;
        }
    }
}
