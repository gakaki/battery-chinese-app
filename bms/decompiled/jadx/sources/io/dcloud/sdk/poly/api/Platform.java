package io.dcloud.sdk.poly.api;

import io.dcloud.common.constant.AbsoluteConst;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class Platform {

    /* JADX INFO: renamed from: a */
    private String f7197a;

    /* JADX INFO: renamed from: b */
    private String f7198b;

    /* JADX INFO: renamed from: c */
    private String f7199c;

    /* JADX INFO: renamed from: d */
    private String f7200d;

    /* JADX INFO: renamed from: e */
    private String f7201e;

    /* JADX INFO: renamed from: f */
    private String f7202f;

    /* JADX INFO: renamed from: g */
    private JSONObject f7203g;

    public String getAppid() {
        return this.f7202f;
    }

    public String getEc() {
        return this.f7200d;
    }

    public String getEr() {
        return this.f7199c;
    }

    public JSONObject getRewardJson() {
        return this.f7203g;
    }

    public String getSplash() {
        return this.f7198b;
    }

    public String getTid() {
        return this.f7201e;
    }

    public String getType() {
        return this.f7197a;
    }

    public void setPlatJson(JSONObject jSONObject) {
        this.f7199c = jSONObject.optString("er");
        this.f7200d = jSONObject.optString("ec");
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("splash");
        if (jSONObjectOptJSONObject != null) {
            this.f7198b = jSONObjectOptJSONObject.toString();
            this.f7201e = jSONObjectOptJSONObject.optString("tid");
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject(AbsoluteConst.XML_APP);
            if (jSONObjectOptJSONObject2 != null) {
                this.f7202f = jSONObjectOptJSONObject2.optString("app_id");
            }
        }
        this.f7203g = jSONObject.optJSONObject("reward");
    }

    public void setType(String str) {
        this.f7197a = str;
    }
}
