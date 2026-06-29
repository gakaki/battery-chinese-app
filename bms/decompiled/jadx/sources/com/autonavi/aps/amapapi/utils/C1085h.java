package com.autonavi.aps.amapapi.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.util.SparseArray;
import com.amap.api.col.p1093sl.C0715ig;
import com.amap.api.col.p1093sl.C0759jx;
import com.amap.api.col.p1093sl.C0799lj;
import com.amap.api.col.p1093sl.C0800lk;
import com.amap.api.col.p1093sl.C0801ll;
import com.amap.api.col.p1093sl.C0802lm;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.C1050a;
import com.taobao.weex.common.Constants;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.h */
/* JADX INFO: compiled from: ReportUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1085h {

    /* JADX INFO: renamed from: a */
    public SparseArray<Long> f4400a = new SparseArray<>();

    /* JADX INFO: renamed from: b */
    public int f4401b = -1;

    /* JADX INFO: renamed from: c */
    public long f4402c = 0;

    /* JADX INFO: renamed from: d */
    String[] f4403d = {"ol", "cl", "gl", "ha", "bs", "ds"};

    /* JADX INFO: renamed from: e */
    public int f4404e = -1;

    /* JADX INFO: renamed from: f */
    public long f4405f = -1;

    /* JADX INFO: renamed from: i */
    private static List<C0801ll> f4398i = new ArrayList();

    /* JADX INFO: renamed from: j */
    private static JSONArray f4399j = null;

    /* JADX INFO: renamed from: g */
    static AMapLocation f4396g = null;

    /* JADX INFO: renamed from: h */
    static boolean f4397h = false;

    /* JADX INFO: renamed from: a */
    private static String m4662a(int i) {
        if (i == 2011) {
            return "ContextIsNull";
        }
        if (i == 2031) {
            return "CreateApsReqException";
        }
        if (i == 2041) {
            return "ResponseResultIsNull";
        }
        if (i == 2081) {
            return "LocalLocException";
        }
        if (i == 2091) {
            return "InitException";
        }
        if (i == 2111) {
            return "ErrorCgiInfo";
        }
        if (i == 2121) {
            return "NotLocPermission";
        }
        if (i == 2141) {
            return "NoEnoughStatellites";
        }
        if (i == 2021) {
            return "OnlyMainWifi";
        }
        if (i == 2022) {
            return "OnlyOneWifiButNotMain";
        }
        if (i == 2061) {
            return "ServerRetypeError";
        }
        if (i == 2062) {
            return "ServerLocFail";
        }
        switch (i) {
            case 2051:
                return "NeedLoginNetWork\t";
            case 2052:
                return "MaybeIntercepted";
            case 2053:
                return "DecryptResponseException";
            case 2054:
                return "ParserDataException";
            default:
                switch (i) {
                    case AMapException.CODE_AMAP_NEARBY_KEY_NOT_BIND /* 2101 */:
                        return "BindAPSServiceException";
                    case 2102:
                        return "AuthClientScodeFail";
                    case 2103:
                        return "NotConfigAPSService";
                    default:
                        switch (i) {
                            case 2131:
                                return "NoCgiOAndWifiInfo";
                            case 2132:
                                return "AirPlaneModeAndWifiOff";
                            case 2133:
                                return "NoCgiAndWifiOff";
                            default:
                                switch (i) {
                                    case 2151:
                                        return "MaybeMockNetLoc";
                                    case 2152:
                                        return "MaybeMockGPSLoc";
                                    case 2153:
                                        return "UNSUPPORT_COARSE_LBSLOC";
                                    case 2154:
                                        return "UNSUPPORT_CONTINUE_LOC";
                                    default:
                                        return "";
                                }
                        }
                }
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m4679a(AMapLocation aMapLocation) {
        return C1087j.m4716a(aMapLocation) ? !C1079b.m4608a(aMapLocation.getLatitude(), aMapLocation.getLongitude()) : "http://abroad.apilocate.amap.com/mobile/binary".equals(C1079b.f4367c);
    }

    /* JADX INFO: renamed from: a */
    public static void m4669a(Context context, AMapLocation aMapLocation, C1050a c1050a) {
        int i;
        if (aMapLocation == null) {
            return;
        }
        try {
            if (!GeocodeSearch.GPS.equalsIgnoreCase(aMapLocation.getProvider()) && aMapLocation.getLocationType() != 1) {
                String str = m4679a(aMapLocation) ? "abroad" : "domestic";
                int errorCode = aMapLocation.getErrorCode();
                String str2 = IApp.ConfigProperty.CONFIG_CACHE;
                if (errorCode != 0) {
                    int errorCode2 = aMapLocation.getErrorCode();
                    if (errorCode2 == 4 || errorCode2 == 5 || errorCode2 == 6 || errorCode2 == 11) {
                        str2 = "net";
                    }
                    i = 0;
                } else {
                    int locationType = aMapLocation.getLocationType();
                    if (locationType == 5 || locationType == 6) {
                        str2 = "net";
                    }
                    i = 1;
                }
                m4672a(context, "O016", str2, str, i, aMapLocation.getErrorCode(), c1050a);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "reportBatting");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4666a(Context context, long j, boolean z) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    m4667a(context, j, z, "O015");
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", "reportGPSLocUseTime");
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m4680b(Context context, long j, boolean z) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    m4667a(context, j, z, "O024");
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", "reportCoarseLocUseTime");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m4667a(Context context, long j, boolean z, String str) {
        m4671a(context, str, !z ? "abroad" : "domestic", Long.valueOf(j).intValue());
    }

    /* JADX INFO: renamed from: a */
    private static void m4672a(Context context, String str, String str2, String str3, int i, int i2, C1050a c1050a) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    JSONObject jSONObject = new JSONObject();
                    if (!TextUtils.isEmpty(str2)) {
                        jSONObject.put("param_string_first", str2);
                    }
                    if (!TextUtils.isEmpty(str3)) {
                        jSONObject.put("param_string_second", str3);
                    }
                    if (i != Integer.MAX_VALUE) {
                        jSONObject.put("param_int_first", i);
                    }
                    if (i2 != Integer.MAX_VALUE) {
                        jSONObject.put("param_int_second", i2);
                    }
                    if (c1050a != null) {
                        if (!TextUtils.isEmpty(c1050a.m4195d())) {
                            jSONObject.put("dns", c1050a.m4195d());
                        }
                        if (!TextUtils.isEmpty(c1050a.m4198e())) {
                            jSONObject.put("domain", c1050a.m4198e());
                        }
                        if (!TextUtils.isEmpty(c1050a.m4200f())) {
                            jSONObject.put("type", c1050a.m4200f());
                        }
                        if (!TextUtils.isEmpty(c1050a.m4202g())) {
                            jSONObject.put("reason", c1050a.m4202g());
                        }
                        if (!TextUtils.isEmpty(c1050a.m4192c())) {
                            jSONObject.put("ip", c1050a.m4192c());
                        }
                        if (!TextUtils.isEmpty(c1050a.m4189b())) {
                            jSONObject.put("stack", c1050a.m4189b());
                        }
                        if (c1050a.m4203h() > 0) {
                            jSONObject.put("ctime", String.valueOf(c1050a.m4203h()));
                        }
                        if (c1050a.m4186a() > 0) {
                            jSONObject.put("ntime", String.valueOf(c1050a.m4186a()));
                        }
                    }
                    m4673a(context, str, jSONObject);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", "applyStatisticsEx");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m4671a(Context context, String str, String str2, int i) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    JSONObject jSONObject = new JSONObject();
                    if (!TextUtils.isEmpty(str2)) {
                        jSONObject.put("param_string_first", str2);
                    }
                    if (!TextUtils.isEmpty(null)) {
                        jSONObject.put("param_string_second", (Object) null);
                    }
                    if (i != Integer.MAX_VALUE) {
                        jSONObject.put("param_int_first", i);
                    }
                    m4673a(context, str, jSONObject);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", "applyStatisticsEx");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m4673a(Context context, String str, JSONObject jSONObject) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    C0801ll c0801ll = new C0801ll(context, "loc", "6.4.5", str);
                    if (jSONObject != null) {
                        c0801ll.m3200a(jSONObject.toString());
                    }
                    f4398i.add(c0801ll);
                    if (f4398i.size() >= 30) {
                        ArrayList arrayList = new ArrayList();
                        arrayList.addAll(f4398i);
                        C0802lm.m3209b(arrayList, context);
                        f4398i.clear();
                    }
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", "applyStatistics");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m4664a(Context context) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    List<C0801ll> list = f4398i;
                    if (list != null && list.size() > 0) {
                        ArrayList arrayList = new ArrayList();
                        arrayList.addAll(f4398i);
                        C0802lm.m3209b(arrayList, context);
                        f4398i.clear();
                    }
                    m4681f(context);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", Constants.Event.SLOT_LIFECYCLE.DESTORY);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4676a(String str, String str2) {
        try {
            C0759jx.m2893b(C1079b.m4616c(), str2, str);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "reportLog");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4682a(Context context, int i) {
        try {
            int i2 = this.f4401b;
            if (i2 == i) {
                return;
            }
            if (i2 != -1 && i2 != i) {
                this.f4400a.append(this.f4401b, Long.valueOf((C1087j.m4727b() - this.f4402c) + this.f4400a.get(this.f4401b, 0L).longValue()));
            }
            this.f4402c = C1087j.m4727b() - C1086i.m4689a(context, "pref1", this.f4403d[i], 0L);
            this.f4401b = i;
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "setLocationType");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4684b(Context context) {
        try {
            long jM4727b = C1087j.m4727b() - this.f4402c;
            int i = this.f4401b;
            if (i != -1) {
                this.f4400a.append(this.f4401b, Long.valueOf(jM4727b + this.f4400a.get(i, 0L).longValue()));
            }
            long jM4727b2 = C1087j.m4727b() - this.f4405f;
            int i2 = this.f4404e;
            if (i2 != -1) {
                this.f4400a.append(this.f4404e, Long.valueOf(jM4727b2 + this.f4400a.get(i2, 0L).longValue()));
            }
            SharedPreferences.Editor editorM4690a = C1086i.m4690a(context, "pref1");
            for (int i3 = 0; i3 < this.f4403d.length; i3++) {
                long jLongValue = this.f4400a.get(i3, 0L).longValue();
                if (jLongValue > 0 && jLongValue > C1086i.m4689a(context, "pref1", this.f4403d[i3], 0L)) {
                    C1086i.m4696a(editorM4690a, this.f4403d[i3], jLongValue);
                }
            }
            C1086i.m4693a(editorM4690a);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "saveLocationTypeAndMode");
        }
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.h$1, reason: invalid class name */
    /* JADX INFO: compiled from: ReportUtil.java */
    static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f4406a;

        static {
            int[] iArr = new int[AMapLocationClientOption.AMapLocationMode.values().length];
            f4406a = iArr;
            try {
                iArr[AMapLocationClientOption.AMapLocationMode.Battery_Saving.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f4406a[AMapLocationClientOption.AMapLocationMode.Device_Sensors.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f4406a[AMapLocationClientOption.AMapLocationMode.Hight_Accuracy.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4683a(Context context, AMapLocationClientOption aMapLocationClientOption) {
        int i;
        try {
            int i2 = AnonymousClass1.f4406a[aMapLocationClientOption.getLocationMode().ordinal()];
            if (i2 == 1) {
                i = 4;
            } else if (i2 != 2) {
                i = 3;
                if (i2 != 3) {
                    i = -1;
                }
            } else {
                i = 5;
            }
            int i3 = this.f4404e;
            if (i3 == i) {
                return;
            }
            if (i3 != -1 && i3 != i) {
                this.f4400a.append(this.f4404e, Long.valueOf((C1087j.m4727b() - this.f4405f) + this.f4400a.get(this.f4404e, 0L).longValue()));
            }
            this.f4405f = C1087j.m4727b() - C1086i.m4689a(context, "pref1", this.f4403d[i], 0L);
            this.f4404e = i;
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "setLocationMode");
        }
    }

    /* JADX INFO: renamed from: c */
    public final int m4685c(Context context) {
        try {
            long jM4689a = C1086i.m4689a(context, "pref1", this.f4403d[2], 0L);
            long jM4689a2 = C1086i.m4689a(context, "pref1", this.f4403d[0], 0L);
            long jM4689a3 = C1086i.m4689a(context, "pref1", this.f4403d[1], 0L);
            if (jM4689a == 0 && jM4689a2 == 0 && jM4689a3 == 0) {
                return -1;
            }
            long j = jM4689a2 - jM4689a;
            long j2 = jM4689a3 - jM4689a;
            return jM4689a > j ? jM4689a > j2 ? 2 : 1 : j > j2 ? 0 : 1;
        } catch (Throwable unused) {
            return -1;
        }
    }

    /* JADX INFO: renamed from: d */
    public final int m4686d(Context context) {
        try {
            long jM4689a = C1086i.m4689a(context, "pref1", this.f4403d[3], 0L);
            long jM4689a2 = C1086i.m4689a(context, "pref1", this.f4403d[4], 0L);
            long jM4689a3 = C1086i.m4689a(context, "pref1", this.f4403d[5], 0L);
            if (jM4689a == 0 && jM4689a2 == 0 && jM4689a3 == 0) {
                return -1;
            }
            return jM4689a > jM4689a2 ? jM4689a > jM4689a3 ? 3 : 5 : jM4689a2 > jM4689a3 ? 4 : 5;
        } catch (Throwable unused) {
            return -1;
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m4687e(Context context) {
        try {
            SharedPreferences.Editor editorM4690a = C1086i.m4690a(context, "pref1");
            int i = 0;
            while (true) {
                String[] strArr = this.f4403d;
                if (i < strArr.length) {
                    C1086i.m4696a(editorM4690a, strArr[i], 0L);
                    i++;
                } else {
                    C1086i.m4693a(editorM4690a);
                    return;
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4665a(Context context, int i, int i2, long j, long j2) {
        if (i == -1 || i2 == -1) {
            return;
        }
        try {
            m4670a(context, "O012", i, i2, j, j2);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "reportServiceAliveTime");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m4670a(Context context, String str, int i, int i2, long j, long j2) {
        if (context != null) {
            try {
                if (C1078a.m4566a()) {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("param_int_first", i);
                    jSONObject.put("param_int_second", i2);
                    jSONObject.put("param_long_first", j);
                    jSONObject.put("param_long_second", j2);
                    m4673a(context, str, jSONObject);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ReportUtil", "applyStatisticsEx");
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x0034 A[Catch: all -> 0x00f0, TRY_LEAVE, TryCatch #0 {all -> 0x00f0, blocks: (B:4:0x0003, B:8:0x000b, B:26:0x0034, B:37:0x0047, B:39:0x004b, B:40:0x0052, B:42:0x008b, B:45:0x0098, B:46:0x00d9, B:48:0x00eb, B:43:0x0091), top: B:58:0x0003 }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static synchronized void m4668a(Context context, AMapLocation aMapLocation) {
        int i;
        try {
            if (C1087j.m4716a(aMapLocation)) {
                int locationType = aMapLocation.getLocationType();
                boolean z = false;
                if (locationType == 1) {
                    i = 0;
                } else if (locationType == 2 || locationType == 4) {
                    i = 1;
                } else if (locationType == 11) {
                    i = 4;
                } else if (locationType == 8) {
                    i = 3;
                } else {
                    if (locationType != 9) {
                        i = 0;
                        if (z) {
                            int iM4573c = C1078a.m4573c();
                            if (iM4573c != 0) {
                                if (i == 0 || i == 4) {
                                    if (iM4573c == 2) {
                                        return;
                                    }
                                } else if (iM4573c == 1) {
                                    return;
                                }
                            }
                            if (f4399j == null) {
                                f4399j = new JSONArray();
                            }
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("lon", C1087j.m4725b(aMapLocation.getLongitude()));
                            jSONObject.put("lat", C1087j.m4725b(aMapLocation.getLatitude()));
                            jSONObject.put("type", i);
                            jSONObject.put("timestamp", C1087j.m4706a());
                            if (aMapLocation.getCoordType().equalsIgnoreCase(AMapLocation.COORD_TYPE_WGS84)) {
                                jSONObject.put(AbsoluteConst.JSONKEY_MAP_COORD_TYPE, 1);
                            } else {
                                jSONObject.put(AbsoluteConst.JSONKEY_MAP_COORD_TYPE, 2);
                            }
                            if (i == 0) {
                                JSONObject jSONObject2 = new JSONObject();
                                jSONObject2.put("accuracy", C1087j.m4734c(aMapLocation.getAccuracy()));
                                jSONObject2.put("altitude", C1087j.m4734c(aMapLocation.getAltitude()));
                                jSONObject2.put("bearing", C1087j.m4734c(aMapLocation.getBearing()));
                                jSONObject2.put("speed", C1087j.m4734c(aMapLocation.getSpeed()));
                                jSONObject.put("extension", jSONObject2);
                            }
                            JSONArray jSONArrayPut = f4399j.put(jSONObject);
                            f4399j = jSONArrayPut;
                            if (jSONArrayPut.length() >= C1078a.m4570b()) {
                                m4681f(context);
                            }
                        }
                    }
                    i = 2;
                }
                z = true;
                if (z) {
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "recordOfflineLocLog");
        }
    }

    /* JADX INFO: renamed from: f */
    private static void m4681f(Context context) {
        try {
            JSONArray jSONArray = f4399j;
            if (jSONArray == null || jSONArray.length() <= 0) {
                return;
            }
            C0800lk.m3196a(new C0799lj(context, C1079b.m4616c(), f4399j.toString()), context);
            f4399j = null;
        } catch (Throwable th) {
            C1079b.m4607a(th, "ReportUtil", "writeOfflineLocLog");
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4675a(String str, int i) {
        m4677a(str, String.valueOf(i), m4662a(i));
    }

    /* JADX INFO: renamed from: a */
    public static void m4677a(String str, String str2, String str3) {
        try {
            C0759jx.m2889a(C1079b.m4616c(), "/mobile/binary", str3, str, str2);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4678a(String str, Throwable th) {
        try {
            if (th instanceof C0715ig) {
                C0759jx.m2888a(C1079b.m4616c(), str, (C0715ig) th);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4674a(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        try {
            if (f4396g == null) {
                if (!C1087j.m4716a(aMapLocation)) {
                    f4396g = aMapLocation2;
                    return;
                }
                f4396g = aMapLocation.m7776clone();
            }
            if (C1087j.m4716a(f4396g) && C1087j.m4716a(aMapLocation2)) {
                AMapLocation aMapLocationM7776clone = aMapLocation2.m7776clone();
                if (f4396g.getLocationType() != 1 && f4396g.getLocationType() != 9 && !GeocodeSearch.GPS.equalsIgnoreCase(f4396g.getProvider()) && f4396g.getLocationType() != 7 && aMapLocationM7776clone.getLocationType() != 1 && aMapLocationM7776clone.getLocationType() != 9 && !GeocodeSearch.GPS.equalsIgnoreCase(aMapLocationM7776clone.getProvider()) && aMapLocationM7776clone.getLocationType() != 7) {
                    long jAbs = Math.abs(aMapLocationM7776clone.getTime() - f4396g.getTime()) / 1000;
                    if (jAbs <= 0) {
                        jAbs = 1;
                    }
                    if (jAbs <= 1800) {
                        float fM4702a = C1087j.m4702a(f4396g, aMapLocationM7776clone);
                        float f = fM4702a / jAbs;
                        if (fM4702a > 30000.0f && f > 1000.0f) {
                            StringBuilder sb = new StringBuilder();
                            sb.append(f4396g.getLatitude());
                            sb.append(",");
                            sb.append(f4396g.getLongitude());
                            sb.append(",");
                            sb.append(f4396g.getAccuracy());
                            sb.append(",");
                            sb.append(f4396g.getLocationType());
                            sb.append(",");
                            if (aMapLocation.getTime() != 0) {
                                sb.append(C1087j.m4709a(f4396g.getTime(), "yyyyMMdd_HH:mm:ss:SS"));
                            } else {
                                sb.append(f4396g.getTime());
                            }
                            sb.append("#");
                            sb.append(aMapLocationM7776clone.getLatitude());
                            sb.append(",");
                            sb.append(aMapLocationM7776clone.getLongitude());
                            sb.append(",");
                            sb.append(aMapLocationM7776clone.getAccuracy());
                            sb.append(",");
                            sb.append(aMapLocationM7776clone.getLocationType());
                            sb.append(",");
                            if (aMapLocationM7776clone.getTime() != 0) {
                                sb.append(C1087j.m4709a(aMapLocationM7776clone.getTime(), "yyyyMMdd_HH:mm:ss:SS"));
                            } else {
                                sb.append(aMapLocationM7776clone.getTime());
                            }
                            m4676a("bigshiftstatistics", sb.toString());
                            sb.delete(0, sb.length());
                        }
                    }
                }
                f4396g = aMapLocationM7776clone;
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m4663a(long j, long j2) {
        try {
            if (f4397h) {
                return;
            }
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("gpsTime:").append(C1087j.m4709a(j, "yyyy-MM-dd HH:mm:ss.SSS")).append(",sysTime:");
            stringBuffer.append(C1087j.m4709a(j2, "yyyy-MM-dd HH:mm:ss.SSS")).append(",serverTime:");
            long jM4599u = C1078a.m4599u();
            String strM4709a = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
            if (0 != jM4599u) {
                strM4709a = C1087j.m4709a(jM4599u, "yyyy-MM-dd HH:mm:ss.SSS");
            }
            stringBuffer.append(strM4709a);
            m4676a("checkgpstime", stringBuffer.toString());
            if (0 != jM4599u && Math.abs(j - jM4599u) < 31536000000L) {
                stringBuffer.append(", correctError");
                m4676a("checkgpstimeerror", stringBuffer.toString());
            }
            stringBuffer.delete(0, stringBuffer.length());
            f4397h = true;
        } catch (Throwable unused) {
        }
    }
}
