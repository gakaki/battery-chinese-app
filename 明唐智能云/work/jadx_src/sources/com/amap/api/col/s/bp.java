package com.amap.api.col.s;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.s.cf;
import com.amap.api.col.s.y;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.interfaces.IPoiSearchV2;
import com.amap.api.services.poisearch.PoiResultV2;
import com.amap.api.services.poisearch.PoiSearchV2;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: compiled from: PoiSearchCoreV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class bp implements IPoiSearchV2 {
    private static HashMap<Integer, PoiResultV2> i;
    private PoiSearchV2.SearchBound a;
    private PoiSearchV2.Query b;
    private Context c;
    private PoiSearchV2.OnPoiSearchListener d;
    private String e = "zh-CN";
    private PoiSearchV2.Query f;
    private PoiSearchV2.SearchBound g;
    private int h;
    private Handler j;

    public bp(Context context, PoiSearchV2.Query query) throws AMapException {
        this.j = null;
        cg cgVarA = cf.a(context, m.a(false));
        if (cgVarA.a != cf.c.SuccessCode) {
            throw new AMapException(cgVarA.b, 1, cgVarA.b, cgVarA.a.a());
        }
        this.c = context.getApplicationContext();
        setQuery(query);
        this.j = y.a();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setOnPoiSearchListener(PoiSearchV2.OnPoiSearchListener onPoiSearchListener) {
        this.d = onPoiSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setLanguage(String str) {
        if ("en".equals(str)) {
            this.e = "en";
        } else {
            this.e = "zh-CN";
        }
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final String getLanguage() {
        return this.e;
    }

    private boolean a() {
        PoiSearchV2.Query query = this.b;
        if (query == null) {
            return false;
        }
        return (n.a(query.getQueryString()) && n.a(this.b.getCategory())) ? false : true;
    }

    private boolean b() {
        PoiSearchV2.SearchBound bound = getBound();
        return bound != null && bound.getShape().equals("Bound");
    }

    private boolean c() {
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
            for (int i2 = 0; i2 < polyGonList.size(); i2++) {
                if (polyGonList.get(i2) == null) {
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
            w.a(this.c);
            if (!b() && !a()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!c()) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (this.b == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if ((!this.b.queryEquals(this.f) && this.a == null) || (!this.b.queryEquals(this.f) && !this.a.equals(this.g))) {
                this.h = 0;
                this.f = this.b.m174clone();
                if (this.a != null) {
                    this.g = this.a.m175clone();
                }
                if (i != null) {
                    i.clear();
                }
            }
            PoiSearchV2.SearchBound searchBoundClone = this.a != null ? this.a.m175clone() : null;
            ap.a().a(this.b.getQueryString());
            this.b.setPageNum(ap.a().k(this.b.getPageNum()));
            this.b.setPageSize(ap.a().l(this.b.getPageSize()));
            if (this.h == 0) {
                PoiResultV2 poiResultV2C = new ag(this.c, new ak(this.b.m174clone(), searchBoundClone)).c();
                a(poiResultV2C);
                return poiResultV2C;
            }
            PoiResultV2 poiResultV2A = a(this.b.getPageNum());
            if (poiResultV2A != null) {
                return poiResultV2A;
            }
            PoiResultV2 poiResultV2C2 = new ag(this.c, new ak(this.b.m174clone(), searchBoundClone)).c();
            i.put(Integer.valueOf(this.b.getPageNum()), poiResultV2C2);
            return poiResultV2C2;
        } catch (AMapException e) {
            n.a(e, "PoiSearch", "searchPOI");
            throw new AMapException(e.getErrorMessage());
        }
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void searchPOIAsyn() {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.bp.1
                @Override // java.lang.Runnable
                public final void run() {
                    y.k kVar;
                    Message messageObtainMessage = bp.this.j.obtainMessage();
                    messageObtainMessage.arg1 = 19;
                    messageObtainMessage.what = 603;
                    Bundle bundle = new Bundle();
                    PoiResultV2 poiResultV2SearchPOI = null;
                    try {
                        try {
                            poiResultV2SearchPOI = bp.this.searchPOI();
                            bundle.putInt("errorCode", 1000);
                            kVar = new y.k();
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                            kVar = new y.k();
                        }
                        kVar.b = bp.this.d;
                        kVar.a = poiResultV2SearchPOI;
                        messageObtainMessage.obj = kVar;
                        messageObtainMessage.setData(bundle);
                        bp.this.j.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        y.k kVar2 = new y.k();
                        kVar2.b = bp.this.d;
                        kVar2.a = poiResultV2SearchPOI;
                        messageObtainMessage.obj = kVar2;
                        messageObtainMessage.setData(bundle);
                        bp.this.j.sendMessage(messageObtainMessage);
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
        w.a(this.c);
        PoiSearchV2.Query query = this.b;
        return new ae(this.c, str, query != null ? query.m174clone() : null).c();
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void searchPOIIdAsyn(final String str) {
        ax.a().a(new Runnable() { // from class: com.amap.api.col.s.bp.2
            @Override // java.lang.Runnable
            public final void run() {
                y.i iVar;
                Message messageObtainMessage = y.a().obtainMessage();
                messageObtainMessage.arg1 = 19;
                messageObtainMessage.what = 604;
                Bundle bundle = new Bundle();
                PoiItemV2 poiItemV2SearchPOIId = null;
                try {
                    try {
                        poiItemV2SearchPOIId = bp.this.searchPOIId(str);
                        bundle.putInt("errorCode", 1000);
                        iVar = new y.i();
                    } catch (AMapException e) {
                        n.a(e, "PoiSearch", "searchPOIIdAsyn");
                        bundle.putInt("errorCode", e.getErrorCode());
                        iVar = new y.i();
                    }
                    iVar.b = bp.this.d;
                    iVar.a = poiItemV2SearchPOIId;
                    messageObtainMessage.obj = iVar;
                    messageObtainMessage.setData(bundle);
                    bp.this.j.sendMessage(messageObtainMessage);
                } catch (Throwable th) {
                    y.i iVar2 = new y.i();
                    iVar2.b = bp.this.d;
                    iVar2.a = poiItemV2SearchPOIId;
                    messageObtainMessage.obj = iVar2;
                    messageObtainMessage.setData(bundle);
                    bp.this.j.sendMessage(messageObtainMessage);
                    throw th;
                }
            }
        });
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setQuery(PoiSearchV2.Query query) {
        this.b = query;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final void setBound(PoiSearchV2.SearchBound searchBound) {
        this.a = searchBound;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final PoiSearchV2.Query getQuery() {
        return this.b;
    }

    @Override // com.amap.api.services.interfaces.IPoiSearchV2
    public final PoiSearchV2.SearchBound getBound() {
        return this.a;
    }

    private void a(PoiResultV2 poiResultV2) {
        int i2;
        i = new HashMap<>();
        PoiSearchV2.Query query = this.b;
        if (query == null || poiResultV2 == null || (i2 = this.h) <= 0 || i2 <= query.getPageNum()) {
            return;
        }
        i.put(Integer.valueOf(this.b.getPageNum()), poiResultV2);
    }

    private PoiResultV2 a(int i2) {
        if (!b(i2)) {
            throw new IllegalArgumentException("page out of range");
        }
        return i.get(Integer.valueOf(i2));
    }

    private boolean b(int i2) {
        return i2 <= this.h && i2 >= 0;
    }
}
