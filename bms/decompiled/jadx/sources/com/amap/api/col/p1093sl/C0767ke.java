package com.amap.api.col.p1093sl;

import android.content.Context;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ke */
/* JADX INFO: compiled from: PrivacyUploadRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0767ke extends AbstractC0723io {

    /* JADX INFO: renamed from: a */
    public JSONObject f1968a = null;

    /* JADX INFO: renamed from: b */
    public Context f1969b = null;

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getSDKName() {
        return "core";
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        try {
            StringBuffer stringBuffer = new StringBuffer();
            JSONObject jSONObject = this.f1968a;
            if (jSONObject != null) {
                Iterator<String> itKeys = jSONObject.keys();
                while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    stringBuffer.append(next + "=" + URLEncoder.encode(this.f1968a.get(next).toString(), "utf-8") + "&");
                }
            }
            stringBuffer.append("output=json");
            String strM2415f = C0716ih.m2415f(this.f1969b);
            stringBuffer.append("&key=".concat(String.valueOf(strM2415f)));
            String strM2481a = C0719ik.m2481a();
            stringBuffer.append("&ts=".concat(String.valueOf(strM2481a)));
            stringBuffer.append("&scode=" + C0719ik.m2483a(this.f1969b, strM2481a, "key=".concat(String.valueOf(strM2415f))));
            return stringBuffer.toString().getBytes("utf-8");
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded");
        map.put("Accept-Encoding", "gzip");
        map.put(IWebview.USER_AGENT, "AMAP SDK Android core 4.3.13");
        map.put("X-INFO", C0719ik.m2489b(this.f1969b));
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "4.3.13", "core"));
        map.put("logversion", "2.1");
        return map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0722in.m2574a().m2582b() ? "https://restsdk.amap.com/sdk/compliance/params" : "http://restsdk.amap.com/sdk/compliance/params";
    }
}
