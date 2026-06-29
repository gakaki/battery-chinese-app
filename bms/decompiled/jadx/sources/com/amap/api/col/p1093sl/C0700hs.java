package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.interfaces.IPoiSearchV2;
import com.amap.api.services.poisearch.PoiResultV2;
import com.amap.api.services.poisearch.PoiSearchV2;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hs */
/* JADX INFO: compiled from: PoiSearchCoreV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0700hs implements IPoiSearchV2 {

    /* JADX INFO: renamed from: i */
    private static HashMap<Integer, PoiResultV2> f1313i;

    /* JADX INFO: renamed from: a */
    private PoiSearchV2.SearchBound f1314a;

    /* JADX INFO: renamed from: b */
    private PoiSearchV2.Query f1315b;

    /* JADX INFO: renamed from: c */
    private Context f1316c;

    /* JADX INFO: renamed from: d */
    private PoiSearchV2.OnPoiSearchListener f1317d;

    /* JADX INFO: renamed from: e */
    private String f1318e = "zh-CN";

    /* JADX INFO: renamed from: f */
    private PoiSearchV2.Query f1319f;

    /* JADX INFO: renamed from: g */
    private PoiSearchV2.SearchBound f1320g;

    /* JADX INFO: renamed from: h */
    private int f1321h;

    /* JADX INFO: renamed from: j */
    private Handler f1322j;

    /* JADX INFO: renamed from: b */
    private boolean m2312b(int i) {
        return i <= this.f1321h && i >= 0;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final PoiSearchV2.SearchBound getBound() {
        return this.f1314a;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final String getLanguage() {
        return this.f1318e;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final PoiSearchV2.Query getQuery() {
        return this.f1315b;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setBound(PoiSearchV2.SearchBound searchBound) {
        this.f1314a = searchBound;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setOnPoiSearchListener(PoiSearchV2.OnPoiSearchListener onPoiSearchListener) {
        this.f1317d = onPoiSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setQuery(PoiSearchV2.Query query) {
        this.f1315b = query;
    }

    public C0700hs(Context context, PoiSearchV2.Query query) throws AMapException {
        this.f1322j = null;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1316c = context.getApplicationContext();
        setQuery(query);
        this.f1322j = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setLanguage(String str) {
        if ("en".equals(str)) {
            this.f1318e = "en";
        } else {
            this.f1318e = "zh-CN";
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m2309a() {
        PoiSearchV2.Query query = this.f1315b;
        if (query == null) {
            return false;
        }
        return (C0644fq.m1912a(query.getQueryString()) && C0644fq.m1912a(this.f1315b.getCategory())) ? false : true;
    }

    /* JADX INFO: renamed from: b */
    private boolean m2311b() {
        PoiSearchV2.SearchBound bound = getBound();
        return bound != null && bound.getShape().equals("Bound");
    }

    /* JADX INFO: renamed from: c */
    private boolean m2313c() {
        PoiSearchV2.SearchBound bound = getBound();
        if (bound == null) {
            return true;
        }
        if (bound.getShape().equals("Bound")) {
            return bound.getCenter() != null;
        }
        if (bound.getShape().equals("Polygon")) {
            List<LatLonPoint> polyGonList = bound.getPolyGonList();
            if (polyGonList == null || polyGonList.size() == 0) {
                return false;
            }
            for (int i = 0; i < polyGonList.size(); i++) {
                if (polyGonList.get(i) == null) {
                    return false;
                }
            }
            return true;
        }
        if (!bound.getShape().equals("Rectangle")) {
            return true;
        }
        LatLonPoint lowerLeft = bound.getLowerLeft();
        LatLonPoint upperRight = bound.getUpperRight();
        return lowerLeft != null && upperRight != null && lowerLeft.getLatitude() < upperRight.getLatitude() && lowerLeft.getLongitude() < upperRight.getLongitude();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final PoiResultV2 searchPOI() throws AMapException {
        try {
            C0653fz.m2029a(this.f1316c);
            if (!m2311b() && !m2309a()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!m2313c()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            PoiSearchV2.Query query = this.f1315b;
            if (query == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if ((!query.queryEquals(this.f1319f) && this.f1314a == null) || (!this.f1315b.queryEquals(this.f1319f) && !this.f1314a.equals(this.f1320g))) {
                this.f1321h = 0;
                this.f1319f = this.f1315b.m7799clone();
                PoiSearchV2.SearchBound searchBound = this.f1314a;
                if (searchBound != null) {
                    this.f1320g = searchBound.m7800clone();
                }
                HashMap<Integer, PoiResultV2> map = f1313i;
                if (map != null) {
                    map.clear();
                }
            }
            PoiSearchV2.SearchBound searchBound2 = this.f1314a;
            PoiSearchV2.SearchBound searchBoundClone = searchBound2 != null ? searchBound2.m7800clone() : null;
            C0673gs.m2143a().m2149a(this.f1315b.getQueryString());
            this.f1315b.setPageNum(C0673gs.m2143a().m2170k(this.f1315b.getPageNum()));
            this.f1315b.setPageSize(C0673gs.m2143a().m2171l(this.f1315b.getPageSize()));
            if (this.f1321h == 0) {
                PoiResultV2 poiResultV2D = new C0664gj(this.f1316c, new C0668gn(this.f1315b.m7799clone(), searchBoundClone)).m1872d();
                m2308a(poiResultV2D);
                return poiResultV2D;
            }
            PoiResultV2 poiResultV2M2307a = m2307a(this.f1315b.getPageNum());
            if (poiResultV2M2307a != null) {
                return poiResultV2M2307a;
            }
            PoiResultV2 poiResultV2D2 = new C0664gj(this.f1316c, new C0668gn(this.f1315b.m7799clone(), searchBoundClone)).m1872d();
            f1313i.put(Integer.valueOf(this.f1315b.getPageNum()), poiResultV2D2);
            return poiResultV2D2;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "PoiSearch", "searchPOI");
            throw new AMapException(e.getErrorMessage());
        }
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void searchPOIAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hs.1
                @Override // java.lang.Runnable
                public final void run() {
                    HandlerC0656gb.k kVar;
                    Message messageObtainMessage = C0700hs.this.f1322j.obtainMessage();
                    messageObtainMessage.arg1 = 19;
                    messageObtainMessage.what = 603;
                    Bundle bundle = new Bundle();
                    PoiResultV2 poiResultV2SearchPOI = null;
                    try {
                        try {
                            poiResultV2SearchPOI = C0700hs.this.searchPOI();
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                            kVar = new HandlerC0656gb.k();
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                            kVar = new HandlerC0656gb.k();
                        }
                        kVar.f1100b = C0700hs.this.f1317d;
                        kVar.f1099a = poiResultV2SearchPOI;
                        messageObtainMessage.obj = kVar;
                        messageObtainMessage.setData(bundle);
                        C0700hs.this.f1322j.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        HandlerC0656gb.k kVar2 = new HandlerC0656gb.k();
                        kVar2.f1100b = C0700hs.this.f1317d;
                        kVar2.f1099a = poiResultV2SearchPOI;
                        messageObtainMessage.obj = kVar2;
                        messageObtainMessage.setData(bundle);
                        C0700hs.this.f1322j.sendMessage(messageObtainMessage);
                        throw th;
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final PoiItemV2 searchPOIId(String str) throws AMapException {
        C0653fz.m2029a(this.f1316c);
        PoiSearchV2.Query query = this.f1315b;
        return new C0662gh(this.f1316c, str, query != null ? query.m7799clone() : null).m1872d();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void searchPOIIdAsyn(final String str) {
        C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hs.2
            @Override // java.lang.Runnable
            public final void run() {
                HandlerC0656gb.i iVar;
                Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                messageObtainMessage.arg1 = 19;
                messageObtainMessage.what = 604;
                Bundle bundle = new Bundle();
                PoiItemV2 poiItemV2SearchPOIId = null;
                try {
                    try {
                        poiItemV2SearchPOIId = C0700hs.this.searchPOIId(str);
                        bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        iVar = new HandlerC0656gb.i();
                    } catch (AMapException e) {
                        C0644fq.m1911a(e, "PoiSearch", "searchPOIIdAsyn");
                        bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        iVar = new HandlerC0656gb.i();
                    }
                    iVar.f1096b = C0700hs.this.f1317d;
                    iVar.f1095a = poiItemV2SearchPOIId;
                    messageObtainMessage.obj = iVar;
                    messageObtainMessage.setData(bundle);
                    C0700hs.this.f1322j.sendMessage(messageObtainMessage);
                } catch (Throwable th) {
                    HandlerC0656gb.i iVar2 = new HandlerC0656gb.i();
                    iVar2.f1096b = C0700hs.this.f1317d;
                    iVar2.f1095a = poiItemV2SearchPOIId;
                    messageObtainMessage.obj = iVar2;
                    messageObtainMessage.setData(bundle);
                    C0700hs.this.f1322j.sendMessage(messageObtainMessage);
                    throw th;
                }
            }
        });
    }

    /* JADX INFO: renamed from: a */
    private void m2308a(PoiResultV2 poiResultV2) {
        int i;
        f1313i = new HashMap<>();
        PoiSearchV2.Query query = this.f1315b;
        if (query == null || poiResultV2 == null || (i = this.f1321h) <= 0 || i <= query.getPageNum()) {
            return;
        }
        f1313i.put(Integer.valueOf(this.f1315b.getPageNum()), poiResultV2);
    }

    /* JADX INFO: renamed from: a */
    private PoiResultV2 m2307a(int i) {
        if (!m2312b(i)) {
            throw new IllegalArgumentException("page out of range");
        }
        return f1313i.get(Integer.valueOf(i));
    }
}
