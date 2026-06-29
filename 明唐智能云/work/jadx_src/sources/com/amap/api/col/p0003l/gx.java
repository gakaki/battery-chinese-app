package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.id;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: LogUpdateRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class gx extends fp {
    private byte[] a;
    private String b;

    @Override // com.amap.api.col.p0003l.id
    public final Map<String, String> getParams() {
        return null;
    }

    @Override // com.amap.api.col.p0003l.id
    public final boolean isHostToIP() {
        return false;
    }

    public gx(byte[] bArr, String str) {
        this.b = "1";
        this.a = (byte[]) bArr.clone();
        this.b = str;
        setDegradeAbility(id.a.SINGLE);
        setHttpProtocol(id.c.HTTP);
    }

    @Override // com.amap.api.col.p0003l.id
    public final Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put("Content-Type", "application/zip");
        map.put("Content-Length", String.valueOf(this.a.length));
        return map;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getURL() {
        String strC = fv.c(gj.b);
        byte[] bArrA = fv.a(gj.a);
        byte[] bArr = new byte[bArrA.length + 50];
        System.arraycopy(this.a, 0, bArr, 0, 50);
        System.arraycopy(bArrA, 0, bArr, 50, bArrA.length);
        return String.format(strC, "1", this.b, "1", "open", fq.a(bArr));
    }

    @Override // com.amap.api.col.p0003l.id
    public final byte[] getEntityBytes() {
        return this.a;
    }
}
