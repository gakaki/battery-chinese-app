package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiManager;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.sdk.poly.base.utils.PrivacyManager;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.util.Collections;
import java.util.Iterator;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.e */
/* JADX INFO: loaded from: classes.dex */
public class C2465e {

    /* JADX INFO: renamed from: a */
    private static String f6307a = "";

    /* JADX INFO: renamed from: b */
    private static boolean f6308b = false;

    /* JADX INFO: renamed from: a */
    public static String m6506a(Context context) {
        String strM6505a;
        if (context != null && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context) && !f6308b) {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            NetworkInfo networkInfo = connectivityManager.getNetworkInfo(0);
            NetworkInfo networkInfo2 = connectivityManager.getNetworkInfo(1);
            if (networkInfo.isConnected()) {
                strM6505a = m6504a();
            } else {
                strM6505a = networkInfo2.isConnected() ? m6505a(((WifiManager) context.getSystemService("wifi")).getConnectionInfo().getIpAddress()) : null;
            }
            f6307a = strM6505a;
            f6308b = true;
            return strM6505a;
        }
        return f6307a;
    }

    /* JADX INFO: renamed from: a */
    public static String m6504a() {
        try {
            Iterator it = Collections.list(NetworkInterface.getNetworkInterfaces()).iterator();
            while (it.hasNext()) {
                for (InetAddress inetAddress : Collections.list(((NetworkInterface) it.next()).getInetAddresses())) {
                    if (!inetAddress.isLoopbackAddress()) {
                        return inetAddress.getHostAddress();
                    }
                }
            }
            return null;
        } catch (SocketException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m6505a(int i) {
        return (i & 255) + Operators.DOT_STR + ((i >> 8) & 255) + Operators.DOT_STR + ((i >> 16) & 255) + Operators.DOT_STR + ((i >> 24) & 255);
    }
}
