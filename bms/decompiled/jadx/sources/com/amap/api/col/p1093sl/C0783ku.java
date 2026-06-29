package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.AbstractC0792lc;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ku */
/* JADX INFO: compiled from: ADIURequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0783ku extends AbstractC0792lc {

    /* JADX INFO: renamed from: a */
    private byte[] f2028a;

    /* JADX INFO: renamed from: b */
    private Map<String, String> f2029b;

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        return this.f2028a;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        return this.f2029b;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return "https://adiu.amap.com/ws/device/adius";
    }

    public C0783ku(byte[] bArr, Map<String, String> map) {
        this.f2028a = bArr;
        this.f2029b = map;
        setDegradeAbility(AbstractC0792lc.a.SINGLE);
        setHttpProtocol(AbstractC0792lc.c.HTTPS);
    }
}
