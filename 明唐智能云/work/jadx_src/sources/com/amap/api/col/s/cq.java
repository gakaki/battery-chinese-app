package com.amap.api.col.s;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: BaseAAIDRequest.java */
/* JADX INFO: loaded from: classes.dex */
public class cq extends cd {
    public Context k;

    @Override // com.amap.api.col.s.dz
    public final String d() {
        return "core";
    }

    public cq(Context context) {
        this.k = context;
        a(5000);
        b(5000);
    }

    @Override // com.amap.api.col.s.dz
    public final Map<String, String> g() {
        HashMap map = new HashMap();
        map.put("Content-Type", "application/json");
        map.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        map.put(HttpHeaders.USER_AGENT, "AMAP SDK Android core 4.3.5");
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "4.3.5", "core"));
        map.put("logversion", "2.1");
        return map;
    }

    @Override // com.amap.api.col.s.dz
    public final Map<String, String> f() {
        HashMap map = new HashMap();
        map.put("key", bw.f(this.k));
        String strA = bz.a();
        String strA2 = bz.a(this.k, strA, ci.b(map));
        map.put("ts", strA);
        map.put("scode", strA2);
        return map;
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return cc.a().b() ? "https://restapi.amap.com/rest/aaid/get" : "http://restapi.amap.com/rest/aaid/get";
    }
}
