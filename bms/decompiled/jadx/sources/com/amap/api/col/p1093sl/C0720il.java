package com.amap.api.col.p1093sl;

import android.app.ActivityManager;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkInfo;
import android.net.NetworkRequest;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.StatFs;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Xml;
import android.view.WindowManager;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.RandomAccessFile;
import java.security.MessageDigest;
import java.util.Map;
import java.util.UUID;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: renamed from: com.amap.api.col.3sl.il */
/* JADX INFO: compiled from: DeviceInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0720il {

    /* JADX INFO: renamed from: A */
    private static boolean f1569A = false;

    /* JADX INFO: renamed from: B */
    private static String f1570B = "";

    /* JADX INFO: renamed from: C */
    private static boolean f1571C = false;

    /* JADX INFO: renamed from: D */
    private static String f1572D = "";

    /* JADX INFO: renamed from: E */
    private static String f1573E = "";

    /* JADX INFO: renamed from: F */
    private static String f1574F = "";

    /* JADX INFO: renamed from: G */
    private static boolean f1575G = false;

    /* JADX INFO: renamed from: H */
    private static boolean f1576H = false;

    /* JADX INFO: renamed from: I */
    private static String f1577I = "";

    /* JADX INFO: renamed from: J */
    private static boolean f1578J = false;

    /* JADX INFO: renamed from: K */
    private static boolean f1579K = false;

    /* JADX INFO: renamed from: L */
    private static long f1580L = 0;

    /* JADX INFO: renamed from: M */
    private static int f1581M = 0;

    /* JADX INFO: renamed from: N */
    private static String f1582N = null;

    /* JADX INFO: renamed from: O */
    private static String f1583O = "";

    /* JADX INFO: renamed from: P */
    private static boolean f1584P = true;

    /* JADX INFO: renamed from: Q */
    private static boolean f1585Q = false;

    /* JADX INFO: renamed from: R */
    private static String f1586R = "";

    /* JADX INFO: renamed from: S */
    private static boolean f1587S = false;

    /* JADX INFO: renamed from: T */
    private static int f1588T = -1;

    /* JADX INFO: renamed from: U */
    private static boolean f1589U = false;

    /* JADX INFO: renamed from: V */
    private static int f1590V = -1;

    /* JADX INFO: renamed from: W */
    private static boolean f1591W = false;

    /* JADX INFO: renamed from: X */
    private static volatile b f1592X = null;

    /* JADX INFO: renamed from: a */
    static String f1593a = "";

    /* JADX INFO: renamed from: b */
    static String f1594b = "";

    /* JADX INFO: renamed from: c */
    static volatile boolean f1595c = true;

    /* JADX INFO: renamed from: d */
    public static boolean f1596d = false;

    /* JADX INFO: renamed from: e */
    static String f1597e = "";

    /* JADX INFO: renamed from: f */
    static boolean f1598f = false;

    /* JADX INFO: renamed from: g */
    public static a f1599g = null;

    /* JADX INFO: renamed from: h */
    static int f1600h = -1;

    /* JADX INFO: renamed from: i */
    static String f1601i = "";

    /* JADX INFO: renamed from: j */
    static String f1602j = "";

    /* JADX INFO: renamed from: k */
    private static String f1603k = null;

    /* JADX INFO: renamed from: l */
    private static boolean f1604l = false;

    /* JADX INFO: renamed from: m */
    private static String f1605m = "";

    /* JADX INFO: renamed from: n */
    private static volatile boolean f1606n = false;

    /* JADX INFO: renamed from: o */
    private static String f1607o = "";

    /* JADX INFO: renamed from: p */
    private static boolean f1608p = false;

    /* JADX INFO: renamed from: q */
    private static boolean f1609q = true;

    /* JADX INFO: renamed from: r */
    private static String f1610r = null;

    /* JADX INFO: renamed from: s */
    private static IBinder f1611s = null;

    /* JADX INFO: renamed from: t */
    private static boolean f1612t = false;

    /* JADX INFO: renamed from: u */
    private static boolean f1613u = false;

    /* JADX INFO: renamed from: v */
    private static String f1614v = "";

    /* JADX INFO: renamed from: w */
    private static String f1615w = "";

    /* JADX INFO: renamed from: x */
    private static boolean f1616x = false;

    /* JADX INFO: renamed from: y */
    private static boolean f1617y = false;

    /* JADX INFO: renamed from: z */
    private static String f1618z = "";

    /* JADX INFO: renamed from: com.amap.api.col.3sl.il$a */
    /* JADX INFO: compiled from: DeviceInfo.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        AbstractC0792lc mo2557a(byte[] bArr, Map<String, String> map);

        /* JADX INFO: renamed from: a */
        String mo2558a();

        /* JADX INFO: renamed from: a */
        String mo2559a(Context context, String str);

        /* JADX INFO: renamed from: a */
        String mo2560a(String str, String str2, String str3, String str4);

        /* JADX INFO: renamed from: b */
        Map<String, String> mo2561b();
    }

    /* JADX INFO: renamed from: a */
    public static String m2506a() {
        return f1603k;
    }

    /* JADX INFO: renamed from: a */
    public static void m2509a(a aVar) {
        if (f1599g == null) {
            f1599g = aVar;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2511a(String str) {
        f1603k = str;
    }

    /* JADX INFO: renamed from: a */
    public static void m2512a(boolean z) {
        f1609q = z;
    }

    /* JADX INFO: renamed from: c */
    public static a m2518c() {
        return f1599g;
    }

    /* JADX INFO: renamed from: e */
    public static String m2521e() {
        return "";
    }

    /* JADX INFO: renamed from: f */
    public static String m2523f() {
        return "";
    }

    /* JADX INFO: renamed from: g */
    public static String m2525g() {
        return "";
    }

    /* JADX INFO: renamed from: h */
    public static String m2527h() {
        return f1618z;
    }

    /* JADX INFO: renamed from: j */
    public static String m2532j() {
        return f1601i;
    }

    /* JADX INFO: renamed from: k */
    public static String m2534k() {
        return f1573E;
    }

    /* JADX INFO: renamed from: m */
    public static String m2537m() {
        return "";
    }

    /* JADX INFO: renamed from: n */
    public static String m2539n() {
        return "";
    }

    /* JADX INFO: renamed from: q */
    public static void m2546q() {
        f1588T = -1;
        f1589U = false;
        f1590V = -1;
        f1591W = false;
        f1586R = "";
        f1587S = false;
        f1570B = "";
        f1571C = false;
    }

    /* JADX INFO: renamed from: r */
    static /* synthetic */ boolean m2548r() {
        f1612t = true;
        return true;
    }

    /* JADX INFO: renamed from: b */
    public static String m2514b() {
        try {
            if (!TextUtils.isEmpty(f1597e)) {
                return f1597e;
            }
            a aVar = f1599g;
            return aVar == null ? "" : aVar.mo2558a();
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2507a(final Context context) {
        if (!TextUtils.isEmpty(f1594b)) {
            return f1594b;
        }
        if (context == null) {
            return "";
        }
        String strM2500H = m2500H(context);
        f1594b = strM2500H;
        if (!TextUtils.isEmpty(strM2500H)) {
            return f1594b;
        }
        if (m2518c() == null || f1606n) {
            return "";
        }
        f1606n = true;
        C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.il.1
            @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
            public final void runTask() {
                try {
                    Map<String, String> mapMo2561b = C0720il.f1599g.mo2561b();
                    String strMo2560a = C0720il.f1599g.mo2560a(C0720il.m2524f(context), "", "", C0720il.m2539n());
                    if (TextUtils.isEmpty(strMo2560a)) {
                        return;
                    }
                    C0784kv.m3055a();
                    String strMo2559a = C0720il.f1599g.mo2559a(context, new String(C0784kv.m3057a(C0720il.f1599g.mo2557a(strMo2560a.getBytes(), mapMo2561b)).f2185a));
                    if (TextUtils.isEmpty(strMo2559a)) {
                        return;
                    }
                    C0720il.f1594b = strMo2559a;
                } catch (Throwable unused) {
                }
            }
        });
        return "";
    }

    /* JADX INFO: renamed from: b */
    public static String m2515b(Context context) {
        try {
            return m2495C(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    /* JADX INFO: renamed from: c */
    public static int m2517c(Context context) {
        try {
            return m2498F(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1;
        }
    }

    /* JADX INFO: renamed from: d */
    public static int m2519d(Context context) {
        try {
            return m2496D(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1;
        }
    }

    /* JADX INFO: renamed from: v */
    private static String m2552v(Context context) {
        try {
            String strM2991b = C0773kk.m2991b(context, "Alvin2", "UTDID2", "");
            return TextUtils.isEmpty(strM2991b) ? C0773kk.m2991b(context, "Alvin2", "UTDID", "") : strM2991b;
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: w */
    private static String m2553w(Context context) {
        FileInputStream fileInputStream;
        try {
            File file = new File(context.getExternalCacheDir().getAbsolutePath() + "/.UTSystemConfig/Global/Alvin2.xml");
            XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
            fileInputStream = new FileInputStream(file);
            try {
                xmlPullParserNewPullParser.setInput(fileInputStream, "utf-8");
                boolean z = false;
                for (int eventType = xmlPullParserNewPullParser.getEventType(); 1 != eventType; eventType = xmlPullParserNewPullParser.next()) {
                    if (eventType != 2) {
                        if (eventType == 3) {
                            z = false;
                        } else if (eventType == 4 && z) {
                            String text = xmlPullParserNewPullParser.getText();
                            try {
                                fileInputStream.close();
                            } catch (Throwable unused) {
                            }
                            return text;
                        }
                    } else if (xmlPullParserNewPullParser.getAttributeCount() > 0) {
                        int attributeCount = xmlPullParserNewPullParser.getAttributeCount();
                        for (int i = 0; i < attributeCount; i++) {
                            String attributeValue = xmlPullParserNewPullParser.getAttributeValue(i);
                            if ("UTDID2".equals(attributeValue) || "UTDID".equals(attributeValue)) {
                                z = true;
                            }
                        }
                    }
                }
            } catch (Throwable unused2) {
                if (fileInputStream == null) {
                    return "";
                }
            }
        } catch (Throwable unused3) {
            fileInputStream = null;
        }
        try {
            fileInputStream.close();
            return "";
        } catch (Throwable unused4) {
            return "";
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.il$c */
    /* JADX INFO: compiled from: DeviceInfo.java */
    static class c implements ServiceConnection {
        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
        }

        c() {
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            IBinder unused = C0720il.f1611s = iBinder;
        }
    }

    /* JADX INFO: renamed from: x */
    private static String m2554x(Context context) {
        try {
            if (!TextUtils.isEmpty(f1610r)) {
                return f1610r;
            }
            byte[] bArrDigest = MessageDigest.getInstance(C0729iu.m2670c("IU0hBMQ")).digest(context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures[0].toByteArray());
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b2 : bArrDigest) {
                stringBuffer.append(Integer.toHexString((b2 & 255) | 256).substring(1, 3));
            }
            String string = stringBuffer.toString();
            if (!TextUtils.isEmpty(string)) {
                f1610r = string;
            }
            return string;
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2508a(Context context, int i) {
        try {
            Intent intent = new Intent();
            if (i == 2) {
                intent.setAction(C0729iu.m2670c("WY29tLnVvZGlzLm9wZW5kZXZpY2UuT1BFTklEU19TRVJWSUNF"));
                intent.setPackage(C0729iu.m2670c("UY29tLmh1YXdlaS5od2lk"));
            } else if (i == 4) {
                intent.setClassName(C0729iu.m2670c("WY29tLnNhbXN1bmcuYW5kcm9pZC5kZXZpY2VpZHNlcnZpY2U"), C0729iu.m2670c("QY29tLnNhbXN1bmcuYW5kcm9pZC5kZXZpY2VpZHNlcnZpY2UuRGV2aWNlSWRTZXJ2aWNl"));
            } else {
                if (i != 5) {
                    f1608p = true;
                    return f1607o;
                }
                intent.setClassName(C0729iu.m2670c("YY29tLmhleXRhcC5vcGVuaWQ"), C0729iu.m2670c("SY29tLmhleXRhcC5vcGVuaWQuSWRlbnRpZnlTZXJ2aWNl"));
                intent.setAction(C0729iu.m2670c("EYWN0aW9uLmNvbS5oZXl0YXAub3BlbmlkLk9QRU5fSURfU0VSVklDRQ"));
            }
            c cVar = new c();
            if (context.bindService(intent, cVar, 1)) {
                int i2 = 0;
                while (i2 < 100 && TextUtils.isEmpty(f1607o)) {
                    i2++;
                    if (f1611s != null) {
                        Parcel parcelObtain = Parcel.obtain();
                        Parcel parcelObtain2 = Parcel.obtain();
                        if (i == 2) {
                            parcelObtain.writeInterfaceToken(C0729iu.m2670c("UY29tLnVvZGlzLm9wZW5kZXZpY2UuYWlkbC5PcGVuRGV2aWNlSWRlbnRpZmllclNlcnZpY2U"));
                        } else if (i == 4) {
                            parcelObtain.writeInterfaceToken(C0729iu.m2670c("UY29tLnNhbXN1bmcuYW5kcm9pZC5kZXZpY2VpZHNlcnZpY2UuSURldmljZUlkU2VydmljZQ"));
                        } else {
                            if (i == 5) {
                                try {
                                    parcelObtain.writeInterfaceToken(C0729iu.m2670c("KY29tLmhleXRhcC5vcGVuaWQuSU9wZW5JRA"));
                                    parcelObtain.writeString(context.getPackageName());
                                    parcelObtain.writeString(m2554x(context));
                                    parcelObtain.writeString(C0729iu.m2670c("IT1VJRA"));
                                } finally {
                                    try {
                                    } catch (Throwable th) {
                                    }
                                }
                            }
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                        }
                        f1611s.transact(1, parcelObtain, parcelObtain2, 0);
                        parcelObtain2.readException();
                        f1607o = parcelObtain2.readString();
                        parcelObtain2.recycle();
                        parcelObtain.recycle();
                    }
                    Thread.sleep(15L);
                }
                context.unbindService(cVar);
                f1611s = null;
            }
            return f1607o;
        } catch (Throwable th2) {
            C0756ju.m2870a(th2, "oa", String.valueOf(i));
            f1608p = true;
            return f1607o;
        }
    }

    /* JADX INFO: renamed from: y */
    private static String m2555y(Context context) {
        try {
            Class<?> cls = Class.forName(C0729iu.m2670c("WY29tLmFuZHJvaWQuaWQuaW1wbC5JZFByb3ZpZGVySW1wbA"));
            Object objInvoke = cls.getMethod(C0729iu.m2670c("MZ2V0T0FJRA"), Context.class).invoke(cls.newInstance(), context);
            if (objInvoke != null) {
                String str = (String) objInvoke;
                f1607o = str;
                return str;
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "oa", "xm");
            f1608p = true;
        }
        return f1607o;
    }

    /* JADX INFO: renamed from: z */
    private static String m2556z(Context context) {
        try {
            Cursor cursorQuery = context.getContentResolver().query(Uri.parse(C0729iu.m2670c("QY29udGVudDovL2NvbS52aXZvLnZtcy5JZFByb3ZpZGVyL0lkZW50aWZpZXJJZC9PQUlE")), null, null, null, null);
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    int columnCount = cursorQuery.getColumnCount();
                    int i = 0;
                    while (true) {
                        if (i >= columnCount) {
                            break;
                        }
                        if (C0729iu.m2670c("IdmFsdWU").equals(cursorQuery.getColumnName(i))) {
                            f1607o = cursorQuery.getString(i);
                            break;
                        }
                        i++;
                    }
                }
                cursorQuery.close();
            }
        } catch (Throwable th) {
            f1608p = true;
            C0756ju.m2870a(th, "oa", "vivo");
        }
        return f1607o;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: A */
    public static String m2493A(Context context) {
        if (C0729iu.m2670c("IeGlhb21p").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("IeGlhb21p").equalsIgnoreCase(Build.BRAND) || C0729iu.m2670c("IUkVETUk=").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("IUkVETUk=").equalsIgnoreCase(Build.BRAND)) {
            return m2555y(context);
        }
        if (C0729iu.m2670c("Idml2bw").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("Idml2bw").equalsIgnoreCase(Build.BRAND)) {
            return m2556z(context);
        }
        if (C0729iu.m2670c("IaHVhd2Vp").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("IaHVhd2Vp").equalsIgnoreCase(Build.BRAND) || C0729iu.m2670c("ISE9OT1I=").equalsIgnoreCase(Build.MANUFACTURER)) {
            return m2508a(context, 2);
        }
        if (C0729iu.m2670c("Mc2Ftc3VuZw").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("Mc2Ftc3VuZw").equalsIgnoreCase(Build.BRAND)) {
            return m2508a(context, 4);
        }
        if (C0729iu.m2670c("IT1BQTw").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("IT1BQTw").equalsIgnoreCase(Build.BRAND) || C0729iu.m2670c("MT25lUGx1cw").equalsIgnoreCase(Build.MANUFACTURER) || C0729iu.m2670c("MT25lUGx1cw").equalsIgnoreCase(Build.BRAND) || C0729iu.m2670c("IUkVBTE1F").equalsIgnoreCase(Build.BRAND)) {
            return m2508a(context, 5);
        }
        f1608p = true;
        return f1607o;
    }

    /* JADX INFO: renamed from: e */
    public static String m2522e(final Context context) {
        if (!f1609q || f1608p) {
            return "";
        }
        if (TextUtils.isEmpty(f1607o) && !f1612t) {
            if (Looper.getMainLooper() == Looper.myLooper()) {
                C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.il.2
                    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                    public final void runTask() {
                        C0720il.m2493A(context);
                        C0720il.m2548r();
                    }
                });
                return f1607o;
            }
            f1612t = true;
            return m2493A(context);
        }
        return f1607o;
    }

    /* JADX INFO: renamed from: f */
    public static String m2524f(Context context) {
        String str;
        if (f1613u) {
            String str2 = f1593a;
            return str2 == null ? "" : str2;
        }
        try {
            str = f1593a;
        } catch (Throwable unused) {
        }
        if (str != null && !"".equals(str)) {
            return f1593a;
        }
        if (m2516b(context, C0729iu.m2670c("WYW5kcm9pZC5wZXJtaXNzaW9uLldSSVRFX1NFVFRJTkdT"))) {
            f1593a = Settings.System.getString(context.getContentResolver(), "mqBRboGZkQPcAkyk");
        }
        if (!TextUtils.isEmpty(f1593a)) {
            f1613u = true;
            return f1593a;
        }
        try {
            String strM2552v = m2552v(context);
            f1593a = strM2552v;
            if (!TextUtils.isEmpty(strM2552v)) {
                f1613u = true;
                return f1593a;
            }
        } catch (Throwable unused2) {
        }
        try {
            f1593a = m2553w(context);
            f1613u = true;
        } catch (Throwable unused3) {
        }
        String str3 = f1593a;
        return str3 == null ? "" : str3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m2516b(Context context, String str) {
        return context != null && context.checkCallingOrSelfPermission(str) == 0;
    }

    /* JADX INFO: renamed from: i */
    static String[] m2530i() {
        return new String[]{"", ""};
    }

    /* JADX INFO: renamed from: g */
    static String m2526g(Context context) {
        try {
            TelephonyManager telephonyManagerM2499G = m2499G(context);
            if (telephonyManagerM2499G == null) {
                return "";
            }
            String networkOperator = telephonyManagerM2499G.getNetworkOperator();
            if (!TextUtils.isEmpty(networkOperator) && networkOperator.length() >= 3) {
                return networkOperator.substring(0, 3);
            }
            return "";
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: h */
    static String m2528h(Context context) {
        TelephonyManager telephonyManagerM2499G;
        if (f1571C) {
            return f1570B;
        }
        try {
            m2504L(context);
            telephonyManagerM2499G = m2499G(context);
        } catch (Throwable unused) {
        }
        if (telephonyManagerM2499G == null) {
            return f1570B;
        }
        String networkOperator = telephonyManagerM2499G.getNetworkOperator();
        if (!TextUtils.isEmpty(networkOperator) && networkOperator.length() >= 3) {
            f1570B = networkOperator.substring(3);
            f1571C = true;
            return f1570B;
        }
        f1571C = true;
        return f1570B;
    }

    /* JADX INFO: renamed from: i */
    public static int m2529i(Context context) {
        try {
            return m2498F(context);
        } catch (Throwable unused) {
            return -1;
        }
    }

    /* JADX INFO: renamed from: j */
    public static int m2531j(Context context) {
        try {
            return m2496D(context);
        } catch (Throwable unused) {
            return -1;
        }
    }

    /* JADX INFO: renamed from: k */
    public static NetworkInfo m2533k(Context context) {
        ConnectivityManager connectivityManagerM2497E;
        if (m2516b(context, C0729iu.m2670c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF")) && (connectivityManagerM2497E = m2497E(context)) != null) {
            return connectivityManagerM2497E.getActiveNetworkInfo();
        }
        return null;
    }

    /* JADX INFO: renamed from: l */
    static String m2535l(Context context) {
        try {
            NetworkInfo networkInfoM2533k = m2533k(context);
            if (networkInfoM2533k == null) {
                return null;
            }
            return networkInfoM2533k.getExtraInfo();
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: m */
    static String m2538m(Context context) {
        String str;
        String str2;
        try {
            str = f1572D;
        } catch (Throwable unused) {
        }
        if (str != null && !"".equals(str)) {
            return f1572D;
        }
        DisplayMetrics displayMetrics = new DisplayMetrics();
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager == null) {
            return "";
        }
        windowManager.getDefaultDisplay().getMetrics(displayMetrics);
        int i = displayMetrics.widthPixels;
        int i2 = displayMetrics.heightPixels;
        if (i2 > i) {
            str2 = i + "*" + i2;
        } else {
            str2 = i2 + "*" + i;
        }
        f1572D = str2;
        return f1572D;
    }

    /* JADX INFO: renamed from: n */
    public static String m2540n(Context context) {
        try {
            if (!m2516b(context, C0729iu.m2670c("WYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfUEhPTkVfU1RBVEU="))) {
                return f1583O;
            }
            TelephonyManager telephonyManagerM2499G = m2499G(context);
            return telephonyManagerM2499G == null ? "" : telephonyManagerM2499G.getNetworkOperatorName();
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: p */
    public static String m2544p(Context context) {
        try {
            String strM2534k = m2534k();
            try {
                if (TextUtils.isEmpty(strM2534k)) {
                    strM2534k = m2507a(context);
                }
                if (TextUtils.isEmpty(strM2534k)) {
                    strM2534k = m2524f(context);
                }
                if (TextUtils.isEmpty(strM2534k)) {
                    strM2534k = m2522e(context);
                }
                if (TextUtils.isEmpty(strM2534k)) {
                    strM2534k = m2525g();
                }
                return TextUtils.isEmpty(strM2534k) ? m2494B(context) : strM2534k;
            } catch (Throwable unused) {
                return strM2534k;
            }
        } catch (Throwable unused2) {
            return "";
        }
    }

    /* JADX INFO: renamed from: B */
    private static String m2494B(Context context) {
        if (!TextUtils.isEmpty(f1577I)) {
            return f1577I;
        }
        try {
            String strM2991b = C0773kk.m2991b(context, "open_common", "a1", "");
            if (TextUtils.isEmpty(strM2991b)) {
                f1577I = "amap" + UUID.randomUUID().toString().replace("_", "").toLowerCase();
                SharedPreferences.Editor editorM2979a = C0773kk.m2979a(context, "open_common");
                C0773kk.m2986a(editorM2979a, "a1", C0729iu.m2666b(f1577I));
                C0773kk.m2982a(editorM2979a);
            } else {
                f1577I = C0729iu.m2670c(strM2991b);
            }
            return f1577I;
        } catch (Throwable unused) {
            return f1577I;
        }
    }

    /* JADX INFO: renamed from: l */
    public static void m2536l() {
        try {
            C0755jt.m2853a();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: q */
    public static String m2545q(Context context) {
        return m2534k() + "#" + m2507a(context) + "#" + m2544p(context);
    }

    /* JADX INFO: renamed from: o */
    public static long m2541o() {
        long j = f1580L;
        if (j != 0) {
            return j;
        }
        try {
            StatFs statFs = new StatFs(Environment.getRootDirectory().getAbsolutePath());
            StatFs statFs2 = new StatFs(Environment.getExternalStorageDirectory().getAbsolutePath());
            f1580L = ((statFs.getBlockCountLong() * statFs.getBlockSizeLong()) / 1048576) + ((statFs2.getBlockCountLong() * statFs2.getBlockSizeLong()) / 1048576);
        } catch (Throwable unused) {
        }
        return f1580L;
    }

    /* JADX INFO: renamed from: r */
    public static int m2547r(Context context) {
        int i = f1581M;
        if (i != 0) {
            return i;
        }
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        if (activityManager == null) {
            return 0;
        }
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        int i2 = ((int) (memoryInfo.totalMem / 1024)) / 1024;
        f1581M = i2;
        return i2;
    }

    /* JADX INFO: renamed from: p */
    public static String m2543p() {
        if (!TextUtils.isEmpty(f1582N)) {
            return f1582N;
        }
        String property = System.getProperty("os.arch");
        f1582N = property;
        return property;
    }

    /* JADX INFO: renamed from: s */
    static String m2549s(Context context) {
        try {
            return m2495C(context);
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: C */
    private static String m2495C(Context context) {
        if (f1587S) {
            return f1586R;
        }
        m2504L(context);
        TelephonyManager telephonyManagerM2499G = m2499G(context);
        if (telephonyManagerM2499G == null) {
            return f1586R;
        }
        String simOperatorName = telephonyManagerM2499G.getSimOperatorName();
        f1586R = simOperatorName;
        if (TextUtils.isEmpty(simOperatorName)) {
            f1586R = telephonyManagerM2499G.getNetworkOperatorName();
        }
        f1587S = true;
        return f1586R;
    }

    /* JADX INFO: renamed from: D */
    private static int m2496D(Context context) {
        if (f1589U) {
            return f1588T;
        }
        m2504L(context);
        if (context == null || !m2516b(context, C0729iu.m2670c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF"))) {
            return f1588T;
        }
        ConnectivityManager connectivityManagerM2497E = m2497E(context);
        if (connectivityManagerM2497E == null) {
            return f1588T;
        }
        NetworkInfo activeNetworkInfo = connectivityManagerM2497E.getActiveNetworkInfo();
        if (activeNetworkInfo == null) {
            f1589U = true;
            return f1588T;
        }
        int type = activeNetworkInfo.getType();
        f1588T = type;
        f1589U = true;
        return type;
    }

    /* JADX INFO: renamed from: E */
    private static ConnectivityManager m2497E(Context context) {
        return (ConnectivityManager) context.getSystemService("connectivity");
    }

    /* JADX INFO: renamed from: F */
    private static int m2498F(Context context) {
        ConnectivityManager connectivityManagerM2497E;
        if (f1591W) {
            return f1590V;
        }
        m2504L(context);
        if (m2516b(context, C0729iu.m2670c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF")) && (connectivityManagerM2497E = m2497E(context)) != null) {
            NetworkInfo activeNetworkInfo = connectivityManagerM2497E.getActiveNetworkInfo();
            if (activeNetworkInfo != null && activeNetworkInfo.isAvailable()) {
                f1590V = activeNetworkInfo.getSubtype();
                f1591W = true;
            }
            return f1590V;
        }
        return f1590V;
    }

    /* JADX INFO: renamed from: G */
    private static TelephonyManager m2499G(Context context) {
        return (TelephonyManager) context.getSystemService("phone");
    }

    /* JADX INFO: renamed from: H */
    private static String m2500H(Context context) {
        String strM2501I;
        if (!f1595c) {
            return "";
        }
        try {
            strM2501I = m2501I(context);
        } catch (Throwable unused) {
            strM2501I = null;
        }
        if (TextUtils.isEmpty(strM2501I)) {
            f1595c = false;
            return "";
        }
        try {
            byte[] bytes = C0729iu.m2670c("MAAAAAAAAAAAAAAAAAAAAAA").getBytes("UTF-8");
            return new String(C0721im.m2567a(C0729iu.m2670c("HYW1hcGFkaXVhbWFwYWRpdWFtYXBhZGl1YW1hcGFkaXU").getBytes("UTF-8"), C0721im.m2569b(strM2501I), bytes), "UTF-8");
        } catch (Throwable unused2) {
            f1595c = false;
            return "";
        }
    }

    /* JADX INFO: renamed from: I */
    private static String m2501I(Context context) {
        String strM2502J;
        try {
            strM2502J = m2502J(context);
        } catch (Throwable unused) {
            strM2502J = "";
        }
        return !TextUtils.isEmpty(strM2502J) ? strM2502J : context == null ? "" : context.getSharedPreferences(C0729iu.m2670c("SU2hhcmVkUHJlZmVyZW5jZUFkaXU"), 0).getString(C0724ip.m2591b(C0729iu.m2670c("RYW1hcF9kZXZpY2VfYWRpdQ")), "");
    }

    /* JADX INFO: renamed from: J */
    private static String m2502J(Context context) {
        RandomAccessFile randomAccessFile;
        byte[] bArr;
        ByteArrayOutputStream byteArrayOutputStream;
        String[] strArrSplit;
        String strM2591b = C0724ip.m2591b(C0729iu.m2670c("LYW1hcF9kZXZpY2VfYWRpdQ"));
        String strM2503K = m2503K(context);
        if (TextUtils.isEmpty(strM2503K)) {
            return "";
        }
        File file = new File(strM2503K + File.separator + C0729iu.m2670c("KYmFja3Vwcw"), C0729iu.m2670c("MLmFkaXU"));
        if (file.exists() && file.canRead()) {
            if (file.length() == 0) {
                file.delete();
                return "";
            }
            ByteArrayOutputStream byteArrayOutputStream2 = null;
            try {
                randomAccessFile = new RandomAccessFile(file, "r");
                try {
                    bArr = new byte[1024];
                    byteArrayOutputStream = new ByteArrayOutputStream();
                } catch (Throwable unused) {
                }
            } catch (Throwable unused2) {
                randomAccessFile = null;
            }
            while (true) {
                try {
                    int i = randomAccessFile.read(bArr);
                    if (i == -1) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, i);
                } catch (Throwable unused3) {
                    byteArrayOutputStream2 = byteArrayOutputStream;
                    m2510a(byteArrayOutputStream2);
                }
                m2510a(randomAccessFile);
            }
            String str = new String(byteArrayOutputStream.toByteArray(), "UTF-8");
            if (!TextUtils.isEmpty(str) && str.contains(C0729iu.m2670c("SIw")) && (strArrSplit = str.split(C0729iu.m2670c("SIw"))) != null && strArrSplit.length == 2 && TextUtils.equals(strM2591b, strArrSplit[0])) {
                String str2 = strArrSplit[1];
                m2510a(byteArrayOutputStream);
                m2510a(randomAccessFile);
                return str2;
            }
            m2510a(byteArrayOutputStream);
            m2510a(randomAccessFile);
        }
        return "";
    }

    /* JADX INFO: renamed from: a */
    private static void m2510a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: K */
    private static String m2503K(Context context) {
        try {
            File externalCacheDir = context.getExternalCacheDir();
            if (externalCacheDir == null) {
                externalCacheDir = context.getCacheDir();
            }
            if (externalCacheDir != null) {
                return externalCacheDir.getAbsolutePath();
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.il$b */
    /* JADX INFO: compiled from: DeviceInfo.java */
    public static class b {

        /* JADX INFO: renamed from: a */
        private static Context f1621a;

        /* JADX INFO: renamed from: b */
        private static BroadcastReceiver f1622b;

        /* JADX INFO: renamed from: c */
        private static ConnectivityManager f1623c;

        /* JADX INFO: renamed from: d */
        private static NetworkRequest f1624d;

        /* JADX INFO: renamed from: e */
        private static ConnectivityManager.NetworkCallback f1625e;

        /* JADX INFO: renamed from: a */
        public final void m2562a(Context context) {
            if (Build.VERSION.SDK_INT < 24) {
                if (context == null || f1622b != null) {
                    return;
                }
                f1622b = new BroadcastReceiver() { // from class: com.amap.api.col.3sl.il.b.1
                    @Override // android.content.BroadcastReceiver
                    public final void onReceive(Context context2, Intent intent) {
                        if (C0729iu.m2670c("WYW5kcm9pZC5uZXQuY29ubi5DT05ORUNUSVZJVFlfQ0hBTkdF").equals(intent.getAction())) {
                            C0720il.m2546q();
                        }
                    }
                };
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction(C0729iu.m2670c("WYW5kcm9pZC5uZXQuY29ubi5DT05ORUNUSVZJVFlfQ0hBTkdF"));
                context.registerReceiver(f1622b, intentFilter);
                return;
            }
            if (C0720il.m2516b(context, C0729iu.m2670c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF")) && context != null && f1623c == null) {
                ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
                f1623c = connectivityManager;
                if (connectivityManager != null) {
                    f1624d = new NetworkRequest.Builder().addCapability(12).addTransportType(1).addTransportType(0).build();
                    ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: com.amap.api.col.3sl.il.b.2
                        @Override // android.net.ConnectivityManager.NetworkCallback
                        public final void onLost(Network network) {
                            super.onLost(network);
                            C0720il.m2546q();
                        }

                        @Override // android.net.ConnectivityManager.NetworkCallback
                        public final void onAvailable(Network network) {
                            super.onAvailable(network);
                            C0720il.m2546q();
                        }
                    };
                    f1625e = networkCallback;
                    f1623c.registerNetworkCallback(f1624d, networkCallback);
                    f1621a = context;
                }
            }
        }
    }

    /* JADX INFO: renamed from: L */
    private static synchronized b m2504L(Context context) {
        if (f1592X == null) {
            if (context == null) {
                return null;
            }
            b bVar = new b();
            f1592X = bVar;
            bVar.m2562a(context.getApplicationContext());
        }
        return f1592X;
    }

    /* JADX INFO: renamed from: t */
    public static String m2550t(Context context) {
        try {
            if (TextUtils.isEmpty(f1605m)) {
                f1605m = C0737jb.m2738a(context);
            }
        } catch (Throwable unused) {
        }
        return f1605m;
    }

    /* JADX INFO: renamed from: d */
    public static String m2520d() {
        if (Build.VERSION.SDK_INT >= 29) {
            return "";
        }
        try {
            String strM2539n = m2539n();
            return strM2539n.length() < 5 ? "" : strM2539n.substring(3, 5);
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    /* JADX INFO: renamed from: o */
    public static String m2542o(Context context) {
        ConnectivityManager connectivityManagerM2497E;
        NetworkInfo activeNetworkInfo;
        try {
            return (!m2516b(context, C0729iu.m2670c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF")) || (connectivityManagerM2497E = m2497E(context)) == null || (activeNetworkInfo = connectivityManagerM2497E.getActiveNetworkInfo()) == null) ? "" : activeNetworkInfo.getTypeName();
        } catch (Throwable unused) {
            return "";
        }
    }
}
