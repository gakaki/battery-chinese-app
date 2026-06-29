package com.amap.api.col.s;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.s.cf;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IDistanceSearch;
import com.amap.api.services.route.DistanceResult;
import com.amap.api.services.route.DistanceSearch;

/* JADX INFO: compiled from: DistanceSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public class bj implements IDistanceSearch {
    private static final String a = bj.class.getSimpleName();
    private Context b;
    private Handler c;
    private DistanceSearch.OnDistanceSearchListener d;

    public bj(Context context) throws AMapException {
        cg cgVarA = cf.a(context, m.a(false));
        if (cgVarA.a != cf.c.SuccessCode) {
            throw new AMapException(cgVarA.b, 1, cgVarA.b, cgVarA.a.a());
        }
        this.b = context.getApplicationContext();
        this.c = y.a();
    }

    @Override // com.amap.api.services.interfaces.IDistanceSearch
    public DistanceResult calculateRouteDistance(DistanceSearch.DistanceQuery distanceQuery) throws AMapException {
        try {
            w.a(this.b);
            if (distanceQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (a(distanceQuery)) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            DistanceSearch.DistanceQuery distanceQueryClone = distanceQuery.m176clone();
            DistanceResult distanceResultC = new o(this.b, distanceQueryClone).c();
            if (distanceResultC != null) {
                distanceResultC.setDistanceQuery(distanceQueryClone);
            }
            return distanceResultC;
        } catch (AMapException e) {
            n.a(e, a, "calculateWalkRoute");
            throw e;
        }
    }

    private static boolean a(DistanceSearch.DistanceQuery distanceQuery) {
        return distanceQuery.getDestination() == null || distanceQuery.getOrigins() == null || distanceQuery.getOrigins().size() <= 0;
    }

    @Override // com.amap.api.services.interfaces.IDistanceSearch
    public void calculateRouteDistanceAsyn(final DistanceSearch.DistanceQuery distanceQuery) {
        ax.a().a(new Runnable() { // from class: com.amap.api.col.s.bj.1
            @Override // java.lang.Runnable
            public final void run() {
                Message messageObtainMessage = y.a().obtainMessage();
                messageObtainMessage.what = 400;
                messageObtainMessage.arg1 = 16;
                Bundle bundle = new Bundle();
                DistanceResult distanceResultCalculateRouteDistance = null;
                try {
                    try {
                        distanceResultCalculateRouteDistance = bj.this.calculateRouteDistance(distanceQuery);
                        bundle.putInt("errorCode", 1000);
                    } catch (AMapException e) {
                        bundle.putInt("errorCode", e.getErrorCode());
                    }
                } finally {
                    messageObtainMessage.obj = bj.this.d;
                    bundle.putParcelable("result", distanceResultCalculateRouteDistance);
                    messageObtainMessage.setData(bundle);
                    bj.this.c.sendMessage(messageObtainMessage);
                }
            }
        });
    }

    @Override // com.amap.api.services.interfaces.IDistanceSearch
    public void setDistanceSearchListener(DistanceSearch.OnDistanceSearchListener onDistanceSearchListener) {
        this.d = onDistanceSearchListener;
    }
}
