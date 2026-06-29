package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.AbstractC0792lc;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jw */
/* JADX INFO: compiled from: LogUpdateRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0758jw extends AbstractC0723io {

    /* JADX INFO: renamed from: a */
    private byte[] f1894a;

    /* JADX INFO: renamed from: b */
    private String f1895b;

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        return this.f1894a;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final boolean isHostToIP() {
        return false;
    }

    public C0758jw(byte[] bArr, String str) {
        this.f1895b = "1";
        this.f1894a = (byte[]) bArr.clone();
        this.f1895b = str;
        setDegradeAbility(AbstractC0792lc.a.SINGLE);
        setHttpProtocol(AbstractC0792lc.c.HTTP);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put(NetWork.CONTENT_TYPE, "application/zip");
        map.put("Content-Length", String.valueOf(this.f1894a.length));
        return map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        String strM2670c = C0729iu.m2670c(C0744ji.f1808b);
        byte[] bArrM2664a = C0729iu.m2664a(C0744ji.f1807a);
        byte[] bArr = new byte[bArrM2664a.length + 50];
        System.arraycopy(this.f1894a, 0, bArr, 0, 50);
        System.arraycopy(bArrM2664a, 0, bArr, 50, bArrM2664a.length);
        return String.format(strM2670c, "1", this.f1895b, "1", Constant.Name.OPEN, C0724ip.m2589a(bArr));
    }
}
