package com.amap.api.col.p0003l;

import android.content.Context;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: CustomStyleTextureRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class ct extends fb<String, a> {

    /* JADX INFO: compiled from: CustomStyleTextureRequest.java */
    public static class a {
        public byte[] a;
        public int b = -1;
    }

    @Override // com.amap.api.col.p0003l.fb
    protected final /* bridge */ /* synthetic */ a a(String str) throws fa {
        return null;
    }

    @Override // com.amap.api.col.p0003l.fb
    protected final String c() {
        return null;
    }

    @Override // com.amap.api.col.p0003l.id
    public final boolean isSupportIPV6() {
        return true;
    }

    @Override // com.amap.api.col.p0003l.fb
    protected final /* synthetic */ a a(byte[] bArr) throws fa {
        return b(bArr);
    }

    public final void b(String str) {
        this.d = str;
    }

    public ct(Context context, String str) {
        super(context, str);
        this.d = "/map/styles";
    }

    private static a b(byte[] bArr) throws fa {
        a aVar = new a();
        aVar.a = bArr;
        return aVar;
    }

    @Override // com.amap.api.col.p0003l.db, com.amap.api.col.p0003l.id
    public final Map<String, String> getParams() {
        HashMap map = new HashMap(16);
        map.put("key", fj.f(this.c));
        map.put("output", "bin");
        String strA = fl.a();
        String strA2 = fl.a(this.c, strA, fv.b(map));
        map.put("ts", strA);
        map.put("scode", strA2);
        return map;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getURL() {
        return this.d;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getIPV6URL() {
        return dx.a(getURL());
    }
}
