package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.services.busline.BusStationQuery;
import com.amap.api.services.busline.BusStationResult;
import com.amap.api.services.busline.BusStationSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IBusStationSearch;
import java.util.ArrayList;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hk */
/* JADX INFO: compiled from: BusStationSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0692hk implements IBusStationSearch {

    /* JADX INFO: renamed from: a */
    private Context f1237a;

    /* JADX INFO: renamed from: b */
    private BusStationSearch.OnBusStationSearchListener f1238b;

    /* JADX INFO: renamed from: c */
    private BusStationQuery f1239c;

    /* JADX INFO: renamed from: d */
    private BusStationQuery f1240d;

    /* JADX INFO: renamed from: e */
    private ArrayList<BusStationResult> f1241e = new ArrayList<>();

    /* JADX INFO: renamed from: f */
    private int f1242f;

    /* JADX INFO: renamed from: g */
    private Handler f1243g;

    /* JADX INFO: renamed from: a */
    private boolean m2256a(int i) {
        return i <= this.f1242f && i >= 0;
    }

    @Override // com.amap.api.services.interfaces.IBusStationSearch
    public final BusStationQuery getQuery() {
        return this.f1239c;
    }

    @Override // com.amap.api.services.interfaces.IBusStationSearch
    public final void setOnBusStationSearchListener(BusStationSearch.OnBusStationSearchListener onBusStationSearchListener) {
        this.f1238b = onBusStationSearchListener;
    }

    public C0692hk(Context context, BusStationQuery busStationQuery) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1237a = context.getApplicationContext();
        this.f1239c = busStationQuery;
        this.f1243g = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IBusStationSearch
    public final BusStationResult searchBusStation() throws AMapException {
        try {
            C0653fz.m2029a(this.f1237a);
            if (!m2255a()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!this.f1239c.weakEquals(this.f1240d)) {
                this.f1240d = this.f1239c.m7793clone();
                this.f1242f = 0;
                ArrayList<BusStationResult> arrayList = this.f1241e;
                if (arrayList != null) {
                    arrayList.clear();
                }
            }
            if (this.f1242f == 0) {
                BusStationResult busStationResult = (BusStationResult) new C0639fl(this.f1237a, this.f1239c).m1872d();
                this.f1242f = busStationResult.getPageCount();
                m2254a(busStationResult);
                return busStationResult;
            }
            BusStationResult busStationResultM2258b = m2258b(this.f1239c.getPageNumber());
            if (busStationResultM2258b != null) {
                return busStationResultM2258b;
            }
            BusStationResult busStationResult2 = (BusStationResult) new C0639fl(this.f1237a, this.f1239c).m1872d();
            this.f1241e.set(this.f1239c.getPageNumber(), busStationResult2);
            return busStationResult2;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "BusStationSearch", "searchBusStation");
            throw new AMapException(e.getErrorMessage());
        } catch (Throwable th) {
            C0644fq.m1911a(th, "BusStationSearch", "searchBusStation");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2254a(BusStationResult busStationResult) {
        int i;
        this.f1241e = new ArrayList<>();
        int i2 = 0;
        while (true) {
            i = this.f1242f;
            if (i2 > i) {
                break;
            }
            this.f1241e.add(null);
            i2++;
        }
        if (i > 0) {
            this.f1241e.set(this.f1239c.getPageNumber(), busStationResult);
        }
    }

    /* JADX INFO: renamed from: b */
    private BusStationResult m2258b(int i) {
        if (!m2256a(i)) {
            throw new IllegalArgumentException("page out of range");
        }
        return this.f1241e.get(i);
    }

    @Override // com.amap.api.services.interfaces.IBusStationSearch
    public final void searchBusStationAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hk.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    try {
                        try {
                            messageObtainMessage.arg1 = 7;
                            HandlerC0656gb.c cVar = new HandlerC0656gb.c();
                            cVar.f1084b = C0692hk.this.f1238b;
                            messageObtainMessage.obj = cVar;
                            BusStationResult busStationResultSearchBusStation = C0692hk.this.searchBusStation();
                            messageObtainMessage.what = 1000;
                            cVar.f1083a = busStationResultSearchBusStation;
                        } catch (AMapException e) {
                            messageObtainMessage.what = e.getErrorCode();
                        }
                    } finally {
                        C0692hk.this.f1243g.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.services.interfaces.IBusStationSearch
    public final void setQuery(BusStationQuery busStationQuery) {
        if (busStationQuery.weakEquals(this.f1239c)) {
            return;
        }
        this.f1239c = busStationQuery;
    }

    /* JADX INFO: renamed from: a */
    private boolean m2255a() {
        BusStationQuery busStationQuery = this.f1239c;
        return (busStationQuery == null || C0644fq.m1912a(busStationQuery.getQueryString())) ? false : true;
    }
}
