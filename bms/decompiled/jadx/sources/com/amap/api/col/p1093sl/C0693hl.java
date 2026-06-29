package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.services.cloud.CloudItemDetail;
import com.amap.api.services.cloud.CloudResult;
import com.amap.api.services.cloud.CloudSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.ICloudSearch;
import com.autonavi.base.p001ae.gmap.glyph.FontStyle;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hl */
/* JADX INFO: compiled from: CloudSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0693hl implements ICloudSearch {

    /* JADX INFO: renamed from: a */
    private Context f1245a;

    /* JADX INFO: renamed from: b */
    private CloudSearch.OnCloudSearchListener f1246b;

    /* JADX INFO: renamed from: c */
    private CloudSearch.Query f1247c;

    /* JADX INFO: renamed from: d */
    private int f1248d;

    /* JADX INFO: renamed from: e */
    private HashMap<Integer, CloudResult> f1249e;

    /* JADX INFO: renamed from: f */
    private Handler f1250f;

    /* JADX INFO: renamed from: b */
    private boolean m2267b(int i) {
        return i <= this.f1248d && i > 0;
    }

    @Override // com.amap.api.services.interfaces.ICloudSearch
    public final void setOnCloudSearchListener(CloudSearch.OnCloudSearchListener onCloudSearchListener) {
        this.f1246b = onCloudSearchListener;
    }

    public C0693hl(Context context) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1245a = context.getApplicationContext();
        this.f1250f = HandlerC0656gb.m2070a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r1v13, types: [com.amap.api.services.cloud.CloudResult] */
    /* JADX WARN: Type inference failed for: r1v2, types: [com.amap.api.services.cloud.CloudResult] */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    /* JADX INFO: renamed from: a */
    public CloudResult m2263a(CloudSearch.Query query) throws AMapException {
        ?? r0;
        ?? r02 = 0;
        try {
        } catch (Throwable th) {
            th = th;
        }
        if (!m2268b(query)) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        if (!query.queryEquals(this.f1247c)) {
            this.f1248d = 0;
            this.f1247c = query.m7794clone();
            HashMap<Integer, CloudResult> map = this.f1249e;
            if (map != null) {
                map.clear();
            }
        }
        ?? r1 = this.f1248d;
        try {
        } catch (Throwable th2) {
            th = th2;
            r02 = r1;
            C0644fq.m1911a(th, "CloudSearch", "searchCloud");
            if (th instanceof AMapException) {
                throw th;
            }
            th.printStackTrace();
            r0 = r02;
        }
        if (r1 == 0) {
            CloudResult cloudResultD = new C0642fo(this.f1245a, query).m1872d();
            m2265a(cloudResultD, query);
            r1 = cloudResultD;
        } else {
            CloudResult cloudResultM2261a = m2261a(query.getPageNum());
            r0 = cloudResultM2261a;
            if (cloudResultM2261a == null) {
                CloudResult cloudResultD2 = new C0642fo(this.f1245a, query).m1872d();
                this.f1249e.put(Integer.valueOf(query.getPageNum()), cloudResultD2);
                r1 = cloudResultD2;
            }
            return r0;
        }
        return r1;
    }

    @Override // com.amap.api.services.interfaces.ICloudSearch
    public final void searchCloudAsyn(final CloudSearch.Query query) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hl.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    try {
                        try {
                            messageObtainMessage.arg1 = 12;
                            messageObtainMessage.what = FontStyle.WEIGHT_BOLD;
                            HandlerC0656gb.e eVar = new HandlerC0656gb.e();
                            eVar.f1088b = C0693hl.this.f1246b;
                            messageObtainMessage.obj = eVar;
                            eVar.f1087a = C0693hl.this.m2263a(query);
                            messageObtainMessage.arg2 = 1000;
                        } catch (AMapException e) {
                            messageObtainMessage.arg2 = e.getErrorCode();
                        }
                    } finally {
                        C0693hl.this.f1250f.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public CloudItemDetail m2260a(String str, String str2) throws AMapException {
        if (str == null || str.trim().equals("")) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        if (str2 == null || str2.trim().equals("")) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        try {
            return new C0641fn(this.f1245a, new C0666gl(str, str2)).m1872d();
        } catch (Throwable th) {
            C0644fq.m1911a(th, "CloudSearch", "searchCloudDetail");
            if (th instanceof AMapException) {
                throw th;
            }
            th.printStackTrace();
            return null;
        }
    }

    @Override // com.amap.api.services.interfaces.ICloudSearch
    public final void searchCloudDetailAsyn(final String str, final String str2) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hl.2
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    try {
                        try {
                            messageObtainMessage.arg1 = 12;
                            messageObtainMessage.what = 701;
                            HandlerC0656gb.d dVar = new HandlerC0656gb.d();
                            dVar.f1086b = C0693hl.this.f1246b;
                            messageObtainMessage.obj = dVar;
                            dVar.f1085a = C0693hl.this.m2260a(str, str2);
                            messageObtainMessage.arg2 = 1000;
                        } catch (AMapException e) {
                            messageObtainMessage.arg2 = e.getErrorCode();
                        }
                    } finally {
                        C0693hl.this.f1250f.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2265a(CloudResult cloudResult, CloudSearch.Query query) {
        HashMap<Integer, CloudResult> map = new HashMap<>();
        this.f1249e = map;
        if (this.f1248d > 0) {
            map.put(Integer.valueOf(query.getPageNum()), cloudResult);
        }
    }

    /* JADX INFO: renamed from: a */
    private CloudResult m2261a(int i) {
        if (!m2267b(i)) {
            throw new IllegalArgumentException("page out of range");
        }
        return this.f1249e.get(Integer.valueOf(i));
    }

    /* JADX INFO: renamed from: b */
    private static boolean m2268b(CloudSearch.Query query) {
        if (query == null || C0644fq.m1912a(query.getTableID()) || query.getBound() == null) {
            return false;
        }
        if (query.getBound() != null && query.getBound().getShape().equals("Bound") && query.getBound().getCenter() == null) {
            return false;
        }
        if (query.getBound() != null && query.getBound().getShape().equals("Rectangle")) {
            LatLonPoint lowerLeft = query.getBound().getLowerLeft();
            LatLonPoint upperRight = query.getBound().getUpperRight();
            if (lowerLeft == null || upperRight == null || lowerLeft.getLatitude() >= upperRight.getLatitude() || lowerLeft.getLongitude() >= upperRight.getLongitude()) {
                return false;
            }
        }
        if (query.getBound() == null || !query.getBound().getShape().equals("Polygon")) {
            return true;
        }
        List<LatLonPoint> polyGonList = query.getBound().getPolyGonList();
        for (int i = 0; i < polyGonList.size(); i++) {
            if (polyGonList.get(i) == null) {
                return false;
            }
        }
        return true;
    }
}
