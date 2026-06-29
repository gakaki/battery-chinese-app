package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.services.busline.BusLineQuery;
import com.amap.api.services.busline.BusLineResult;
import com.amap.api.services.busline.BusLineSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IBusLineSearch;
import java.util.ArrayList;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hj */
/* JADX INFO: compiled from: BusLineSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0691hj implements IBusLineSearch {

    /* JADX INFO: renamed from: a */
    private Context f1229a;

    /* JADX INFO: renamed from: b */
    private BusLineSearch.OnBusLineSearchListener f1230b;

    /* JADX INFO: renamed from: c */
    private BusLineQuery f1231c;

    /* JADX INFO: renamed from: d */
    private BusLineQuery f1232d;

    /* JADX INFO: renamed from: e */
    private int f1233e;

    /* JADX INFO: renamed from: f */
    private ArrayList<BusLineResult> f1234f = new ArrayList<>();

    /* JADX INFO: renamed from: g */
    private Handler f1235g;

    /* JADX INFO: renamed from: a */
    private boolean m2250a(int i) {
        return i < this.f1233e && i >= 0;
    }

    @Override // com.amap.api.services.interfaces.IBusLineSearch
    public final BusLineQuery getQuery() {
        return this.f1231c;
    }

    @Override // com.amap.api.services.interfaces.IBusLineSearch
    public final void setOnBusLineSearchListener(BusLineSearch.OnBusLineSearchListener onBusLineSearchListener) {
        this.f1230b = onBusLineSearchListener;
    }

    public C0691hj(Context context, BusLineQuery busLineQuery) throws AMapException {
        this.f1235g = null;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1229a = context.getApplicationContext();
        this.f1231c = busLineQuery;
        if (busLineQuery != null) {
            this.f1232d = busLineQuery.m7792clone();
        }
        this.f1235g = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IBusLineSearch
    public final BusLineResult searchBusLine() throws AMapException {
        try {
            C0653fz.m2029a(this.f1229a);
            if (this.f1232d == null || !m2249a()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!this.f1231c.weakEquals(this.f1232d)) {
                this.f1232d = this.f1231c.m7792clone();
                this.f1233e = 0;
                ArrayList<BusLineResult> arrayList = this.f1234f;
                if (arrayList != null) {
                    arrayList.clear();
                }
            }
            if (this.f1233e == 0) {
                BusLineResult busLineResult = (BusLineResult) new C0639fl(this.f1229a, this.f1231c.m7792clone()).m1872d();
                m2248a(busLineResult);
                return busLineResult;
            }
            BusLineResult busLineResultM2252b = m2252b(this.f1231c.getPageNumber());
            if (busLineResultM2252b != null) {
                return busLineResultM2252b;
            }
            BusLineResult busLineResult2 = (BusLineResult) new C0639fl(this.f1229a, this.f1231c).m1872d();
            this.f1234f.set(this.f1231c.getPageNumber(), busLineResult2);
            return busLineResult2;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "BusLineSearch", "searchBusLine");
            throw new AMapException(e.getErrorMessage());
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2248a(BusLineResult busLineResult) {
        int i;
        this.f1234f = new ArrayList<>();
        int i2 = 0;
        while (true) {
            i = this.f1233e;
            if (i2 >= i) {
                break;
            }
            this.f1234f.add(null);
            i2++;
        }
        if (i < 0 || !m2250a(this.f1231c.getPageNumber())) {
            return;
        }
        this.f1234f.set(this.f1231c.getPageNumber(), busLineResult);
    }

    /* JADX INFO: renamed from: b */
    private BusLineResult m2252b(int i) {
        if (!m2250a(i)) {
            throw new IllegalArgumentException("page out of range");
        }
        return this.f1234f.get(i);
    }

    @Override // com.amap.api.services.interfaces.IBusLineSearch
    public final void searchBusLineAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hj.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    try {
                        try {
                            messageObtainMessage.arg1 = 3;
                            messageObtainMessage.what = 1000;
                            HandlerC0656gb.b bVar = new HandlerC0656gb.b();
                            messageObtainMessage.obj = bVar;
                            bVar.f1082b = C0691hj.this.f1230b;
                            bVar.f1081a = C0691hj.this.searchBusLine();
                        } catch (AMapException e) {
                            messageObtainMessage.what = e.getErrorCode();
                        }
                    } finally {
                        C0691hj.this.f1235g.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.services.interfaces.IBusLineSearch
    public final void setQuery(BusLineQuery busLineQuery) {
        if (this.f1231c.weakEquals(busLineQuery)) {
            return;
        }
        this.f1231c = busLineQuery;
        this.f1232d = busLineQuery.m7792clone();
    }

    /* JADX INFO: renamed from: a */
    private boolean m2249a() {
        BusLineQuery busLineQuery = this.f1231c;
        return (busLineQuery == null || C0644fq.m1912a(busLineQuery.getQueryString())) ? false : true;
    }
}
