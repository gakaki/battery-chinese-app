package com.amap.api.col.s;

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
import android.os.StatFs;
import android.os.storage.StorageManager;
import android.provider.Settings;
import android.support.v4.media.session.PlaybackStateCompat;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Xml;
import android.view.WindowManager;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.Map;
import java.util.UUID;
import kotlin.UByte;
import org.android.agoo.common.AgooConstants;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: DeviceInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class ca {
    private static String A = "";
    private static boolean B = false;
    private static String C = "";
    private static String D = "";
    private static String E = "";
    private static boolean F = false;
    private static boolean G = false;
    private static String H = "";
    private static boolean I = false;
    private static boolean J = false;
    private static long K = 0;
    private static int L = 0;
    private static String M = null;
    private static String N = "";
    private static boolean O = true;
    private static boolean P = false;
    private static String Q = "";
    private static boolean R = false;
    private static int S = -1;
    private static boolean T = false;
    private static int U = -1;
    private static boolean V = false;
    private static volatile b W = null;
    static String a = "";
    static String b = "";
    static volatile boolean c = true;
    public static boolean d = false;
    static String e = "";
    static boolean f = false;
    public static a g = null;
    static int h = -1;
    static String i = "";
    static String j = "";
    private static String k = null;
    private static boolean l = false;
    private static String m = "";
    private static volatile boolean n = false;
    private static String o = "";
    private static boolean p = false;
    private static String q = null;
    private static IBinder r = null;
    private static boolean s = false;
    private static boolean t = false;
    private static String u = "";
    private static String v = "";
    private static boolean w = false;
    private static boolean x = false;
    private static String y = "";
    private static boolean z = false;

    /* JADX INFO: compiled from: DeviceInfo.java */
    public interface a {
        dz a(byte[] bArr, Map<String, String> map);

        String a();

        String a(Context context, String str);

        String a(String str, String str2, String str3, String str4);

        Map<String, String> b();
    }

    public static String e() {
        return "";
    }

    public static String f() {
        return "";
    }

    public static String g() {
        return "";
    }

    public static String l() {
        return "";
    }

    public static String m() {
        return "";
    }

    static /* synthetic */ boolean q() {
        s = true;
        return true;
    }

    public static String a() {
        return k;
    }

    public static String b() {
        try {
            if (TextUtils.isEmpty(e)) {
                return g == null ? "" : g.a();
            }
            return e;
        } catch (Throwable unused) {
            return "";
        }
    }

    public static void a(a aVar) {
        if (g == null) {
            g = aVar;
        }
    }

    public static a c() {
        return g;
    }

    public static String a(final Context context) {
        if (!TextUtils.isEmpty(b)) {
            return b;
        }
        if (context == null) {
            return "";
        }
        String strC = C(context);
        b = strC;
        if (!TextUtils.isEmpty(strC)) {
            return b;
        }
        if (c() == null || n) {
            return "";
        }
        n = true;
        ex.a().b(new ey() { // from class: com.amap.api.col.s.ca.1
            @Override // com.amap.api.col.s.ey
            public final void a() {
                try {
                    Map<String, String> mapB = ca.g.b();
                    String strA = ca.g.a(ca.f(context), "", "", ca.m());
                    if (TextUtils.isEmpty(strA)) {
                        return;
                    }
                    dt.a();
                    String strA2 = ca.g.a(context, new String(dt.a(ca.g.a(strA.getBytes(), mapB)).a));
                    if (TextUtils.isEmpty(strA2)) {
                        return;
                    }
                    ca.b = strA2;
                } catch (Throwable unused) {
                }
            }
        });
        return "";
    }

    public static String b(Context context) {
        try {
            return x(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    public static String d() {
        if (Build.VERSION.SDK_INT >= 29) {
            return "";
        }
        try {
            String strM = m();
            return strM.length() < 5 ? "" : strM.substring(3, 5);
        } catch (Throwable th) {
            th.printStackTrace();
            return "";
        }
    }

    public static int c(Context context) {
        try {
            return A(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1;
        }
    }

    public static int d(Context context) {
        try {
            return y(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1;
        }
    }

    private static String q(Context context) {
        try {
            String strB = di.b(context, "Alvin2", "UTDID2", "");
            return TextUtils.isEmpty(strB) ? di.b(context, "Alvin2", "UTDID", "") : strB;
        } catch (Throwable unused) {
            return "";
        }
    }

    private static String r(Context context) throws XmlPullParserException, IOException {
        FileInputStream fileInputStream = null;
        try {
            if (ci.a(context, "android.permission.READ_EXTERNAL_STORAGE") && "mounted".equals(Environment.getExternalStorageState())) {
                File file = new File(Environment.getExternalStorageDirectory().getAbsolutePath() + "/.UTSystemConfig/Global/Alvin2.xml");
                XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
                FileInputStream fileInputStream2 = new FileInputStream(file);
                try {
                    xmlPullParserNewPullParser.setInput(fileInputStream2, "utf-8");
                    boolean z2 = false;
                    for (int eventType = xmlPullParserNewPullParser.getEventType(); 1 != eventType; eventType = xmlPullParserNewPullParser.next()) {
                        if (eventType != 2) {
                            if (eventType == 3) {
                                z2 = false;
                            } else if (eventType == 4 && z2) {
                                String text = xmlPullParserNewPullParser.getText();
                                try {
                                    fileInputStream2.close();
                                } catch (Throwable unused) {
                                }
                                return text;
                            }
                        } else if (xmlPullParserNewPullParser.getAttributeCount() > 0) {
                            int attributeCount = xmlPullParserNewPullParser.getAttributeCount();
                            for (int i2 = 0; i2 < attributeCount; i2++) {
                                String attributeValue = xmlPullParserNewPullParser.getAttributeValue(i2);
                                if ("UTDID2".equals(attributeValue) || "UTDID".equals(attributeValue)) {
                                    z2 = true;
                                }
                            }
                        }
                    }
                    fileInputStream = fileInputStream2;
                } catch (Throwable unused2) {
                    fileInputStream = fileInputStream2;
                    if (fileInputStream == null) {
                        return "";
                    }
                }
            }
            if (fileInputStream == null) {
                return "";
            }
        } catch (Throwable unused3) {
        }
        try {
            fileInputStream.close();
            return "";
        } catch (Throwable unused4) {
            return "";
        }
    }

    /* JADX INFO: compiled from: DeviceInfo.java */
    static class c implements ServiceConnection {
        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
        }

        c() {
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            IBinder unused = ca.r = iBinder;
        }
    }

    private static String s(Context context) {
        try {
            if (!TextUtils.isEmpty(q)) {
                return q;
            }
            byte[] bArrDigest = MessageDigest.getInstance(ci.c("IU0hBMQ")).digest(context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures[0].toByteArray());
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b2 : bArrDigest) {
                stringBuffer.append(Integer.toHexString((b2 & UByte.MAX_VALUE) | 256).substring(1, 3));
            }
            String string = stringBuffer.toString();
            if (!TextUtils.isEmpty(string)) {
                q = string;
            }
            return string;
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x00c3 A[Catch: all -> 0x00f0, TRY_ENTER, TryCatch #0 {all -> 0x00f0, blocks: (B:3:0x0001, B:7:0x000f, B:9:0x0014, B:12:0x004f, B:17:0x0060, B:19:0x0068, B:21:0x006e, B:32:0x00c3, B:33:0x00c6, B:37:0x00d4, B:39:0x00d9, B:40:0x00df, B:41:0x00e0, B:42:0x00e7, B:43:0x00ed, B:10:0x002d, B:11:0x003d, B:36:0x00cb, B:31:0x00b5, B:26:0x007e, B:27:0x009f, B:28:0x00a9), top: B:48:0x0001, inners: #1, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x00b5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String a(android.content.Context r12, int r13) {
        /*
            Method dump skipped, instruction units count: 255
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.s.ca.a(android.content.Context, int):java.lang.String");
    }

    private static String t(Context context) throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        try {
            Class<?> cls = Class.forName(ci.c("WY29tLmFuZHJvaWQuaWQuaW1wbC5JZFByb3ZpZGVySW1wbA"));
            Object objInvoke = cls.getMethod(ci.c("MZ2V0T0FJRA"), Context.class).invoke(cls.newInstance(), context);
            if (objInvoke != null) {
                String str = (String) objInvoke;
                o = str;
                return str;
            }
        } catch (Throwable th) {
            dc.a(th, "oa", "xm");
            p = true;
        }
        return o;
    }

    private static String u(Context context) {
        try {
            Cursor cursorQuery = context.getContentResolver().query(Uri.parse(ci.c("QY29udGVudDovL2NvbS52aXZvLnZtcy5JZFByb3ZpZGVyL0lkZW50aWZpZXJJZC9PQUlE")), null, null, null, null);
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    int columnCount = cursorQuery.getColumnCount();
                    int i2 = 0;
                    while (true) {
                        if (i2 >= columnCount) {
                            break;
                        }
                        if (ci.c("IdmFsdWU").equals(cursorQuery.getColumnName(i2))) {
                            o = cursorQuery.getString(i2);
                            break;
                        }
                        i2++;
                    }
                }
                cursorQuery.close();
            }
        } catch (Throwable th) {
            p = true;
            dc.a(th, "oa", AgooConstants.MESSAGE_SYSTEM_SOURCE_VIVO);
        }
        return o;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String v(Context context) throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        if (ci.c("IeGlhb21p").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("IeGlhb21p").equalsIgnoreCase(Build.BRAND) || ci.c("IUkVETUk=").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("IUkVETUk=").equalsIgnoreCase(Build.BRAND)) {
            return t(context);
        }
        if (ci.c("Idml2bw").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("Idml2bw").equalsIgnoreCase(Build.BRAND)) {
            return u(context);
        }
        if (ci.c("IaHVhd2Vp").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("IaHVhd2Vp").equalsIgnoreCase(Build.BRAND) || ci.c("ISE9OT1I=").equalsIgnoreCase(Build.MANUFACTURER)) {
            return a(context, 2);
        }
        if (ci.c("Mc2Ftc3VuZw").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("Mc2Ftc3VuZw").equalsIgnoreCase(Build.BRAND)) {
            return a(context, 4);
        }
        if (ci.c("IT1BQTw").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("IT1BQTw").equalsIgnoreCase(Build.BRAND) || ci.c("MT25lUGx1cw").equalsIgnoreCase(Build.MANUFACTURER) || ci.c("MT25lUGx1cw").equalsIgnoreCase(Build.BRAND) || ci.c("IUkVBTE1F").equalsIgnoreCase(Build.BRAND)) {
            return a(context, 5);
        }
        p = true;
        return o;
    }

    public static String e(final Context context) throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        if (p) {
            return "";
        }
        if (!TextUtils.isEmpty(o)) {
            return o;
        }
        if (s) {
            return o;
        }
        if (Looper.getMainLooper() == Looper.myLooper()) {
            ex.a().b(new ey() { // from class: com.amap.api.col.s.ca.2
                @Override // com.amap.api.col.s.ey
                public final void a() throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
                    ca.v(context);
                    ca.q();
                }
            });
            return o;
        }
        s = true;
        return v(context);
    }

    public static String f(Context context) throws XmlPullParserException, IOException {
        if (t) {
            String str = a;
            return str == null ? "" : str;
        }
        if (a != null && !"".equals(a)) {
            return a;
        }
        if (b(context, ci.c("WYW5kcm9pZC5wZXJtaXNzaW9uLldSSVRFX1NFVFRJTkdT"))) {
            a = Settings.System.getString(context.getContentResolver(), "mqBRboGZkQPcAkyk");
        }
        if (!TextUtils.isEmpty(a)) {
            t = true;
            return a;
        }
        try {
            String strQ = q(context);
            a = strQ;
            if (!TextUtils.isEmpty(strQ)) {
                t = true;
                return a;
            }
        } catch (Throwable unused) {
        }
        try {
            a = r(context);
            t = true;
        } catch (Throwable unused2) {
        }
        String str2 = a;
        return str2 == null ? "" : str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(Context context, String str) {
        return context != null && context.checkCallingOrSelfPermission(str) == 0;
    }

    public static String h() {
        return y;
    }

    static String[] i() {
        return new String[]{"", ""};
    }

    static String g(Context context) {
        TelephonyManager telephonyManagerB;
        if (B) {
            return A;
        }
        try {
            G(context);
            telephonyManagerB = B(context);
        } catch (Throwable unused) {
        }
        if (telephonyManagerB == null) {
            return A;
        }
        String networkOperator = telephonyManagerB.getNetworkOperator();
        if (!TextUtils.isEmpty(networkOperator) && networkOperator.length() >= 3) {
            A = networkOperator.substring(3);
            B = true;
            return A;
        }
        B = true;
        return A;
    }

    public static int h(Context context) {
        try {
            return A(context);
        } catch (Throwable unused) {
            return -1;
        }
    }

    public static int i(Context context) {
        try {
            return y(context);
        } catch (Throwable unused) {
            return -1;
        }
    }

    static String j(Context context) {
        String str;
        if (C != null && !"".equals(C)) {
            return C;
        }
        DisplayMetrics displayMetrics = new DisplayMetrics();
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager == null) {
            return "";
        }
        windowManager.getDefaultDisplay().getMetrics(displayMetrics);
        int i2 = displayMetrics.widthPixels;
        int i3 = displayMetrics.heightPixels;
        if (i3 > i2) {
            str = i2 + "*" + i3;
        } else {
            str = i3 + "*" + i2;
        }
        C = str;
        return C;
    }

    public static String j() {
        return i;
    }

    public static String l(Context context) {
        try {
            String strK = k();
            try {
                if (TextUtils.isEmpty(strK)) {
                    strK = a(context);
                }
                if (TextUtils.isEmpty(strK)) {
                    strK = f(context);
                }
                if (TextUtils.isEmpty(strK)) {
                    strK = e(context);
                }
                if (TextUtils.isEmpty(strK)) {
                    strK = g();
                }
                return TextUtils.isEmpty(strK) ? w(context) : strK;
            } catch (Throwable unused) {
                return strK;
            }
        } catch (Throwable unused2) {
            return "";
        }
    }

    private static String w(Context context) {
        if (!TextUtils.isEmpty(H)) {
            return H;
        }
        try {
            String strB = di.b(context, "open_common", "a1", "");
            if (TextUtils.isEmpty(strB)) {
                H = "amap" + UUID.randomUUID().toString().replace("_", "").toLowerCase();
                SharedPreferences.Editor editorA = di.a(context, "open_common");
                di.a(editorA, "a1", ci.b(H));
                di.a(editorA);
            } else {
                H = ci.c(strB);
            }
            return H;
        } catch (Throwable unused) {
            return H;
        }
    }

    public static String k() {
        return D;
    }

    public static long n() {
        long blockCount;
        long blockCount2;
        long j2 = K;
        if (j2 != 0) {
            return j2;
        }
        try {
            StatFs statFs = new StatFs(Environment.getRootDirectory().getAbsolutePath());
            StatFs statFs2 = new StatFs(Environment.getExternalStorageDirectory().getAbsolutePath());
            if (Build.VERSION.SDK_INT >= 18) {
                blockCount = (statFs.getBlockCountLong() * statFs.getBlockSizeLong()) / 1048576;
                blockCount2 = (statFs2.getBlockCountLong() * statFs2.getBlockSizeLong()) / 1048576;
            } else {
                blockCount = (((long) statFs.getBlockCount()) * ((long) statFs.getBlockSize())) / 1048576;
                blockCount2 = (((long) statFs2.getBlockCount()) * ((long) statFs2.getBlockSize())) / 1048576;
            }
            K = blockCount + blockCount2;
        } catch (Throwable unused) {
        }
        return K;
    }

    public static int m(Context context) {
        BufferedReader bufferedReader;
        int i2 = L;
        if (i2 != 0) {
            return i2;
        }
        int iIntValue = 0;
        if (Build.VERSION.SDK_INT >= 16) {
            ActivityManager activityManager = (ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME);
            if (activityManager == null) {
                return 0;
            }
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            iIntValue = (int) (memoryInfo.totalMem / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID);
        } else {
            BufferedReader bufferedReader2 = null;
            try {
                try {
                    bufferedReader = new BufferedReader(new FileReader(new File("/proc/meminfo")));
                } catch (IOException unused) {
                }
                try {
                    iIntValue = Integer.valueOf(bufferedReader.readLine().split("\\s+")[1]).intValue();
                    bufferedReader.close();
                } catch (Throwable unused2) {
                    bufferedReader2 = bufferedReader;
                    if (bufferedReader2 != null) {
                        bufferedReader2.close();
                    }
                    int i3 = iIntValue / 1024;
                    L = i3;
                    return i3;
                }
            } catch (Throwable unused3) {
            }
        }
        int i32 = iIntValue / 1024;
        L = i32;
        return i32;
    }

    public static String o() {
        if (!TextUtils.isEmpty(M)) {
            return M;
        }
        String property = System.getProperty("os.arch");
        M = property;
        return property;
    }

    static String n(Context context) {
        try {
            return x(context);
        } catch (Throwable unused) {
            return "";
        }
    }

    private static String x(Context context) {
        if (R) {
            return Q;
        }
        G(context);
        if (!b(context, ci.c("WYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfUEhPTkVfU1RBVEU="))) {
            return Q;
        }
        TelephonyManager telephonyManagerB = B(context);
        if (telephonyManagerB == null) {
            return Q;
        }
        String simOperatorName = telephonyManagerB.getSimOperatorName();
        Q = simOperatorName;
        if (TextUtils.isEmpty(simOperatorName)) {
            Q = telephonyManagerB.getNetworkOperatorName();
        }
        R = true;
        return Q;
    }

    private static int y(Context context) {
        if (T) {
            return S;
        }
        G(context);
        if (context == null || !b(context, ci.c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF"))) {
            return S;
        }
        ConnectivityManager connectivityManagerZ = z(context);
        if (connectivityManagerZ == null) {
            return S;
        }
        NetworkInfo activeNetworkInfo = connectivityManagerZ.getActiveNetworkInfo();
        if (activeNetworkInfo == null) {
            T = true;
            return S;
        }
        int type = activeNetworkInfo.getType();
        S = type;
        T = true;
        return type;
    }

    private static ConnectivityManager z(Context context) {
        return (ConnectivityManager) context.getSystemService("connectivity");
    }

    private static int A(Context context) {
        if (V) {
            return U;
        }
        G(context);
        if (!b(context, ci.c("WYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfUEhPTkVfU1RBVEU="))) {
            return U;
        }
        TelephonyManager telephonyManagerB = B(context);
        if (telephonyManagerB == null) {
            return U;
        }
        int networkType = telephonyManagerB.getNetworkType();
        U = networkType;
        V = true;
        return networkType;
    }

    private static TelephonyManager B(Context context) {
        return (TelephonyManager) context.getSystemService("phone");
    }

    private static String C(Context context) {
        if (!c) {
            return "";
        }
        String strD = null;
        try {
            strD = D(context);
        } catch (Throwable unused) {
        }
        if (TextUtils.isEmpty(strD)) {
            c = false;
            return "";
        }
        try {
            byte[] bytes = ci.c("MAAAAAAAAAAAAAAAAAAAAAA").getBytes("UTF-8");
            return new String(cb.a(ci.c("HYW1hcGFkaXVhbWFwYWRpdWFtYXBhZGl1YW1hcGFkaXU").getBytes("UTF-8"), cb.b(strD), bytes), "UTF-8");
        } catch (Throwable unused2) {
            c = false;
            return "";
        }
    }

    private static String D(Context context) {
        String strE;
        try {
            strE = E(context);
        } catch (Throwable unused) {
            strE = "";
        }
        return !TextUtils.isEmpty(strE) ? strE : context == null ? "" : context.getSharedPreferences(ci.c("SU2hhcmVkUHJlZmVyZW5jZUFkaXU"), 0).getString(ce.a(ci.c("RYW1hcF9kZXZpY2VfYWRpdQ")), "");
    }

    private static String E(Context context) {
        RandomAccessFile randomAccessFile;
        byte[] bArr;
        ByteArrayOutputStream byteArrayOutputStream;
        String[] strArrSplit;
        if (Build.VERSION.SDK_INT >= 19 && !b(context, ci.c("EYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfRVhURVJOQUxfU1RPUkFHRQ=="))) {
            return "";
        }
        String strA = ce.a(ci.c("LYW1hcF9kZXZpY2VfYWRpdQ"));
        String strF = F(context);
        if (TextUtils.isEmpty(strF)) {
            return "";
        }
        File file = new File(strF + File.separator + ci.c("KYmFja3Vwcw"), ci.c("MLmFkaXU"));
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
                    int i2 = randomAccessFile.read(bArr);
                    if (i2 == -1) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, i2);
                } catch (Throwable unused3) {
                    byteArrayOutputStream2 = byteArrayOutputStream;
                    a(byteArrayOutputStream2);
                }
                a(randomAccessFile);
            }
            String str = new String(byteArrayOutputStream.toByteArray(), "UTF-8");
            if (!TextUtils.isEmpty(str) && str.contains(ci.c("SIw")) && (strArrSplit = str.split(ci.c("SIw"))) != null && strArrSplit.length == 2 && TextUtils.equals(strA, strArrSplit[0])) {
                String str2 = strArrSplit[1];
                a(byteArrayOutputStream);
                a(randomAccessFile);
                return str2;
            }
            a(byteArrayOutputStream);
            a(randomAccessFile);
        }
        return "";
    }

    private static void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable unused) {
            }
        }
    }

    private static String F(Context context) {
        if (Build.VERSION.SDK_INT < 9) {
            return null;
        }
        try {
            StorageManager storageManager = (StorageManager) context.getSystemService("storage");
            Class<?> cls = Class.forName(ci.c("SYW5kcm9pZC5vcy5zdG9yYWdlLlN0b3JhZ2VWb2x1bWU"));
            Method method = storageManager.getClass().getMethod(ci.c("MZ2V0Vm9sdW1lTGlzdA"), new Class[0]);
            Method method2 = cls.getMethod(ci.c("FZ2V0UGF0aA"), new Class[0]);
            Method method3 = cls.getMethod(ci.c("DaXNSZW1vdmFibGU"), new Class[0]);
            Object objInvoke = method.invoke(storageManager, new Object[0]);
            int length = Array.getLength(objInvoke);
            for (int i2 = 0; i2 < length; i2++) {
                Object obj = Array.get(objInvoke, i2);
                String str = (String) method2.invoke(obj, new Object[0]);
                if (!((Boolean) method3.invoke(obj, new Object[0])).booleanValue()) {
                    return str;
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    public static void p() {
        S = -1;
        T = false;
        U = -1;
        V = false;
        Q = "";
        R = false;
        A = "";
        B = false;
    }

    /* JADX INFO: compiled from: DeviceInfo.java */
    public static class b {
        private static Context a;
        private static BroadcastReceiver b;
        private static ConnectivityManager c;
        private static NetworkRequest d;
        private static ConnectivityManager.NetworkCallback e;

        public final void a(Context context) {
            if (Build.VERSION.SDK_INT >= 24) {
                if (ca.b(context, ci.c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF")) && context != null && c == null) {
                    ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
                    c = connectivityManager;
                    if (connectivityManager != null) {
                        d = new NetworkRequest.Builder().addCapability(0).addCapability(1).build();
                        ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: com.amap.api.col.s.ca.b.2
                            @Override // android.net.ConnectivityManager.NetworkCallback
                            public final void onLost(Network network) {
                                super.onLost(network);
                                ca.p();
                            }

                            @Override // android.net.ConnectivityManager.NetworkCallback
                            public final void onAvailable(Network network) {
                                super.onAvailable(network);
                                ca.p();
                            }
                        };
                        e = networkCallback;
                        c.registerNetworkCallback(d, networkCallback);
                        a = context;
                        return;
                    }
                    return;
                }
                return;
            }
            if (context == null || b != null) {
                return;
            }
            b = new BroadcastReceiver() { // from class: com.amap.api.col.s.ca.b.1
                @Override // android.content.BroadcastReceiver
                public final void onReceive(Context context2, Intent intent) {
                    if (ci.c("WYW5kcm9pZC5uZXQuY29ubi5DT05ORUNUSVZJVFlfQ0hBTkdF").equals(intent.getAction())) {
                        ca.p();
                    }
                }
            };
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(ci.c("WYW5kcm9pZC5uZXQuY29ubi5DT05ORUNUSVZJVFlfQ0hBTkdF"));
            context.registerReceiver(b, intentFilter);
        }
    }

    private static synchronized b G(Context context) {
        if (W == null) {
            if (context == null) {
                return null;
            }
            b bVar = new b();
            W = bVar;
            bVar.a(context.getApplicationContext());
        }
        return W;
    }

    public static String o(Context context) {
        try {
            if (TextUtils.isEmpty(m)) {
                m = cp.a(context);
            }
        } catch (Throwable unused) {
        }
        return m;
    }

    public static String k(Context context) {
        ConnectivityManager connectivityManagerZ;
        NetworkInfo activeNetworkInfo;
        try {
            return (!b(context, ci.c("AYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19ORVRXT1JLX1NUQVRF")) || (connectivityManagerZ = z(context)) == null || (activeNetworkInfo = connectivityManagerZ.getActiveNetworkInfo()) == null) ? "" : activeNetworkInfo.getTypeName();
        } catch (Throwable unused) {
            return "";
        }
    }
}
