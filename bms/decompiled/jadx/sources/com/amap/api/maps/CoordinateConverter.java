package com.amap.api.maps;

import android.content.Context;
import com.amap.api.col.p1093sl.C0506an;
import com.amap.api.col.p1093sl.C0591dr;
import com.amap.api.col.p1093sl.C0595dv;
import com.amap.api.col.p1093sl.C0759jx;
import com.amap.api.maps.model.LatLng;
import com.amap.api.services.geocoder.GeocodeSearch;

/* JADX INFO: loaded from: classes.dex */
public class CoordinateConverter {
    private static final String TAG = "CoordinateConverter";
    private Context ctx;
    private CoordType coordType = null;
    private LatLng sourceLatLng = null;

    public enum CoordType {
        BAIDU,
        MAPBAR,
        GPS,
        MAPABC,
        SOSOMAP,
        ALIYUN,
        GOOGLE
    }

    public CoordinateConverter coord(LatLng latLng) {
        this.sourceLatLng = latLng;
        return this;
    }

    public CoordinateConverter from(CoordType coordType) {
        this.coordType = coordType;
        return this;
    }

    public CoordinateConverter(Context context) {
        this.ctx = context;
    }

    /* JADX INFO: renamed from: com.amap.api.maps.CoordinateConverter$1 */
    static /* synthetic */ class C09031 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f3006a;

        static {
            int[] iArr = new int[CoordType.values().length];
            f3006a = iArr;
            try {
                iArr[CoordType.BAIDU.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f3006a[CoordType.MAPBAR.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f3006a[CoordType.MAPABC.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f3006a[CoordType.SOSOMAP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f3006a[CoordType.ALIYUN.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f3006a[CoordType.GOOGLE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f3006a[CoordType.GPS.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    public LatLng convert() {
        LatLng latLngM860a = null;
        if (this.coordType == null || this.sourceLatLng == null) {
            return null;
        }
        try {
            String str = "";
            switch (C09031.f3006a[this.coordType.ordinal()]) {
                case 1:
                    latLngM860a = C0506an.m860a(this.sourceLatLng);
                    str = "baidu";
                    break;
                case 2:
                    latLngM860a = C0506an.m865b(this.ctx, this.sourceLatLng);
                    str = "mapbar";
                    break;
                case 3:
                    str = "mapabc";
                    latLngM860a = this.sourceLatLng;
                    break;
                case 4:
                    str = "sosomap";
                    latLngM860a = this.sourceLatLng;
                    break;
                case 5:
                    str = "aliyun";
                    latLngM860a = this.sourceLatLng;
                    break;
                case 6:
                    str = "google";
                    latLngM860a = this.sourceLatLng;
                    break;
                case 7:
                    str = GeocodeSearch.GPS;
                    latLngM860a = C0506an.m859a(this.ctx, this.sourceLatLng);
                    break;
            }
            C0595dv.m1491a(this.ctx, str);
            return latLngM860a;
        } catch (Throwable th) {
            th.printStackTrace();
            C0759jx.m2895c(th, TAG, "convert");
            return this.sourceLatLng;
        }
    }

    public static boolean isAMapDataAvailable(double d, double d2) {
        return C0591dr.m1473a(d, d2);
    }
}
