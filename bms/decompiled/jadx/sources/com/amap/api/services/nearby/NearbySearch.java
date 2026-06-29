package com.amap.api.services.nearby;

import android.content.Context;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0698hq;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.INearbySearch;
import io.dcloud.feature.p053gg.dcloud.ADSim;

/* JADX INFO: loaded from: classes.dex */
public class NearbySearch {
    public static final int AMAP = 1;
    public static final int GPS = 0;

    /* JADX INFO: renamed from: a */
    private static NearbySearch f3416a;

    /* JADX INFO: renamed from: b */
    private INearbySearch f3417b;

    public interface NearbyListener {
        void onNearbyInfoSearched(NearbySearchResult nearbySearchResult, int i);

        void onNearbyInfoUploaded(int i);

        void onUserInfoCleared(int i);
    }

    public static synchronized NearbySearch getInstance(Context context) throws AMapException {
        if (f3416a == null) {
            try {
                f3416a = new NearbySearch(context);
            } catch (AMapException e) {
                throw e;
            }
        }
        return f3416a;
    }

    private NearbySearch(Context context) throws AMapException {
        if (this.f3417b == null) {
            try {
                this.f3417b = new C0698hq(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public synchronized void addNearbyListener(NearbyListener nearbyListener) {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.addNearbyListener(nearbyListener);
        }
    }

    public synchronized void removeNearbyListener(NearbyListener nearbyListener) {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.removeNearbyListener(nearbyListener);
        }
    }

    public void clearUserInfoAsyn() {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.clearUserInfoAsyn();
        }
    }

    public void setUserID(String str) {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.setUserID(str);
        }
    }

    public synchronized void startUploadNearbyInfoAuto(UploadInfoCallback uploadInfoCallback, int i) {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.startUploadNearbyInfoAuto(uploadInfoCallback, i);
        }
    }

    public synchronized void stopUploadNearbyInfoAuto() {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.stopUploadNearbyInfoAuto();
        }
    }

    public void uploadNearbyInfoAsyn(UploadInfo uploadInfo) {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.uploadNearbyInfoAsyn(uploadInfo);
        }
    }

    public void searchNearbyInfoAsyn(NearbyQuery nearbyQuery) {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.searchNearbyInfoAsyn(nearbyQuery);
        }
    }

    public NearbySearchResult searchNearbyInfo(NearbyQuery nearbyQuery) throws AMapException {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            return iNearbySearch.searchNearbyInfo(nearbyQuery);
        }
        return null;
    }

    /* JADX INFO: renamed from: com.amap.api.services.nearby.NearbySearch$1 */
    static /* synthetic */ class C09751 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f3418a;

        static {
            int[] iArr = new int[NearbySearchFunctionType.values().length];
            f3418a = iArr;
            try {
                iArr[NearbySearchFunctionType.DISTANCE_SEARCH.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f3418a[NearbySearchFunctionType.DRIVING_DISTANCE_SEARCH.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public static class NearbyQuery {

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3419a;

        /* JADX INFO: renamed from: b */
        private NearbySearchFunctionType f3420b = NearbySearchFunctionType.DISTANCE_SEARCH;

        /* JADX INFO: renamed from: c */
        private int f3421c = 1000;

        /* JADX INFO: renamed from: d */
        private int f3422d = AMapException.CODE_AMAP_CLIENT_ERRORCODE_MISSSING;

        /* JADX INFO: renamed from: e */
        private int f3423e = 1;

        public LatLonPoint getCenterPoint() {
            return this.f3419a;
        }

        public int getCoordType() {
            return this.f3423e;
        }

        public int getRadius() {
            return this.f3421c;
        }

        public int getTimeRange() {
            return this.f3422d;
        }

        public void setCenterPoint(LatLonPoint latLonPoint) {
            this.f3419a = latLonPoint;
        }

        public void setCoordType(int i) {
            if (i == 0 || i == 1) {
                this.f3423e = i;
            } else {
                this.f3423e = 1;
            }
        }

        public void setRadius(int i) {
            if (i > 10000) {
                i = ADSim.INTISPLSH;
            }
            this.f3421c = i;
        }

        public void setTimeRange(int i) {
            if (i < 5) {
                i = 5;
            } else if (i > 86400) {
                i = 86400;
            }
            this.f3422d = i;
        }

        public void setType(NearbySearchFunctionType nearbySearchFunctionType) {
            this.f3420b = nearbySearchFunctionType;
        }

        public int getType() {
            int i = C09751.f3418a[this.f3420b.ordinal()];
            return (i == 1 || i != 2) ? 0 : 1;
        }
    }

    public static synchronized void destroy() {
        NearbySearch nearbySearch = f3416a;
        if (nearbySearch != null) {
            try {
                nearbySearch.m4052a();
            } catch (Throwable th) {
                C0644fq.m1911a(th, "NearbySearch", "destryoy");
            }
            f3416a = null;
        } else {
            f3416a = null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m4052a() {
        INearbySearch iNearbySearch = this.f3417b;
        if (iNearbySearch != null) {
            iNearbySearch.destroy();
        }
        this.f3417b = null;
    }
}
