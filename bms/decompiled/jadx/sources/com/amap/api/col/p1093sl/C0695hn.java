package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.district.DistrictResult;
import com.amap.api.services.district.DistrictSearch;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.api.services.interfaces.IDistrictSearch;
import java.util.HashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hn */
/* JADX INFO: compiled from: DistrictSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0695hn implements IDistrictSearch {

    /* JADX INFO: renamed from: f */
    private static HashMap<Integer, DistrictResult> f1262f;

    /* JADX INFO: renamed from: a */
    private Context f1263a;

    /* JADX INFO: renamed from: b */
    private DistrictSearchQuery f1264b;

    /* JADX INFO: renamed from: c */
    private DistrictSearch.OnDistrictSearchListener f1265c;

    /* JADX INFO: renamed from: d */
    private DistrictSearchQuery f1266d;

    /* JADX INFO: renamed from: e */
    private int f1267e;

    /* JADX INFO: renamed from: g */
    private Handler f1268g;

    /* JADX INFO: renamed from: a */
    private boolean m2275a() {
        return this.f1264b != null;
    }

    /* JADX INFO: renamed from: b */
    private boolean m2277b(int i) {
        return i < this.f1267e && i >= 0;
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final DistrictSearchQuery getQuery() {
        return this.f1264b;
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void setOnDistrictSearchListener(DistrictSearch.OnDistrictSearchListener onDistrictSearchListener) {
        this.f1265c = onDistrictSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void setQuery(DistrictSearchQuery districtSearchQuery) {
        this.f1264b = districtSearchQuery;
    }

    public C0695hn(Context context) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1263a = context.getApplicationContext();
        this.f1268g = HandlerC0656gb.m2070a();
    }

    /* JADX INFO: renamed from: a */
    private void m2274a(DistrictResult districtResult) {
        int i;
        f1262f = new HashMap<>();
        DistrictSearchQuery districtSearchQuery = this.f1264b;
        if (districtSearchQuery == null || districtResult == null || (i = this.f1267e) <= 0 || i <= districtSearchQuery.getPageNum()) {
            return;
        }
        f1262f.put(Integer.valueOf(this.f1264b.getPageNum()), districtResult);
    }

    /* JADX INFO: renamed from: a */
    private DistrictResult m2272a(int i) throws AMapException {
        if (!m2277b(i)) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        return f1262f.get(Integer.valueOf(i));
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final DistrictResult searchDistrict() throws AMapException {
        DistrictResult districtResultM2272a;
        int i;
        try {
            DistrictResult districtResult = new DistrictResult();
            C0653fz.m2029a(this.f1263a);
            if (!m2275a()) {
                this.f1264b = new DistrictSearchQuery();
            }
            districtResult.setQuery(this.f1264b.m7796clone());
            if (!this.f1264b.weakEquals(this.f1266d)) {
                this.f1267e = 0;
                this.f1266d = this.f1264b.m7796clone();
                HashMap<Integer, DistrictResult> map = f1262f;
                if (map != null) {
                    map.clear();
                }
            }
            if (this.f1267e == 0) {
                districtResultM2272a = new C0646fs(this.f1263a, this.f1264b.m7796clone()).m1872d();
                if (districtResultM2272a == null) {
                    return districtResultM2272a;
                }
                this.f1267e = districtResultM2272a.getPageCount();
                m2274a(districtResultM2272a);
            } else {
                districtResultM2272a = m2272a(this.f1264b.getPageNum());
                if (districtResultM2272a == null) {
                    districtResultM2272a = new C0646fs(this.f1263a, this.f1264b.m7796clone()).m1872d();
                    DistrictSearchQuery districtSearchQuery = this.f1264b;
                    if (districtSearchQuery != null && districtResultM2272a != null && (i = this.f1267e) > 0 && i > districtSearchQuery.getPageNum()) {
                        f1262f.put(Integer.valueOf(this.f1264b.getPageNum()), districtResultM2272a);
                    }
                }
            }
            return districtResultM2272a;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "DistrictSearch", "searchDistrict");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void searchDistrictAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hn.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    DistrictResult districtResult = new DistrictResult();
                    districtResult.setQuery(C0695hn.this.f1264b);
                    try {
                        try {
                            districtResult = C0695hn.this.searchDistrict();
                            if (districtResult != null) {
                                districtResult.setAMapException(new AMapException());
                            }
                        } finally {
                            messageObtainMessage.arg1 = 4;
                            messageObtainMessage.obj = C0695hn.this.f1265c;
                            Bundle bundle = new Bundle();
                            bundle.putParcelable("result", districtResult);
                            messageObtainMessage.setData(bundle);
                            if (C0695hn.this.f1268g != null) {
                                C0695hn.this.f1268g.sendMessage(messageObtainMessage);
                            }
                        }
                    } catch (AMapException e) {
                        districtResult.setAMapException(e);
                        messageObtainMessage.arg1 = 4;
                        messageObtainMessage.obj = C0695hn.this.f1265c;
                        Bundle bundle2 = new Bundle();
                        bundle2.putParcelable("result", districtResult);
                        messageObtainMessage.setData(bundle2);
                        if (C0695hn.this.f1268g != null) {
                            C0695hn.this.f1268g.sendMessage(messageObtainMessage);
                        }
                    } catch (Throwable th) {
                        C0644fq.m1911a(th, "DistrictSearch", "searchDistrictAnsyThrowable");
                        messageObtainMessage.arg1 = 4;
                        messageObtainMessage.obj = C0695hn.this.f1265c;
                        Bundle bundle3 = new Bundle();
                        bundle3.putParcelable("result", districtResult);
                        messageObtainMessage.setData(bundle3);
                        if (C0695hn.this.f1268g != null) {
                            C0695hn.this.f1268g.sendMessage(messageObtainMessage);
                        }
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void searchDistrictAnsy() {
        searchDistrictAsyn();
    }
}
