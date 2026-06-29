package com.amap.api.location;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1082e;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1087j;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class CoordinateConverter {

    /* JADX INFO: renamed from: b */
    private static int f2946b = 0;

    /* JADX INFO: renamed from: c */
    private static int f2947c = 1;

    /* JADX INFO: renamed from: d */
    private static int f2948d = 2;

    /* JADX INFO: renamed from: e */
    private static int f2949e = 4;

    /* JADX INFO: renamed from: f */
    private static int f2950f = 8;

    /* JADX INFO: renamed from: g */
    private static int f2951g = 16;

    /* JADX INFO: renamed from: h */
    private static int f2952h = 32;

    /* JADX INFO: renamed from: i */
    private static int f2953i = 64;

    /* JADX INFO: renamed from: j */
    private Context f2955j;

    /* JADX INFO: renamed from: k */
    private CoordType f2956k = null;

    /* JADX INFO: renamed from: l */
    private DPoint f2957l = null;

    /* JADX INFO: renamed from: a */
    DPoint f2954a = null;

    public enum CoordType {
        BAIDU,
        MAPBAR,
        MAPABC,
        SOSOMAP,
        ALIYUN,
        GOOGLE,
        GPS
    }

    public CoordinateConverter(Context context) {
        this.f2955j = context;
    }

    public synchronized CoordinateConverter from(CoordType coordType) {
        this.f2956k = coordType;
        return this;
    }

    public synchronized CoordinateConverter coord(DPoint dPoint) throws Exception {
        try {
            if (dPoint == null) {
                throw new IllegalArgumentException("传入经纬度对象为空");
            }
            if (dPoint.getLongitude() > 180.0d || dPoint.getLongitude() < -180.0d) {
                throw new IllegalArgumentException("请传入合理经度");
            }
            if (dPoint.getLatitude() > 90.0d || dPoint.getLatitude() < -90.0d) {
                throw new IllegalArgumentException("请传入合理纬度");
            }
            this.f2957l = dPoint;
        } catch (Throwable th) {
            throw th;
        }
        return this;
    }

    /* JADX WARN: Removed duplicated region for block: B:49:0x00ef  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized DPoint convert() throws Exception {
        if (this.f2956k == null) {
            throw new IllegalArgumentException("转换坐标类型不能为空");
        }
        DPoint dPoint = this.f2957l;
        if (dPoint == null) {
            throw new IllegalArgumentException("转换坐标源不能为空");
        }
        if (dPoint.getLongitude() > 180.0d || this.f2957l.getLongitude() < -180.0d) {
            throw new IllegalArgumentException("请传入合理经度");
        }
        if (this.f2957l.getLatitude() > 90.0d || this.f2957l.getLatitude() < -90.0d) {
            throw new IllegalArgumentException("请传入合理纬度");
        }
        boolean z = true;
        String str = null;
        switch (C08921.f2958a[this.f2956k.ordinal()]) {
            case 1:
                this.f2954a = C1082e.m4634a(this.f2957l);
                int i = f2946b;
                int i2 = f2947c;
                if ((i & i2) != 0) {
                    z = false;
                } else {
                    str = "baidu";
                    f2946b = i | i2;
                }
                break;
            case 2:
                this.f2954a = C1082e.m4637b(this.f2955j, this.f2957l);
                int i3 = f2946b;
                int i4 = f2948d;
                if ((i3 & i4) == 0) {
                    str = "mapbar";
                    f2946b = i3 | i4;
                    break;
                }
                break;
            case 3:
                int i5 = f2946b;
                int i6 = f2949e;
                if ((i5 & i6) == 0) {
                    str = "mapabc";
                    f2946b = i5 | i6;
                } else {
                    z = false;
                }
                this.f2954a = this.f2957l;
                break;
            case 4:
                int i7 = f2946b;
                int i8 = f2950f;
                if ((i7 & i8) == 0) {
                    str = "sosomap";
                    f2946b = i7 | i8;
                } else {
                    z = false;
                }
                this.f2954a = this.f2957l;
                break;
            case 5:
                int i9 = f2946b;
                int i10 = f2951g;
                if ((i9 & i10) == 0) {
                    str = "aliyun";
                    f2946b = i9 | i10;
                } else {
                    z = false;
                }
                this.f2954a = this.f2957l;
                break;
            case 6:
                int i11 = f2946b;
                int i12 = f2952h;
                if ((i11 & i12) == 0) {
                    str = "google";
                    f2946b = i11 | i12;
                } else {
                    z = false;
                }
                this.f2954a = this.f2957l;
                break;
            case 7:
                int i13 = f2946b;
                int i14 = f2953i;
                if ((i13 & i14) == 0) {
                    str = GeocodeSearch.GPS;
                    f2946b = i13 | i14;
                } else {
                    z = false;
                }
                this.f2954a = C1082e.m4633a(this.f2955j, this.f2957l);
                break;
            default:
                z = false;
                break;
        }
        if (z) {
            JSONObject jSONObject = new JSONObject();
            if (!TextUtils.isEmpty(str)) {
                jSONObject.put("amap_loc_coordinate", str);
            }
            C1085h.m4673a(this.f2955j, "O021", jSONObject);
        }
        return this.f2954a;
    }

    /* JADX INFO: renamed from: com.amap.api.location.CoordinateConverter$1 */
    static /* synthetic */ class C08921 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f2958a;

        static {
            int[] iArr = new int[CoordType.values().length];
            f2958a = iArr;
            try {
                iArr[CoordType.BAIDU.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2958a[CoordType.MAPBAR.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2958a[CoordType.MAPABC.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f2958a[CoordType.SOSOMAP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f2958a[CoordType.ALIYUN.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f2958a[CoordType.GOOGLE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f2958a[CoordType.GPS.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    public static boolean isAMapDataAvailable(double d, double d2) {
        return C1079b.m4608a(d, d2);
    }

    public static float calculateLineDistance(DPoint dPoint, DPoint dPoint2) {
        try {
            return C1087j.m4703a(dPoint, dPoint2);
        } catch (Throwable unused) {
            return 0.0f;
        }
    }
}
