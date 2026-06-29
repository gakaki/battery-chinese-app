package com.taobao.android.tlog.protocol.model.request;

import com.alibaba.fastjson.JSONObject;
import com.taobao.android.tlog.protocol.model.RequestResult;
import com.taobao.android.tlog.protocol.model.request.base.LogRequestBase;
import com.taobao.android.tlog.protocol.utils.RandomIdUtils;

/* JADX INFO: loaded from: classes2.dex */
public class StartupRequest extends LogRequestBase {
    public String appVersion;
    public String brand;
    public Long clientTime;
    public String deviceModel;
    public String geo;
    public String ip;
    public String osPlatform;
    public String osVersion;
    private String TAG = "TLOG.Protocol.StartupRequest";
    private String requestType = "REQUEST";

    public RequestResult build() throws Exception {
        String randomId = RandomIdUtils.getRandomId();
        String randomId2 = RandomIdUtils.getRandomId();
        String randomId3 = RandomIdUtils.getRandomId();
        JSONObject jSONObjectBuildRequestHeader = BuilderHelper.buildRequestHeader(this, randomId, randomId2);
        JSONObject jSONObject = new JSONObject();
        String str = this.appVersion;
        if (str != null) {
            jSONObject.put("appVersion", (Object) str);
        }
        String str2 = this.deviceModel;
        if (str2 != null) {
            jSONObject.put("deviceModel", (Object) str2);
        }
        if (this.user != null) {
            jSONObject.put("userNick", (Object) this.user);
        }
        String str3 = this.osPlatform;
        if (str3 != null) {
            jSONObject.put("osPlatform", (Object) str3);
        }
        String str4 = this.osVersion;
        if (str4 != null) {
            jSONObject.put("osVersion", (Object) str4);
        }
        String str5 = this.geo;
        if (str5 != null) {
            jSONObject.put("geo", (Object) str5);
        }
        Long l = this.clientTime;
        if (l != null) {
            jSONObject.put("clientTime", (Object) l);
        }
        String str6 = this.brand;
        if (str6 != null) {
            jSONObject.put("brand", (Object) str6);
        }
        String str7 = this.ip;
        if (str7 != null) {
            jSONObject.put("ip", (Object) str7);
        }
        if (this.tokenType != null) {
            jSONObject.put("tokenType", (Object) this.tokenType);
        }
        if (this.tokenInfo != null) {
            jSONObject.put("tokenInfo", (Object) this.tokenInfo);
        }
        return BuilderHelper.buildRequestResult(jSONObject, jSONObjectBuildRequestHeader, this.requestType, randomId, randomId2, randomId3);
    }
}
