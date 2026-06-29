package com.taobao.sophix.d.c;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import com.taobao.sophix.b.b;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    private int a;
    private String b;
    private String c;

    private a() {
        this.a = 0;
        this.b = GrsBaseInfo.CountryCodeSource.UNKNOWN;
        this.c = GrsBaseInfo.CountryCodeSource.UNKNOWN;
    }

    public static a a() {
        return C0088a.a;
    }

    /* JADX INFO: renamed from: com.taobao.sophix.d.c.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Sophix */
    private static final class C0088a {
        private static final a a = new a();
    }

    public String b() {
        return this.b;
    }

    public int c() {
        return this.a;
    }

    public void a(Context context) {
        b(context);
    }

    public String d() {
        int iC = a().c();
        return iC != 1 ? iC != 2 ? iC != 3 ? iC != 4 ? GrsBaseInfo.CountryCodeSource.UNKNOWN : "4G" : "3G" : "2G" : "WIFI";
    }

    private void b(Context context) {
        int iF = f(context);
        this.a = iF;
        if (iF == 1) {
            this.b = d(context);
            this.c = e(context);
        } else if (iF == 2 || iF == 3 || iF == 4) {
            this.b = c(context);
        }
        if (TextUtils.isEmpty(this.b)) {
            this.b = GrsBaseInfo.CountryCodeSource.UNKNOWN;
        }
    }

    private String c(Context context) {
        try {
            String simOperator = ((TelephonyManager) context.getSystemService("phone")).getSimOperator();
            if (!TextUtils.isEmpty(simOperator)) {
                return simOperator;
            }
        } catch (Throwable unused) {
        }
        return String.valueOf(0);
    }

    private String d(Context context) {
        try {
            WifiInfo connectionInfo = ((WifiManager) b.b.getSystemService("wifi")).getConnectionInfo();
            if (connectionInfo != null) {
                return connectionInfo.getSSID();
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    private String e(Context context) {
        try {
            WifiInfo connectionInfo = ((WifiManager) b.b.getSystemService("wifi")).getConnectionInfo();
            if (connectionInfo != null) {
                return connectionInfo.getBSSID();
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    private int f(Context context) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager == null) {
                return 0;
            }
            NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
            if (activeNetworkInfo != null && activeNetworkInfo.isAvailable() && activeNetworkInfo.isConnected()) {
                if (activeNetworkInfo.getType() == 1) {
                    return 1;
                }
                if (activeNetworkInfo.getType() != 0) {
                    return 0;
                }
                switch (activeNetworkInfo.getSubtype()) {
                    case 1:
                    case 2:
                    case 4:
                    case 7:
                    case 11:
                        return 2;
                    case 3:
                    case 5:
                    case 6:
                    case 8:
                    case 9:
                    case 10:
                    case 15:
                        return 3;
                    case 12:
                    case 14:
                    default:
                        return 0;
                    case 13:
                        return 4;
                }
            }
        } catch (Exception unused) {
        }
        return 255;
    }
}
