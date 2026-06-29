package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.nearby.UploadInfo;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ge */
/* JADX INFO: compiled from: NearbyUpdateHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0659ge extends AbstractC0636fi<UploadInfo, Integer> {

    /* JADX INFO: renamed from: g */
    private Context f1113g;

    /* JADX INFO: renamed from: h */
    private UploadInfo f1114h;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2093f();
    }

    public C0659ge(Context context, UploadInfo uploadInfo) {
        super(context, uploadInfo);
        this.f1113g = context;
        this.f1114h = uploadInfo;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1113g));
        stringBuffer.append("&userid=").append(this.f1114h.getUserID());
        LatLonPoint point = this.f1114h.getPoint();
        stringBuffer.append("&location=").append(((int) (point.getLongitude() * 1000000.0d)) / 1000000.0f).append(",").append(((int) (point.getLatitude() * 1000000.0d)) / 1000000.0f);
        stringBuffer.append("&coordtype=").append(this.f1114h.getCoordType());
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: f */
    private static Integer m2093f() throws AMapException {
        return 0;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1899d() + "/nearby/data/create";
    }
}
