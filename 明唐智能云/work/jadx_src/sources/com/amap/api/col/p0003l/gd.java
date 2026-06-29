package com.amap.api.col.p0003l;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: BaseAAIDRequest.java */
/* JADX INFO: loaded from: classes.dex */
public class gd extends fp {
    public Context k;

    @Override // com.amap.api.col.p0003l.id
    public String getSDKName() {
        return "core";
    }

    public gd(Context context) {
        this.k = context;
        setConnectionTimeout(5000);
        setSoTimeout(5000);
    }

    @Override // com.amap.api.col.p0003l.id
    public Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put("Content-Type", "application/json");
        map.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        map.put(HttpHeaders.USER_AGENT, "AMAP SDK Android core 4.3.5");
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "4.3.5", "core"));
        map.put("logversion", "2.1");
        return map;
    }

    @Override // com.amap.api.col.p0003l.id
    public Map<String, String> getParams() {
        HashMap map = new HashMap();
        map.put("key", fj.f(this.k));
        String strA = fl.a();
        String strA2 = fl.a(this.k, strA, fv.b(map));
        map.put("ts", strA);
        map.put("scode", strA2);
        return map;
    }

    @Override // com.amap.api.col.p0003l.id
    public String getURL() {
        return fo.a().b() ? "https://restapi.amap.com/rest/aaid/get" : "http://restapi.amap.com/rest/aaid/get";
    }
}
