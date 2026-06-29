package com.amap.api.col.s;

import com.amap.api.col.s.dz;
import java.util.Map;

/* JADX INFO: compiled from: ADIURequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class ds extends dz {
    private byte[] a;
    private Map<String, String> b;

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return "https://adiu.amap.com/ws/device/adius";
    }

    @Override // com.amap.api.col.s.dz
    public final Map<String, String> g() {
        return null;
    }

    public ds(byte[] bArr, Map<String, String> map) {
        this.a = bArr;
        this.b = map;
        a(dz.a.SINGLE);
        a(dz.c.HTTPS);
    }

    @Override // com.amap.api.col.s.dz
    public final Map<String, String> f() {
        return this.b;
    }

    @Override // com.amap.api.col.s.dz
    public final byte[] h() {
        return this.a;
    }
}
