package com.amap.api.col.s;

import com.amap.api.col.s.dz;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: LogUpdateRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class de extends cd {
    private byte[] a;
    private String b;

    @Override // com.amap.api.col.s.dz
    public final boolean b_() {
        return false;
    }

    @Override // com.amap.api.col.s.dz
    public final Map<String, String> f() {
        return null;
    }

    public de(byte[] bArr, String str) {
        this.b = "1";
        this.a = (byte[]) bArr.clone();
        this.b = str;
        a(dz.a.SINGLE);
        a(dz.c.HTTP);
    }

    @Override // com.amap.api.col.s.dz
    public final Map<String, String> g() {
        HashMap map = new HashMap();
        map.put("Content-Type", "application/zip");
        map.put("Content-Length", String.valueOf(this.a.length));
        return map;
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        String strC = ci.c(cr.b);
        byte[] bArrA = ci.a(cr.a);
        byte[] bArr = new byte[bArrA.length + 50];
        System.arraycopy(this.a, 0, bArr, 0, 50);
        System.arraycopy(bArrA, 0, bArr, 50, bArrA.length);
        return String.format(strC, "1", this.b, "1", "open", ce.a(bArr));
    }

    @Override // com.amap.api.col.s.dz
    public final byte[] h() {
        return this.a;
    }
}
