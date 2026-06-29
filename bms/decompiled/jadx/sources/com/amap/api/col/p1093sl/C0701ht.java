package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IRoutePOISearch;
import com.amap.api.services.routepoisearch.RoutePOISearch;
import com.amap.api.services.routepoisearch.RoutePOISearchQuery;
import com.amap.api.services.routepoisearch.RoutePOISearchResult;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ht */
/* JADX INFO: compiled from: RoutePOISearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0701ht implements IRoutePOISearch {

    /* JADX INFO: renamed from: a */
    private RoutePOISearchQuery f1326a;

    /* JADX INFO: renamed from: b */
    private Context f1327b;

    /* JADX INFO: renamed from: c */
    private RoutePOISearch.OnRoutePOISearchListener f1328c;

    /* JADX INFO: renamed from: d */
    private Handler f1329d;

    @Override // com.amap.api.services.interfaces.IRoutePOISearch
    public final RoutePOISearchQuery getQuery() {
        return this.f1326a;
    }

    @Override // com.amap.api.services.interfaces.IRoutePOISearch
    public final void setQuery(RoutePOISearchQuery routePOISearchQuery) {
        this.f1326a = routePOISearchQuery;
    }

    @Override // com.amap.api.services.interfaces.IRoutePOISearch
    public final void setRoutePOISearchListener(RoutePOISearch.OnRoutePOISearchListener onRoutePOISearchListener) {
        this.f1328c = onRoutePOISearchListener;
    }

    public C0701ht(Context context, RoutePOISearchQuery routePOISearchQuery) throws AMapException {
        this.f1329d = null;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1327b = context;
        this.f1326a = routePOISearchQuery;
        this.f1329d = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IRoutePOISearch
    public final void searchRoutePOIAsyn() {
        C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.ht.1
            @Override // java.lang.Runnable
            public final void run() {
                HandlerC0656gb.m mVar;
                Message messageObtainMessage = C0701ht.this.f1329d.obtainMessage();
                messageObtainMessage.arg1 = 14;
                Bundle bundle = new Bundle();
                RoutePOISearchResult routePOISearchResultSearchRoutePOI = null;
                try {
                    try {
                        routePOISearchResultSearchRoutePOI = C0701ht.this.searchRoutePOI();
                        bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        mVar = new HandlerC0656gb.m();
                    } catch (AMapException e) {
                        bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        mVar = new HandlerC0656gb.m();
                    }
                    mVar.f1104b = C0701ht.this.f1328c;
                    mVar.f1103a = routePOISearchResultSearchRoutePOI;
                    messageObtainMessage.obj = mVar;
                    messageObtainMessage.setData(bundle);
                    C0701ht.this.f1329d.sendMessage(messageObtainMessage);
                } catch (Throwable th) {
                    HandlerC0656gb.m mVar2 = new HandlerC0656gb.m();
                    mVar2.f1104b = C0701ht.this.f1328c;
                    mVar2.f1103a = routePOISearchResultSearchRoutePOI;
                    messageObtainMessage.obj = mVar2;
                    messageObtainMessage.setData(bundle);
                    C0701ht.this.f1329d.sendMessage(messageObtainMessage);
                    throw th;
                }
            }
        });
    }

    @Override // com.amap.api.services.interfaces.IRoutePOISearch
    public final RoutePOISearchResult searchRoutePOI() throws AMapException {
        try {
            C0653fz.m2029a(this.f1327b);
            if (!m2315a()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new C0677gw(this.f1327b, this.f1326a.m7814clone()).m1872d();
        } catch (AMapException e) {
            C0644fq.m1911a(e, "RoutePOISearchCore", "searchRoutePOI");
            throw e;
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m2315a() {
        RoutePOISearchQuery routePOISearchQuery = this.f1326a;
        if (routePOISearchQuery == null || routePOISearchQuery.getSearchType() == null) {
            return false;
        }
        return (this.f1326a.getFrom() == null && this.f1326a.getTo() == null && this.f1326a.getPolylines() == null) ? false : true;
    }
}
