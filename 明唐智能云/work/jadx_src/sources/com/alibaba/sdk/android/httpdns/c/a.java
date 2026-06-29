package com.alibaba.sdk.android.httpdns.c;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private int i;
    private String q;
    private String r;

    /* JADX INFO: renamed from: com.alibaba.sdk.android.httpdns.c.a$a, reason: collision with other inner class name */
    private static final class C0023a {
        private static final a b = new a();
    }

    private a() {
        this.i = 0;
        this.q = GrsBaseInfo.CountryCodeSource.UNKNOWN;
        this.r = GrsBaseInfo.CountryCodeSource.UNKNOWN;
    }

    private int a(Context context) {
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

    public static a a() {
        return C0023a.b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private String m102a(Context context) {
        try {
            String simOperator = ((TelephonyManager) context.getSystemService("phone")).getSimOperator();
            if (!TextUtils.isEmpty(simOperator)) {
                return simOperator;
            }
        } catch (Throwable unused) {
        }
        return String.valueOf(0);
    }

    private String b(Context context) {
        try {
            WifiInfo connectionInfo = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getConnectionInfo();
            if (connectionInfo != null) {
                return connectionInfo.getSSID();
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    private String c(Context context) {
        try {
            WifiInfo connectionInfo = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getConnectionInfo();
            if (connectionInfo != null) {
                return connectionInfo.getBSSID();
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    private void d(Context context) {
        int iA = a(context);
        this.i = iA;
        if (iA == 1) {
            this.q = b(context);
            this.r = c(context);
        } else if (iA == 2 || iA == 3 || iA == 4) {
            this.q = m102a(context);
        }
        if (TextUtils.isEmpty(this.q)) {
            this.q = GrsBaseInfo.CountryCodeSource.UNKNOWN;
        }
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public void m103c(Context context) {
        d(context);
    }

    public int getNetworkType() {
        return this.i;
    }

    public boolean h() {
        return this.i == 1;
    }

    public String i() {
        return this.q;
    }

    public String j() {
        return this.r;
    }
}
