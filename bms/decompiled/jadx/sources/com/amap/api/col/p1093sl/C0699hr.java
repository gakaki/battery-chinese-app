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
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.interfaces.IPoiSearch;
import com.amap.api.services.poisearch.PoiResult;
import com.amap.api.services.poisearch.PoiSearch;
import com.autonavi.base.p001ae.gmap.glyph.FontStyle;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hr */
/* JADX INFO: compiled from: PoiSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0699hr implements IPoiSearch {

    /* JADX INFO: renamed from: i */
    private static HashMap<Integer, PoiResult> f1300i;

    /* JADX INFO: renamed from: a */
    private PoiSearch.SearchBound f1301a;

    /* JADX INFO: renamed from: b */
    private PoiSearch.Query f1302b;

    /* JADX INFO: renamed from: c */
    private Context f1303c;

    /* JADX INFO: renamed from: d */
    private PoiSearch.OnPoiSearchListener f1304d;

    /* JADX INFO: renamed from: e */
    private String f1305e = "zh-CN";

    /* JADX INFO: renamed from: f */
    private PoiSearch.Query f1306f;

    /* JADX INFO: renamed from: g */
    private PoiSearch.SearchBound f1307g;

    /* JADX INFO: renamed from: h */
    private int f1308h;

    /* JADX INFO: renamed from: j */
    private Handler f1309j;

    /* JADX INFO: renamed from: b */
    private boolean m2304b(int i) {
        return i <= this.f1308h && i >= 0;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final PoiSearch.SearchBound getBound() {
        return this.f1301a;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final String getLanguage() {
        return this.f1305e;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final PoiSearch.Query getQuery() {
        return this.f1302b;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final void setBound(PoiSearch.SearchBound searchBound) {
        this.f1301a = searchBound;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final void setOnPoiSearchListener(PoiSearch.OnPoiSearchListener onPoiSearchListener) {
        this.f1304d = onPoiSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final void setQuery(PoiSearch.Query query) {
        this.f1302b = query;
    }

    public C0699hr(Context context, PoiSearch.Query query) throws AMapException {
        this.f1309j = null;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1303c = context.getApplicationContext();
        setQuery(query);
        this.f1309j = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final void setLanguage(String str) {
        if ("en".equals(str)) {
            this.f1305e = "en";
        } else {
            this.f1305e = "zh-CN";
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m2301a() {
        PoiSearch.Query query = this.f1302b;
        if (query == null) {
            return false;
        }
        return (C0644fq.m1912a(query.getQueryString()) && C0644fq.m1912a(this.f1302b.getCategory())) ? false : true;
    }

    /* JADX INFO: renamed from: b */
    private boolean m2303b() {
        PoiSearch.SearchBound bound = getBound();
        return bound != null && bound.getShape().equals("Bound");
    }

    /* JADX INFO: renamed from: c */
    private boolean m2305c() {
        PoiSearch.SearchBound bound = getBound();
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

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final PoiResult searchPOI() throws AMapException {
        try {
            C0653fz.m2029a(this.f1303c);
            if (!m2303b() && !m2301a()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!m2305c()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            PoiSearch.Query query = this.f1302b;
            if (query == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if ((!query.queryEquals(this.f1306f) && this.f1301a == null) || (!this.f1302b.queryEquals(this.f1306f) && !this.f1301a.equals(this.f1307g))) {
                this.f1308h = 0;
                this.f1306f = this.f1302b.m7797clone();
                PoiSearch.SearchBound searchBound = this.f1301a;
                if (searchBound != null) {
                    this.f1307g = searchBound.m7798clone();
                }
                HashMap<Integer, PoiResult> map = f1300i;
                if (map != null) {
                    map.clear();
                }
            }
            PoiSearch.SearchBound searchBound2 = this.f1301a;
            PoiSearch.SearchBound searchBoundClone = searchBound2 != null ? searchBound2.m7798clone() : null;
            C0673gs.m2143a().m2149a(this.f1302b.getQueryString());
            this.f1302b.setPageNum(C0673gs.m2143a().m2170k(this.f1302b.getPageNum()));
            this.f1302b.setPageSize(C0673gs.m2143a().m2171l(this.f1302b.getPageSize()));
            if (this.f1308h == 0) {
                PoiResult poiResultD = new C0663gi(this.f1303c, new C0667gm(this.f1302b.m7797clone(), searchBoundClone)).m1872d();
                m2300a(poiResultD);
                return poiResultD;
            }
            PoiResult poiResultM2299a = m2299a(this.f1302b.getPageNum());
            if (poiResultM2299a != null) {
                return poiResultM2299a;
            }
            PoiResult poiResultD2 = new C0663gi(this.f1303c, new C0667gm(this.f1302b.m7797clone(), searchBoundClone)).m1872d();
            f1300i.put(Integer.valueOf(this.f1302b.getPageNum()), poiResultD2);
            return poiResultD2;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "PoiSearch", "searchPOI");
            throw new AMapException(e.getErrorMessage());
        }
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final void searchPOIAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hr.1
                @Override // java.lang.Runnable
                public final void run() {
                    HandlerC0656gb.j jVar;
                    Message messageObtainMessage = C0699hr.this.f1309j.obtainMessage();
                    messageObtainMessage.arg1 = 6;
                    messageObtainMessage.what = FontStyle.WEIGHT_SEMI_BOLD;
                    Bundle bundle = new Bundle();
                    PoiResult poiResultSearchPOI = null;
                    try {
                        try {
                            poiResultSearchPOI = C0699hr.this.searchPOI();
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                            jVar = new HandlerC0656gb.j();
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                            jVar = new HandlerC0656gb.j();
                        }
                        jVar.f1098b = C0699hr.this.f1304d;
                        jVar.f1097a = poiResultSearchPOI;
                        messageObtainMessage.obj = jVar;
                        messageObtainMessage.setData(bundle);
                        C0699hr.this.f1309j.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        HandlerC0656gb.j jVar2 = new HandlerC0656gb.j();
                        jVar2.f1098b = C0699hr.this.f1304d;
                        jVar2.f1097a = poiResultSearchPOI;
                        messageObtainMessage.obj = jVar2;
                        messageObtainMessage.setData(bundle);
                        C0699hr.this.f1309j.sendMessage(messageObtainMessage);
                        throw th;
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final PoiItem searchPOIId(String str) throws AMapException {
        C0653fz.m2029a(this.f1303c);
        PoiSearch.Query query = this.f1302b;
        return new C0661gg(this.f1303c, str, query != null ? query.m7797clone() : null).m1872d();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearch
    public final void searchPOIIdAsyn(final String str) {
        C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hr.2
            @Override // java.lang.Runnable
            public final void run() {
                HandlerC0656gb.h hVar;
                Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                messageObtainMessage.arg1 = 6;
                messageObtainMessage.what = 602;
                Bundle bundle = new Bundle();
                PoiItem poiItemSearchPOIId = null;
                try {
                    try {
                        poiItemSearchPOIId = C0699hr.this.searchPOIId(str);
                        bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        hVar = new HandlerC0656gb.h();
                    } catch (AMapException e) {
                        C0644fq.m1911a(e, "PoiSearch", "searchPOIIdAsyn");
                        bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        hVar = new HandlerC0656gb.h();
                    }
                    hVar.f1094b = C0699hr.this.f1304d;
                    hVar.f1093a = poiItemSearchPOIId;
                    messageObtainMessage.obj = hVar;
                    messageObtainMessage.setData(bundle);
                    C0699hr.this.f1309j.sendMessage(messageObtainMessage);
                } catch (Throwable th) {
                    HandlerC0656gb.h hVar2 = new HandlerC0656gb.h();
                    hVar2.f1094b = C0699hr.this.f1304d;
                    hVar2.f1093a = poiItemSearchPOIId;
                    messageObtainMessage.obj = hVar2;
                    messageObtainMessage.setData(bundle);
                    C0699hr.this.f1309j.sendMessage(messageObtainMessage);
                    throw th;
                }
            }
        });
    }

    /* JADX INFO: renamed from: a */
    private void m2300a(PoiResult poiResult) {
        int i;
        f1300i = new HashMap<>();
        PoiSearch.Query query = this.f1302b;
        if (query == null || poiResult == null || (i = this.f1308h) <= 0 || i <= query.getPageNum()) {
            return;
        }
        f1300i.put(Integer.valueOf(this.f1302b.getPageNum()), poiResult);
    }

    /* JADX INFO: renamed from: a */
    private PoiResult m2299a(int i) {
        if (!m2304b(i)) {
            throw new IllegalArgumentException("page out of range");
        }
        return f1300i.get(Integer.valueOf(i));
    }
}
