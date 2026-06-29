package c.t.m.g;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g8 {
    public static int a(Context context) {
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        if (i8.a(connectivityManager)) {
            return -1;
        }
        try {
            NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
            if (activeNetworkInfo != null) {
                return activeNetworkInfo.getType();
            }
        } catch (Exception unused) {
        }
        return -1;
    }

    public static String b(Context context) {
        int iA = a(context);
        return iA == -1 ? "none" : iA == 0 ? "mobile" : iA == 1 ? "wifi" : "none";
    }

    public static boolean c(Context context) {
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        if (i8.a(connectivityManager)) {
            return false;
        }
        try {
            NetworkInfo networkInfo = connectivityManager.getNetworkInfo(0);
            NetworkInfo networkInfo2 = connectivityManager.getNetworkInfo(1);
            if (networkInfo2 != null) {
                boolean zIsConnected = networkInfo2.isConnected();
                return (zIsConnected || networkInfo == null) ? zIsConnected : networkInfo.isConnected();
            }
        } catch (Exception unused) {
        }
        return false;
    }
}
