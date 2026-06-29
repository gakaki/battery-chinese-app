package com.autonavi.aps.amapapi.utils;

import android.app.Application;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.ServiceInfo;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.location.Location;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0716ih;
import com.amap.api.col.p1093sl.C0720il;
import com.amap.api.col.p1093sl.C0721im;
import com.amap.api.col.p1093sl.C0729iu;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.DPoint;
import com.autonavi.aps.amapapi.C1051b;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.security.C1068a;
import com.hjq.permissions.Permission;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.Md5Utils;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Random;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.j */
/* JADX INFO: compiled from: Utils.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1087j {

    /* JADX INFO: renamed from: a */
    static WifiManager f4407a;

    /* JADX INFO: renamed from: b */
    private static int f4408b;

    /* JADX INFO: renamed from: c */
    private static String[] f4409c;

    /* JADX INFO: renamed from: d */
    private static String f4410d;

    /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
        java.lang.UnsupportedOperationException
        	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1095)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:390)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:70)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:23)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:370)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:85)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:33)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:70)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
        	at java.base/java.util.Collections$UnmodifiableCollection.forEach(Collections.java:1120)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:19)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:23)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
        */
    /* JADX INFO: renamed from: a */
    public static java.lang.String m4708a(int r1) {
        /*
            r0 = 33
            if (r1 == r0) goto L43
            java.lang.String r0 = "其他错误"
            switch(r1) {
                case 0: goto L40;
                case 1: goto L3d;
                case 2: goto L3a;
                case 3: goto L37;
                case 4: goto L34;
                case 5: goto L31;
                case 6: goto L2e;
                case 7: goto L2b;
                case 8: goto L45;
                case 9: goto L28;
                case 10: goto L25;
                case 11: goto L22;
                case 12: goto L1f;
                case 13: goto L1c;
                case 14: goto L19;
                case 15: goto L16;
                default: goto L9;
            }
        L9:
            switch(r1) {
                case 18: goto L13;
                case 19: goto L10;
                case 20: goto Ld;
                default: goto Lc;
            }
        Lc:
            goto L45
        Ld:
            java.lang.String r0 = "模糊定位失败，具体可查看错误信息/详细信息描述"
            goto L45
        L10:
            java.lang.String r0 = "定位失败，没有检查到SIM卡，并且关闭了WIFI开关，请打开WIFI开关或者插入SIM卡"
            goto L45
        L13:
            java.lang.String r0 = "定位失败，飞行模式下关闭了WIFI开关，请关闭飞行模式或者打开WIFI开关"
            goto L45
        L16:
            java.lang.String r0 = "当前返回位置为模拟软件返回，请关闭模拟软件，或者在option中设置允许模拟"
            goto L45
        L19:
            java.lang.String r0 = "GPS 定位失败，由于设备当前 GPS 状态差,建议持设备到相对开阔的露天场所再次尝试"
            goto L45
        L1c:
            java.lang.String r0 = "网络定位失败，请检查设备是否插入sim卡，是否开启移动网络或开启了wifi模块"
            goto L45
        L1f:
            java.lang.String r0 = "缺少定位权限"
            goto L45
        L22:
            java.lang.String r0 = "错误的基站信息，请检查是否插入SIM卡"
            goto L45
        L25:
            java.lang.String r0 = "定位服务启动失败"
            goto L45
        L28:
            java.lang.String r0 = "初始化异常"
            goto L45
        L2b:
            java.lang.String r0 = "KEY错误"
            goto L45
        L2e:
            java.lang.String r0 = "定位结果错误"
            goto L45
        L31:
            java.lang.String r0 = "解析数据异常"
            goto L45
        L34:
            java.lang.String r0 = "网络连接异常"
            goto L45
        L37:
            java.lang.String r0 = "请求参数获取出现异常"
            goto L45
        L3a:
            java.lang.String r0 = "WIFI信息不足"
            goto L45
        L3d:
            java.lang.String r0 = "重要参数为空"
            goto L45
        L40:
            java.lang.String r0 = "success"
            goto L45
        L43:
            java.lang.String r0 = "补偿定位失败，未命中缓存"
        L45:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.autonavi.aps.amapapi.utils.C1087j.m4708a(int):java.lang.String");
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4717a(C1056a c1056a) {
        if (c1056a == null || "8".equals(c1056a.m4299d()) || "5".equals(c1056a.m4299d()) || "6".equals(c1056a.m4299d())) {
            return false;
        }
        return m4732b(c1056a);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4716a(AMapLocation aMapLocation) {
        if (aMapLocation != null && aMapLocation.getErrorCode() == 0) {
            return m4732b(aMapLocation);
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    public static boolean m4732b(AMapLocation aMapLocation) {
        double longitude = aMapLocation.getLongitude();
        double latitude = aMapLocation.getLatitude();
        return !(longitude == 0.0d && latitude == 0.0d) && longitude <= 180.0d && latitude <= 90.0d && longitude >= -180.0d && latitude >= -90.0d;
    }

    /* JADX INFO: renamed from: a */
    public static String[] m4724a(TelephonyManager telephonyManager) {
        String[] strArr;
        String networkOperator = telephonyManager != null ? telephonyManager.getNetworkOperator() : null;
        String[] strArr2 = {WXInstanceApm.VALUE_ERROR_CODE_DEFAULT, WXInstanceApm.VALUE_ERROR_CODE_DEFAULT};
        if (!TextUtils.isEmpty(networkOperator) && TextUtils.isDigitsOnly(networkOperator) && networkOperator.length() > 4) {
            strArr2[0] = networkOperator.substring(0, 3);
            char[] charArray = networkOperator.substring(3).toCharArray();
            int i = 0;
            while (i < charArray.length && Character.isDigit(charArray[i])) {
                i++;
            }
            strArr2[1] = networkOperator.substring(3, i + 3);
        }
        try {
        } catch (Throwable th) {
            C1079b.m4607a(th, "Utils", "getMccMnc");
        }
        if (Integer.parseInt(strArr2[0]) == 0) {
            strArr2[0] = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        }
        if (WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(strArr2[0]) || WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(strArr2[1])) {
            return (WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(strArr2[0]) && WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(strArr2[1]) && (strArr = f4409c) != null) ? strArr : strArr2;
        }
        f4409c = strArr2;
        return strArr2;
    }

    /* JADX INFO: renamed from: a */
    public static long m4706a() {
        return System.currentTimeMillis();
    }

    /* JADX INFO: renamed from: b */
    public static long m4727b() {
        return SystemClock.elapsedRealtime();
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4713a(Context context) {
        if (context == null) {
            return false;
        }
        try {
            if (m4736c() < 17) {
                return m4743d(context, "android.provider.Settings$System");
            }
            return m4743d(context, "android.provider.Settings$Global");
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: d */
    private static boolean m4743d(Context context, String str) throws Throwable {
        return ((Integer) C1083f.m4652a(str, "getInt", new Object[]{context.getContentResolver(), ((String) C1083f.m4651a(str, "AIRPLANE_MODE_ON")).toString()}, (Class<?>[]) new Class[]{ContentResolver.class, String.class})).intValue() == 1;
    }

    /* JADX INFO: renamed from: a */
    public static float m4704a(double[] dArr) {
        float[] fArr = new float[1];
        Location.distanceBetween(dArr[0], dArr[1], dArr[2], dArr[3], fArr);
        return fArr[0];
    }

    /* JADX INFO: renamed from: a */
    public static float m4702a(AMapLocation aMapLocation, AMapLocation aMapLocation2) {
        return m4704a(new double[]{aMapLocation.getLatitude(), aMapLocation.getLongitude(), aMapLocation2.getLatitude(), aMapLocation2.getLongitude()});
    }

    /* JADX INFO: renamed from: a */
    public static float m4703a(DPoint dPoint, DPoint dPoint2) {
        return m4704a(new double[]{dPoint.getLatitude(), dPoint.getLongitude(), dPoint2.getLatitude(), dPoint2.getLongitude()});
    }

    /* JADX INFO: renamed from: a */
    public static Object m4707a(Context context, String str) {
        if (context == null) {
            return null;
        }
        try {
            return context.getApplicationContext().getSystemService(str);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Utils", "getServ");
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    public static int m4736c() {
        int i = f4408b;
        if (i > 0) {
            return i;
        }
        try {
            try {
                return C1083f.m4654b("android.os.Build$VERSION", "SDK_INT");
            } catch (Throwable unused) {
                return 0;
            }
        } catch (Throwable unused2) {
            return Integer.parseInt(C1083f.m4651a("android.os.Build$VERSION", "SDK").toString());
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m4723a(byte[] bArr) {
        return C0729iu.m2669b(bArr);
    }

    /* JADX INFO: renamed from: b */
    public static String m4729b(Context context) {
        PackageInfo packageInfo;
        if (!TextUtils.isEmpty(C1079b.f4374j)) {
            return C1079b.f4374j;
        }
        if (context == null) {
            return null;
        }
        try {
            packageInfo = context.getPackageManager().getPackageInfo(C0716ih.m2411c(context), 64);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Utils", "getAppName part");
            packageInfo = null;
        }
        try {
            if (TextUtils.isEmpty(C1079b.f4375k)) {
                C1079b.f4375k = null;
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "Utils", "getAppName");
        }
        StringBuilder sb = new StringBuilder();
        if (packageInfo != null) {
            CharSequence charSequenceLoadLabel = packageInfo.applicationInfo != null ? packageInfo.applicationInfo.loadLabel(context.getPackageManager()) : null;
            if (charSequenceLoadLabel != null) {
                sb.append(charSequenceLoadLabel.toString());
            }
            if (!TextUtils.isEmpty(packageInfo.versionName)) {
                sb.append(packageInfo.versionName);
            }
        }
        String strM2411c = C0716ih.m2411c(context);
        if (!TextUtils.isEmpty(strM2411c)) {
            sb.append(",");
            sb.append(strM2411c);
        }
        if (!TextUtils.isEmpty(C1079b.f4375k)) {
            sb.append(",");
            sb.append(C1079b.f4375k);
        }
        String string = sb.toString();
        C1079b.f4374j = string;
        return string;
    }

    /* JADX INFO: renamed from: c */
    public static NetworkInfo m4737c(Context context) {
        try {
            return C0720il.m2533k(context);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Utils", "getNetWorkInfo");
            return null;
        }
    }

    /* JADX INFO: renamed from: d */
    public static int m4741d() {
        return new Random().nextInt(65536) - 32768;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4720a(JSONObject jSONObject, String str) {
        return C0729iu.m2662a(jSONObject, str);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4718a(String str) {
        return (TextUtils.isEmpty(str) || "00:00:00:00:00:00".equals(str) || "02:00:00:00:00:00".equals(str) || str.contains(" :")) ? false : true;
    }

    /* JADX INFO: renamed from: e */
    public static String m4745e() {
        try {
            return C0721im.m2568b("S128DF1572465B890OE3F7A13167KLEI".getBytes("UTF-8")).substring(20);
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static int m4705a(NetworkInfo networkInfo) {
        if (networkInfo != null && networkInfo.isAvailable() && networkInfo.isConnected()) {
            return networkInfo.getType();
        }
        return -1;
    }

    /* JADX INFO: renamed from: d */
    public static boolean m4742d(Context context) {
        try {
            NetworkInfo networkInfoM4737c = m4737c(context);
            if (networkInfoM4737c != null) {
                if (networkInfoM4737c.isConnectedOrConnecting()) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static String m4710a(ConnectivityManager connectivityManager) {
        int subtype = 0;
        if (connectivityManager != null) {
            try {
                NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                if (activeNetworkInfo != null) {
                    subtype = activeNetworkInfo.getSubtype();
                }
            } catch (Throwable unused) {
            }
        }
        switch (subtype) {
            case 1:
                return "GPRS";
            case 2:
                return "EDGE";
            case 3:
                return "UMTS";
            case 4:
                return "CDMA";
            case 5:
                return "EVDO_0";
            case 6:
                return "EVDO_A";
            case 7:
                return "1xRTT";
            case 8:
                return "HSDPA";
            case 9:
                return "HSUPA";
            case 10:
                return "HSPA";
            case 11:
                return "IDEN";
            case 12:
                return "EVDO_B";
            case 13:
                return "LTE";
            case 14:
                return "EHRPD";
            case 15:
                return "HSPAP";
            default:
                return "UNKWN";
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m4722a(long j) {
        byte[] bArr = new byte[8];
        for (int i = 0; i < 8; i++) {
            bArr[i] = (byte) ((j >> (i * 8)) & 255);
        }
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m4721a(int i, byte[] bArr) {
        if (bArr == null || bArr.length < 2) {
            bArr = new byte[2];
        }
        bArr[0] = (byte) (i & 255);
        bArr[1] = (byte) ((i & 65280) >> 8);
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static String m4709a(long j, String str) {
        SimpleDateFormat simpleDateFormat;
        if (TextUtils.isEmpty(str)) {
            str = "yyyy-MM-dd HH:mm:ss";
        }
        SimpleDateFormat simpleDateFormat2 = null;
        try {
            simpleDateFormat = new SimpleDateFormat(str, Locale.CHINA);
            try {
                simpleDateFormat.applyPattern(str);
            } catch (Throwable th) {
                th = th;
                simpleDateFormat2 = simpleDateFormat;
                C1079b.m4607a(th, "Utils", "formatUTC");
                simpleDateFormat = simpleDateFormat2;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        if (j <= 0) {
            j = m4706a();
        }
        return simpleDateFormat == null ? "NULL" : simpleDateFormat.format(Long.valueOf(j));
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m4733b(int i, byte[] bArr) {
        if (bArr == null || bArr.length < 4) {
            bArr = new byte[4];
        }
        for (int i2 = 0; i2 < bArr.length; i2++) {
            bArr[i2] = (byte) ((i >> (i2 * 8)) & 255);
        }
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static double m4700a(double d) {
        return m4725b(d);
    }

    /* JADX INFO: renamed from: b */
    public static double m4725b(double d) {
        double d2 = (long) (d * 1000000.0d);
        Double.isNaN(d2);
        return d2 / 1000000.0d;
    }

    /* JADX INFO: renamed from: c */
    public static double m4734c(double d) {
        double d2 = (long) (d * 100.0d);
        Double.isNaN(d2);
        return d2 / 100.0d;
    }

    /* JADX INFO: renamed from: a */
    public static float m4701a(float f) {
        double d = f;
        Double.isNaN(d);
        double d2 = (long) (d * 100.0d);
        Double.isNaN(d2);
        return (float) (d2 / 100.0d);
    }

    /* JADX INFO: renamed from: b */
    public static int m4726b(byte[] bArr) {
        int i = 0;
        for (int i2 = 0; i2 < 2; i2++) {
            i |= (bArr[i2] & 255) << ((1 - i2) * 8);
        }
        return i;
    }

    /* JADX INFO: renamed from: e */
    public static boolean m4746e(Context context) {
        if (Build.VERSION.SDK_INT >= 23 && context.getApplicationInfo().targetSdkVersion >= 23) {
            Application application = (Application) context;
            for (String str : C1051b.f3989D) {
                if (C1083f.m4653b(application.getBaseContext(), "checkSelfPermission", str) != 0) {
                    return false;
                }
            }
        } else {
            for (String str2 : C1051b.f3989D) {
                if (context.checkCallingOrSelfPermission(str2) != 0) {
                    return false;
                }
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: f */
    public static boolean m4748f(Context context) {
        if (context.getApplicationInfo().targetSdkVersion < 29 || Build.VERSION.SDK_INT < 29) {
            return true;
        }
        try {
            return C1083f.m4653b(((Application) context).getBaseContext(), "checkSelfPermission", C1051b.f3990E) == 0;
        } catch (Throwable unused) {
            return true;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4715a(Location location, int i) {
        try {
            if (location.isFromMockProvider()) {
                return true;
            }
        } catch (Throwable unused) {
        }
        try {
            Bundle extras = location.getExtras();
            if (extras != null && extras.getInt("satellites") > 0) {
                if (i == 0 && location.getAltitude() == 0.0d && location.getBearing() == 0.0f) {
                    if (location.getSpeed() == 0.0f) {
                        return true;
                    }
                }
                return false;
            }
            return true;
        } catch (Throwable unused2) {
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4714a(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor cursorQuery;
        boolean z = false;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        String strReplace = "2.0.201501131131".replace(Operators.DOT_STR, "");
        if (sQLiteDatabase != null) {
            try {
                if (sQLiteDatabase.isOpen()) {
                    cursorQuery = sQLiteDatabase.query("sqlite_master", new String[]{"count(*) as c"}, "type = 'table' AND name = '" + str.trim() + strReplace + "'", null, null, null, null);
                    if (cursorQuery != null) {
                        try {
                            if (cursorQuery.moveToFirst()) {
                                if (cursorQuery.getInt(0) > 0) {
                                    z = true;
                                }
                            }
                        } catch (Throwable unused) {
                        }
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    return z;
                }
            } catch (Throwable unused2) {
                cursorQuery = null;
            }
            if (cursorQuery == null) {
                return true;
            }
            cursorQuery.close();
            return true;
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4719a(String str, String str2) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            ArrayList<String> arrayListM4730b = m4730b(str);
            String[] strArrSplit = str2.toString().split("#");
            int i = 0;
            int i2 = 0;
            for (int i3 = 0; i3 < strArrSplit.length; i3++) {
                if (strArrSplit[i3].contains(",nb") || strArrSplit[i3].contains(",access")) {
                    i++;
                    if (arrayListM4730b.contains(strArrSplit[i3])) {
                        i2++;
                    }
                }
            }
            int size = arrayListM4730b.size() + i;
            double d = i2 * 2;
            double d2 = size;
            Double.isNaN(d2);
            if (d >= d2 * 0.618d) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    public static ArrayList<String> m4730b(String str) {
        ArrayList<String> arrayList = new ArrayList<>();
        if (!TextUtils.isEmpty(str)) {
            String[] strArrSplit = str.split("#");
            for (int i = 0; i < strArrSplit.length; i++) {
                if (strArrSplit[i].contains(",nb") || strArrSplit[i].contains(",access")) {
                    arrayList.add(strArrSplit[i]);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: g */
    public static boolean m4750g(Context context) {
        boolean zIsWifiEnabled;
        if (context == null) {
            return true;
        }
        if (f4407a == null) {
            f4407a = (WifiManager) m4707a(context, "wifi");
        }
        try {
            if (m4739c(context, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                zIsWifiEnabled = f4407a.isWifiEnabled();
            } else {
                C1079b.m4607a(new Exception("n_aws"), "OPENSDK_UTS", "iwfal_n_aws");
                zIsWifiEnabled = false;
            }
        } catch (Throwable unused) {
            zIsWifiEnabled = false;
        }
        try {
            C1081d.m4627b();
        } catch (Throwable unused2) {
            C1081d.m4629d();
        }
        if (zIsWifiEnabled || m4736c() <= 17) {
            return zIsWifiEnabled;
        }
        try {
            return AbsoluteConst.TRUE.equals(String.valueOf(C1083f.m4650a(f4407a, "isScanAlwaysAvailable", new Object[0])));
        } catch (Throwable unused3) {
            return zIsWifiEnabled;
        }
    }

    /* JADX INFO: renamed from: h */
    public static String m4751h(Context context) {
        NetworkInfo networkInfoM4737c = m4737c(context);
        if (networkInfoM4737c == null || !networkInfoM4737c.isConnectedOrConnecting()) {
            return "DISCONNECTED";
        }
        int type = networkInfoM4737c.getType();
        if (type == 1) {
            return "WIFI";
        }
        if (type != 0) {
            return "UNKNOWN";
        }
        String subtypeName = networkInfoM4737c.getSubtypeName();
        switch (networkInfoM4737c.getSubtype()) {
            case 1:
            case 2:
            case 4:
            case 7:
            case 11:
            case 16:
                break;
            case 3:
            case 5:
            case 6:
            case 8:
            case 9:
            case 10:
            case 12:
            case 14:
            case 15:
            case 17:
                return "3G";
            case 13:
                return "4G";
            default:
                if (!"GSM".equalsIgnoreCase(subtypeName)) {
                    return ("TD-SCDMA".equalsIgnoreCase(subtypeName) || "WCDMA".equalsIgnoreCase(subtypeName) || "CDMA2000".equalsIgnoreCase(subtypeName)) ? "3G" : subtypeName;
                }
                break;
        }
        return "2G";
    }

    /* JADX INFO: renamed from: i */
    public static String m4753i(Context context) {
        String strM2527h = C0720il.m2527h();
        if (TextUtils.isEmpty(strM2527h) || strM2527h.equals("00:00:00:00:00:00")) {
            strM2527h = C1086i.m4691a(context);
        }
        return TextUtils.isEmpty(strM2527h) ? "00:00:00:00:00:00" : strM2527h;
    }

    /* JADX INFO: renamed from: c */
    public static double m4735c(String str) throws NumberFormatException {
        return Double.parseDouble(str);
    }

    /* JADX INFO: renamed from: d */
    public static float m4740d(String str) throws NumberFormatException {
        return Float.parseFloat(str);
    }

    /* JADX INFO: renamed from: e */
    public static int m4744e(String str) throws NumberFormatException {
        return Integer.parseInt(str);
    }

    /* JADX INFO: renamed from: f */
    public static int m4747f(String str) throws NumberFormatException {
        return Integer.parseInt(str, 16);
    }

    /* JADX INFO: renamed from: g */
    public static byte m4749g(String str) throws NumberFormatException {
        return Byte.parseByte(str);
    }

    /* JADX INFO: renamed from: j */
    public static boolean m4754j(Context context) {
        return Build.VERSION.SDK_INT >= 28 && context.getApplicationInfo().targetSdkVersion >= 28;
    }

    /* JADX INFO: renamed from: k */
    public static boolean m4755k(Context context) {
        ServiceInfo serviceInfo;
        try {
            serviceInfo = context.getPackageManager().getServiceInfo(new ComponentName(context, "com.amap.api.location.APSService"), 128);
        } catch (Throwable unused) {
            serviceInfo = null;
        }
        return serviceInfo != null;
    }

    /* JADX INFO: renamed from: b */
    public static boolean m4731b(Context context, String str) {
        PackageInfo packageInfo;
        try {
            packageInfo = context.getApplicationContext().getPackageManager().getPackageInfo(str, 256);
        } catch (Throwable unused) {
            packageInfo = null;
        }
        return packageInfo != null;
    }

    /* JADX INFO: renamed from: a */
    public static List<String> m4711a(File file) {
        FileInputStream fileInputStreamM4728b;
        InputStreamReader inputStreamReader;
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = null;
        try {
            try {
                fileInputStreamM4728b = m4728b(file);
                try {
                    inputStreamReader = new InputStreamReader(fileInputStreamM4728b, Charset.defaultCharset());
                    try {
                        BufferedReader bufferedReader2 = new BufferedReader(inputStreamReader);
                        while (true) {
                            try {
                                String line = bufferedReader2.readLine();
                                if (line == null) {
                                    break;
                                }
                                arrayList.add(line);
                            } catch (Throwable unused) {
                                bufferedReader = bufferedReader2;
                                if (bufferedReader != null) {
                                    bufferedReader.close();
                                }
                                if (inputStreamReader != null) {
                                    inputStreamReader.close();
                                }
                                if (fileInputStreamM4728b != null) {
                                    fileInputStreamM4728b.close();
                                }
                            }
                        }
                        bufferedReader2.close();
                        inputStreamReader.close();
                        fileInputStreamM4728b.close();
                    } catch (Throwable unused2) {
                    }
                } catch (Throwable unused3) {
                    inputStreamReader = null;
                }
            } catch (Throwable unused4) {
                fileInputStreamM4728b = null;
                inputStreamReader = null;
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: b */
    private static FileInputStream m4728b(File file) throws IOException {
        if (file.exists()) {
            if (file.isDirectory()) {
                throw new IOException("File '" + file + "' exists but is a directory");
            }
            if (!file.canRead()) {
                throw new IOException("File '" + file + "' cannot be read");
            }
            return new FileInputStream(file);
        }
        throw new FileNotFoundException("File '" + file + "' does not exist");
    }

    /* JADX INFO: renamed from: a */
    public static void m4712a(File file, String str) {
        FileOutputStream fileOutputStreamM4738c = null;
        try {
            try {
                fileOutputStreamM4738c = m4738c(file);
                if (str != null) {
                    fileOutputStreamM4738c.write(str.getBytes());
                }
                try {
                    fileOutputStreamM4738c.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            } catch (IOException e2) {
                e2.printStackTrace();
                if (fileOutputStreamM4738c != null) {
                    try {
                        fileOutputStreamM4738c.close();
                    } catch (IOException e3) {
                        e3.printStackTrace();
                    }
                }
            }
        } catch (Throwable th) {
            if (fileOutputStreamM4738c != null) {
                try {
                    fileOutputStreamM4738c.close();
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: c */
    private static FileOutputStream m4738c(File file) throws IOException {
        if (file.exists()) {
            if (file.isDirectory()) {
                throw new IOException("File '" + file + "' exists but is a directory");
            }
            if (!file.canWrite()) {
                throw new IOException("File '" + file + "' cannot be written to");
            }
        } else {
            File parentFile = file.getParentFile();
            if (parentFile != null) {
                if (!parentFile.mkdirs() && !parentFile.isDirectory()) {
                    throw new IOException("Directory '" + parentFile + "' could not be created");
                }
                file.createNewFile();
            }
        }
        return new FileOutputStream(file, false);
    }

    /* JADX INFO: renamed from: l */
    public static String m4756l(Context context) {
        if (f4410d == null) {
            f4410d = C1068a.m4464a(Md5Utils.ALGORITHM, C0716ih.m2411c(context));
        }
        return f4410d;
    }

    /* JADX INFO: renamed from: m */
    public static boolean m4757m(Context context) {
        try {
            if (!m4760p(context) && !m4759o(context)) {
                if (!m4758n(context)) {
                    return false;
                }
            }
            return true;
        } catch (Throwable unused) {
            C1081d.m4627b();
            return false;
        }
    }

    /* JADX INFO: renamed from: n */
    private static boolean m4758n(Context context) {
        return m4752h("huawei") && m4761q(context) && m4763s(context);
    }

    /* JADX INFO: renamed from: o */
    private static boolean m4759o(Context context) {
        return m4752h("vivo") && m4761q(context) && m4762r(context);
    }

    /* JADX INFO: renamed from: p */
    private static boolean m4760p(Context context) {
        try {
            if (Build.VERSION.SDK_INT < 31 || context == null || context.checkSelfPermission(Permission.ACCESS_FINE_LOCATION) == 0) {
                return false;
            }
            return context.checkSelfPermission(Permission.ACCESS_COARSE_LOCATION) == 0;
        } catch (Throwable unused) {
            C1081d.m4627b();
            return false;
        }
    }

    /* JADX INFO: renamed from: c */
    public static boolean m4739c(Context context, String str) {
        boolean z = false;
        try {
            if (Build.VERSION.SDK_INT < 23 ? !(context == null || context.checkCallingOrSelfPermission(C0729iu.m2670c(str)) != 0) : !(context == null || context.checkSelfPermission(C0729iu.m2670c(str)) != 0)) {
                z = true;
            }
        } catch (Throwable unused) {
            C1081d.m4627b();
        }
        return z;
    }

    /* JADX INFO: renamed from: q */
    private static boolean m4761q(Context context) {
        try {
            int i = Build.VERSION.SDK_INT;
            int i2 = context.getApplicationInfo().targetSdkVersion;
            return ((i == 30) && (i2 >= 23)) || ((i == 31) && (i2 <= 30 && i2 >= 23));
        } catch (Throwable unused) {
            C1081d.m4627b();
            return false;
        }
    }

    /* JADX INFO: renamed from: h */
    private static boolean m4752h(String str) {
        try {
            String str2 = Build.MANUFACTURER;
            String str3 = Build.BRAND;
            if (!str2.equalsIgnoreCase(str)) {
                if (!str3.toLowerCase().contains(str)) {
                    return false;
                }
            }
            return true;
        } catch (Throwable unused) {
            C1081d.m4627b();
            return false;
        }
    }

    /* JADX INFO: renamed from: r */
    private static boolean m4762r(Context context) {
        Cursor cursorQuery;
        boolean z = false;
        try {
            cursorQuery = context.getContentResolver().query(Uri.parse("content://com.vivo.permissionmanager.provider.permission/fuzzy_location_apps"), new String[]{"package_name", "selected_fuzzy"}, "package_name=?", new String[]{context.getPackageName()}, null);
            boolean z2 = false;
            while (cursorQuery != null) {
                try {
                    if (!cursorQuery.moveToNext()) {
                        break;
                    }
                    if (cursorQuery.getString(0) != null && cursorQuery.getInt(1) == 1) {
                        z2 = true;
                    }
                } catch (Throwable unused) {
                    z = z2;
                    try {
                        C1081d.m4627b();
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        return z;
                    } catch (Throwable unused2) {
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        return z;
                    }
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            return z2;
        } catch (Throwable unused3) {
            cursorQuery = null;
        }
    }

    /* JADX INFO: renamed from: s */
    private static boolean m4763s(Context context) {
        try {
            try {
                if (Build.VERSION.SDK_INT >= 23) {
                    if (context == null || context.checkSelfPermission("com.huawei.permission.ACCESS_APPROXIMATELY_LOCATION") != 0) {
                        return false;
                    }
                } else if (context == null || context.checkCallingOrSelfPermission("com.huawei.permission.ACCESS_APPROXIMATELY_LOCATION") != 0) {
                    return false;
                }
                return true;
            } catch (Throwable unused) {
                return false;
            }
        } catch (Throwable unused2) {
            C1081d.m4627b();
            return false;
        }
    }
}
