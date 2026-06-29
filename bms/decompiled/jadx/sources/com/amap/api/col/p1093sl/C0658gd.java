package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.nearby.NearbyInfo;
import com.amap.api.services.nearby.NearbySearch;
import com.amap.api.services.nearby.NearbySearchResult;
import java.util.ArrayList;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gd */
/* JADX INFO: compiled from: NearbySearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0658gd extends AbstractC0636fi<NearbySearch.NearbyQuery, NearbySearchResult> {

    /* JADX INFO: renamed from: g */
    private Context f1111g;

    /* JADX INFO: renamed from: h */
    private NearbySearch.NearbyQuery f1112h;

    public C0658gd(Context context, NearbySearch.NearbyQuery nearbyQuery) {
        super(context, nearbyQuery);
        this.f1111g = context;
        this.f1112h = nearbyQuery;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("key=");
        stringBuffer.append(C0716ih.m2415f(this.f1111g));
        LatLonPoint centerPoint = this.f1112h.getCenterPoint();
        if (centerPoint != null) {
            stringBuffer.append("&center=").append(centerPoint.getLongitude()).append(",").append(centerPoint.getLatitude());
        }
        stringBuffer.append("&radius=").append(this.f1112h.getRadius());
        stringBuffer.append("&limit=30&searchtype=");
        stringBuffer.append(this.f1112h.getType());
        stringBuffer.append("&timerange=").append(this.f1112h.getTimeRange());
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public NearbySearchResult mo1841a(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            boolean z = true;
            if (this.f1112h.getType() != 1) {
                z = false;
            }
            ArrayList<NearbyInfo> arrayListM1948a = C0652fy.m1948a(jSONObject, z);
            NearbySearchResult nearbySearchResult = new NearbySearchResult();
            nearbySearchResult.setNearbyInfoList(arrayListM1948a);
            return nearbySearchResult;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "NearbySearchHandler", "paseJSON");
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1899d() + "/nearby/around";
    }
}
