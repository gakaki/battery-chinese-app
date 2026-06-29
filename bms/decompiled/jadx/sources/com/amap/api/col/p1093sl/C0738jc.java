package com.amap.api.col.p1093sl;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jc */
/* JADX INFO: compiled from: BaseAAIDRequest.java */
/* JADX INFO: loaded from: classes.dex */
public class C0738jc extends AbstractC0723io {

    /* JADX INFO: renamed from: k */
    public Context f1764k;

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public String getSDKName() {
        return "core";
    }

    public C0738jc(Context context) {
        this.f1764k = context;
        setConnectionTimeout(5000);
        setSoTimeout(5000);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put(NetWork.CONTENT_TYPE, "application/json");
        map.put("Accept-Encoding", "gzip");
        map.put(IWebview.USER_AGENT, "AMAP SDK Android core 4.3.13");
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "4.3.13", "core"));
        map.put("logversion", "2.1");
        return map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        HashMap map = new HashMap();
        map.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1764k));
        String strM2481a = C0719ik.m2481a();
        String strM2483a = C0719ik.m2483a(this.f1764k, strM2481a, C0729iu.m2667b(map));
        map.put("ts", strM2481a);
        map.put("scode", strM2483a);
        return map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public String getURL() {
        return C0722in.m2574a().m2582b() ? "https://restapi.amap.com/rest/aaid/get" : "http://restapi.amap.com/rest/aaid/get";
    }
}
