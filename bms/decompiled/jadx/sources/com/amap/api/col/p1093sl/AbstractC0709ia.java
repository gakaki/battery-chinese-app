package com.amap.api.col.p1093sl;

import android.content.Context;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ia */
/* JADX INFO: compiled from: AbstractBasicLbsRestHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0709ia<T, V> extends AbstractC0707hz<T, V> {
    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: a */
    protected abstract V mo1270a(String str) throws C0706hy;

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: c */
    protected abstract String mo1273c();

    @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        return null;
    }

    public AbstractC0709ia(Context context, T t) {
        super(context, t);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public byte[] getEntityBytes() {
        try {
            return mo1273c().getBytes("utf-8");
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz, com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        HashMap map = new HashMap(16);
        map.put(NetWork.CONTENT_TYPE, " application/json");
        map.put("Accept-Encoding", "gzip");
        map.put(IWebview.USER_AGENT, "AMAP SDK Android Trace 10.0.700");
        map.put("x-INFO", C0719ik.m2489b(this.f1389c));
        map.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", "10.0.700", "trace"));
        map.put("logversion", "2.1");
        return map;
    }
}
