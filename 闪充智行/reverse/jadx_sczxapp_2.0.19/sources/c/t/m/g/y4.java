package c.t.m.g;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiManager;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class y4 {
    public static volatile long a;
    public static volatile a b = a.NETWORK_NONE;

    /* JADX INFO: compiled from: TML */
    public enum a {
        NETWORK_NONE,
        NETWORK_MOBILE,
        NETWORK_WIFI
    }

    public static boolean a() {
        return a(x3.a());
    }

    public static String b() {
        return b(x3.a());
    }

    public static a c() {
        return c(x3.a());
    }

    public static boolean d() {
        ConnectivityManager connectivityManager = (ConnectivityManager) g5.b("connectivity");
        if (b5.a(connectivityManager)) {
            return false;
        }
        try {
            NetworkInfo networkInfo = connectivityManager.getNetworkInfo(0);
            NetworkInfo networkInfo2 = connectivityManager.getNetworkInfo(1);
            if (networkInfo2 != null) {
                boolean zIsConnected = networkInfo2.isConnected();
                return (zIsConnected || networkInfo == null) ? zIsConnected : networkInfo.isConnected();
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    public static boolean e() {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) g5.b("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo != null) {
                return activeNetworkInfo.getType() == 1;
            }
            return false;
        } catch (Throwable unused) {
            return false;
        }
    }

    @Deprecated
    public static boolean a(Context context) {
        return a((WifiManager) g5.b("wifi"));
    }

    @Deprecated
    public static String b(Context context) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) g5.b("connectivity");
            NetworkInfo activeNetworkInfo = connectivityManager == null ? null : connectivityManager.getActiveNetworkInfo();
            if (activeNetworkInfo == null) {
                return "UNKNOWN";
            }
            return activeNetworkInfo.getTypeName().toUpperCase() + Operators.ARRAY_START_STR + activeNetworkInfo.getSubtypeName() + Operators.ARRAY_END_STR;
        } catch (Throwable unused) {
            return "UNKNOWN";
        }
    }

    @Deprecated
    public static a c(Context context) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (Math.abs(jCurrentTimeMillis - a) < 500) {
            return b;
        }
        a = jCurrentTimeMillis;
        a aVar = a.NETWORK_NONE;
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) g5.b("connectivity");
            NetworkInfo activeNetworkInfo = connectivityManager == null ? null : connectivityManager.getActiveNetworkInfo();
            aVar = (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) ? a.NETWORK_NONE : connectivityManager.isActiveNetworkMetered() ? a.NETWORK_MOBILE : a.NETWORK_WIFI;
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a("NetworkUtil", "getNetworkStatus error.", th);
            }
        }
        b = aVar;
        return b;
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x002a  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0070  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0075 A[PHI: r3 r4
      0x0075: PHI (r3v2 boolean) = (r3v3 boolean), (r3v3 boolean), (r3v7 boolean), (r3v7 boolean), (r3v7 boolean), (r3v7 boolean) binds: [B:43:0x006e, B:44:0x0070, B:28:0x0043, B:29:0x0045, B:31:0x004b, B:35:0x0061] A[DONT_GENERATE, DONT_INLINE]
      0x0075: PHI (r4v1 boolean) = (r4v2 boolean), (r4v2 boolean), (r4v4 boolean), (r4v4 boolean), (r4v4 boolean), (r4v4 boolean) binds: [B:43:0x006e, B:44:0x0070, B:28:0x0043, B:29:0x0045, B:31:0x004b, B:35:0x0061] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x007c  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00a4 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:58:0x002d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @java.lang.Deprecated
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean a(android.net.wifi.WifiManager r7) {
        /*
            java.lang.String r0 = "NetworkUtil"
            r1 = 0
            if (r7 != 0) goto L6
            return r1
        L6:
            r2 = 1
            c.t.m.g.g2 r3 = c.t.m.g.j5.a()     // Catch: java.lang.Throwable -> L67
            if (r3 == 0) goto L41
            java.lang.String r3 = r3.a()     // Catch: java.lang.Throwable -> L67
            if (r3 == 0) goto L2a
            int r4 = r3.length()     // Catch: java.lang.Throwable -> L67
            r5 = 17
            if (r4 != r5) goto L2a
            java.lang.String r4 = "2367abefABEF"
            r5 = 2
            java.lang.String r3 = r3.substring(r2, r5)     // Catch: java.lang.Throwable -> L67
            boolean r3 = r4.contains(r3)     // Catch: java.lang.Throwable -> L67
            if (r3 == 0) goto L2a
            r3 = 1
            goto L2b
        L2a:
            r3 = 0
        L2b:
            if (r3 != 0) goto L42
            java.lang.String r4 = "connectivity"
            java.lang.Object r4 = c.t.m.g.g5.b(r4)     // Catch: java.lang.Throwable -> L3f
            android.net.ConnectivityManager r4 = (android.net.ConnectivityManager) r4     // Catch: java.lang.Throwable -> L3f
            if (r4 == 0) goto L42
            boolean r4 = r4.isActiveNetworkMetered()     // Catch: java.lang.Throwable -> L3f
            if (r4 == 0) goto L42
            r4 = 1
            goto L43
        L3f:
            r7 = move-exception
            goto L69
        L41:
            r3 = 0
        L42:
            r4 = 0
        L43:
            if (r3 != 0) goto L75
            if (r4 != 0) goto L75
            android.net.DhcpInfo r7 = r7.getDhcpInfo()     // Catch: java.lang.Throwable -> L65
            if (r7 == 0) goto L75
            int r7 = r7.gateway     // Catch: java.lang.Throwable -> L65
            java.lang.String r7 = android.text.format.Formatter.formatIpAddress(r7)     // Catch: java.lang.Throwable -> L65
            java.lang.String r5 = "192.168.43.1"
            boolean r5 = r5.equals(r7)     // Catch: java.lang.Throwable -> L65
            if (r5 != 0) goto L63
            java.lang.String r5 = "172.20.10.1"
            boolean r7 = r5.equals(r7)     // Catch: java.lang.Throwable -> L65
            if (r7 == 0) goto L75
        L63:
            r7 = 1
            goto L76
        L65:
            r7 = move-exception
            goto L6a
        L67:
            r7 = move-exception
            r3 = 0
        L69:
            r4 = 0
        L6a:
            boolean r5 = c.t.m.g.u4.a()
            if (r5 == 0) goto L75
            java.lang.String r5 = "mobile hotspot error."
            c.t.m.g.u4.a(r0, r5, r7)
        L75:
            r7 = 0
        L76:
            boolean r5 = c.t.m.g.u4.a()
            if (r5 == 0) goto La2
            java.lang.StringBuilder r5 = new java.lang.StringBuilder
            java.lang.String r6 = "mobile hotspot: google["
            r5.<init>(r6)
            r5.append(r3)
            java.lang.String r6 = "], wifiMetered["
            r5.append(r6)
            r5.append(r4)
            java.lang.String r6 = "], oppo["
            r5.append(r6)
            r5.append(r7)
            java.lang.String r6 = "]"
            r5.append(r6)
            java.lang.String r5 = r5.toString()
            c.t.m.g.u4.a(r0, r5)
        La2:
            if (r3 != 0) goto La8
            if (r4 != 0) goto La8
            if (r7 == 0) goto La9
        La8:
            r1 = 1
        La9:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.y4.a(android.net.wifi.WifiManager):boolean");
    }
}
