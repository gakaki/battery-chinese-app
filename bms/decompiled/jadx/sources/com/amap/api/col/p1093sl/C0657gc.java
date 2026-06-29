package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gc */
/* JADX INFO: compiled from: NearbyDeleteHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0657gc extends AbstractC0636fi<String, Integer> {

    /* JADX INFO: renamed from: g */
    private Context f1109g;

    /* JADX INFO: renamed from: h */
    private String f1110h;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2091f();
    }

    public C0657gc(Context context, String str) {
        super(context, str);
        this.f1109g = context;
        this.f1110h = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1109g));
        stringBuffer.append("&userid=").append(this.f1110h);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: f */
    private static Integer m2091f() throws AMapException {
        return 0;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1899d() + "/nearby/data/delete";
    }
}
