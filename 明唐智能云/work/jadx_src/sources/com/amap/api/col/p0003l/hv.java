package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.id;
import java.util.Map;

/* JADX INFO: compiled from: ADIURequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class hv extends id {
    private byte[] a;
    private Map<String, String> b;

    @Override // com.amap.api.col.p0003l.id
    public final Map<String, String> getRequestHead() {
        return null;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getURL() {
        return "https://adiu.amap.com/ws/device/adius";
    }

    public hv(byte[] bArr, Map<String, String> map) {
        this.a = bArr;
        this.b = map;
        setDegradeAbility(id.a.SINGLE);
        setHttpProtocol(id.c.HTTPS);
    }

    @Override // com.amap.api.col.p0003l.id
    public final Map<String, String> getParams() {
        return this.b;
    }

    @Override // com.amap.api.col.p0003l.id
    public final byte[] getEntityBytes() {
        return this.a;
    }
}
