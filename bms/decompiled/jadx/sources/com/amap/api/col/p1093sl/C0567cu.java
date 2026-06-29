package com.amap.api.col.p1093sl;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cu */
/* JADX INFO: compiled from: CustomStyleTextureRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0567cu extends AbstractC0707hz<String, a> {

    /* JADX INFO: renamed from: com.amap.api.col.3sl.cu$a */
    /* JADX INFO: compiled from: CustomStyleTextureRequest.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        public byte[] f551a;

        /* JADX INFO: renamed from: b */
        public int f552b = -1;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: a */
    protected final /* bridge */ /* synthetic */ a mo1270a(String str) throws C0706hy {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: c */
    protected final String mo1273c() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final boolean isSupportIPV6() {
        return true;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ a mo1271a(byte[] bArr) throws C0706hy {
        return m1285b(bArr);
    }

    /* JADX INFO: renamed from: b */
    public final void m1286b(String str) {
        this.f1390d = str;
    }

    public C0567cu(Context context, String str) {
        super(context, str);
        this.f1390d = "/map/styles";
    }

    /* JADX INFO: renamed from: b */
    private static a m1285b(byte[] bArr) throws C0706hy {
        a aVar = new a();
        aVar.f551a = bArr;
        return aVar;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        HashMap map = new HashMap(16);
        map.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1389c));
        map.put("output", "bin");
        String strM2481a = C0719ik.m2481a();
        String strM2483a = C0719ik.m2483a(this.f1389c, strM2481a, C0729iu.m2667b(map));
        map.put("ts", strM2481a);
        map.put("scode", strM2483a);
        return map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return this.f1390d;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPV6URL() {
        return C0598dy.m1535a(getURL());
    }
}
