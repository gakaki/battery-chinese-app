package io.dcloud.sdk.poly.api;

import com.alipay.sdk.m.m.b;
import io.dcloud.common.constant.AbsoluteConst;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class Platform {
    private String a;
    private String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f854c;
    private String d;
    private String e;
    private String f;
    private JSONObject g;

    public String getAppid() {
        return this.f;
    }

    public String getEc() {
        return this.d;
    }

    public String getEr() {
        return this.f854c;
    }

    public JSONObject getRewardJson() {
        return this.g;
    }

    public String getSplash() {
        return this.b;
    }

    public String getTid() {
        return this.e;
    }

    public String getType() {
        return this.a;
    }

    public void setPlatJson(JSONObject jSONObject) {
        this.f854c = jSONObject.optString("er");
        this.d = jSONObject.optString("ec");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("splash");
        if (jSONObjectOptJSONObject != null) {
            this.b = jSONObjectOptJSONObject.toString();
            this.e = jSONObjectOptJSONObject.optString("tid");
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject(AbsoluteConst.XML_APP);
            if (jSONObjectOptJSONObject2 != null) {
                this.f = jSONObjectOptJSONObject2.optString(b.D0);
            }
        }
        this.g = jSONObject.optJSONObject("reward");
    }

    public void setType(String str) {
        this.a = str;
    }
}
