package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IDistanceSearch;
import com.amap.api.services.route.DistanceResult;
import com.amap.api.services.route.DistanceSearch;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hm */
/* JADX INFO: compiled from: DistanceSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public class C0694hm implements IDistanceSearch {

    /* JADX INFO: renamed from: a */
    private static final String f1256a = "hm";

    /* JADX INFO: renamed from: b */
    private Context f1257b;

    /* JADX INFO: renamed from: c */
    private Handler f1258c;

    /* JADX INFO: renamed from: d */
    private DistanceSearch.OnDistanceSearchListener f1259d;

    @Override // com.amap.api.services.interfaces.IDistanceSearch
    public void setDistanceSearchListener(DistanceSearch.OnDistanceSearchListener onDistanceSearchListener) {
        this.f1259d = onDistanceSearchListener;
    }

    public C0694hm(Context context) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1257b = context.getApplicationContext();
        this.f1258c = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IDistanceSearch
    public DistanceResult calculateRouteDistance(DistanceSearch.DistanceQuery distanceQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1257b);
            if (distanceQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (m2270a(distanceQuery)) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            DistanceSearch.DistanceQuery distanceQueryClone = distanceQuery.m7801clone();
            DistanceResult distanceResultD = new C0645fr(this.f1257b, distanceQueryClone).m1872d();
            if (distanceResultD != null) {
                distanceResultD.setDistanceQuery(distanceQueryClone);
            }
            return distanceResultD;
        } catch (AMapException e) {
            C0644fq.m1911a(e, f1256a, "calculateWalkRoute");
            throw e;
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2270a(DistanceSearch.DistanceQuery distanceQuery) {
        return distanceQuery.getDestination() == null || distanceQuery.getOrigins() == null || distanceQuery.getOrigins().size() <= 0;
    }

    @Override // com.amap.api.services.interfaces.IDistanceSearch
    public void calculateRouteDistanceAsyn(final DistanceSearch.DistanceQuery distanceQuery) {
        C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hm.1
            @Override // java.lang.Runnable
            public final void run() {
                Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                messageObtainMessage.what = 400;
                messageObtainMessage.arg1 = 16;
                Bundle bundle = new Bundle();
                DistanceResult distanceResultCalculateRouteDistance = null;
                try {
                    try {
                        distanceResultCalculateRouteDistance = C0694hm.this.calculateRouteDistance(distanceQuery);
                        bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                    } catch (AMapException e) {
                        bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                    }
                } finally {
                    messageObtainMessage.obj = C0694hm.this.f1259d;
                    bundle.putParcelable("result", distanceResultCalculateRouteDistance);
                    messageObtainMessage.setData(bundle);
                    C0694hm.this.f1258c.sendMessage(messageObtainMessage);
                }
            }
        });
    }
}
