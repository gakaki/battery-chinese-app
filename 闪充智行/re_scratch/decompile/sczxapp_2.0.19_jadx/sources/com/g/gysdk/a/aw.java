package com.g.gysdk.a;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.d;
import com.getui.gtc.base.util.CommonUtil;
import com.hjq.permissions.Permission;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class aw {
    private static ax a = ax.UNKNOWN;

    public static GyErrorCode a(Context context) {
        try {
            return !b(context) ? GyErrorCode.NO_NET : !d(context) ? GyErrorCode.NO_MOBILE_DATA : GyErrorCode.SUCCESS;
        } catch (Throwable th) {
            ao.b(th);
            return GyErrorCode.UNKNOWN_ERROR;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:32:0x006d, code lost:
    
        if (r0.equals("46000") != false) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x0078, code lost:
    
        if (r0.equals("46011") != false) goto L37;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0083, code lost:
    
        if (r0.equals("46009") != false) goto L41;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static com.g.gysdk.a.ax a() {
        /*
            android.content.Context r0 = com.g.gysdk.a.d.c()     // Catch: java.lang.Throwable -> L8d
            java.lang.String r1 = "phone"
            java.lang.Object r0 = r0.getSystemService(r1)     // Catch: java.lang.Throwable -> L8d
            android.telephony.TelephonyManager r0 = (android.telephony.TelephonyManager) r0     // Catch: java.lang.Throwable -> L8d
            java.lang.String r0 = r0.getSimOperator()     // Catch: java.lang.Throwable -> L8d
            boolean r1 = android.text.TextUtils.isEmpty(r0)     // Catch: java.lang.Throwable -> L8d
            if (r1 != 0) goto L91
            int r1 = r0.hashCode()     // Catch: java.lang.Throwable -> L8d
            r2 = 49679479(0x2f60c77, float:3.6153606E-37)
            if (r1 == r2) goto L7d
            r2 = 49679502(0x2f60c8e, float:3.6153657E-37)
            if (r1 == r2) goto L72
            switch(r1) {
                case 49679470: goto L67;
                case 49679471: goto L5e;
                case 49679472: goto L55;
                case 49679473: goto L4c;
                case 49679474: goto L43;
                case 49679475: goto L3a;
                case 49679476: goto L31;
                case 49679477: goto L28;
                default: goto L27;
            }     // Catch: java.lang.Throwable -> L8d
        L27:
            goto L88
        L28:
            java.lang.String r1 = "46007"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L6f
        L31:
            java.lang.String r1 = "46006"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L85
        L3a:
            java.lang.String r1 = "46005"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L7a
        L43:
            java.lang.String r1 = "46004"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L6f
        L4c:
            java.lang.String r1 = "46003"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L7a
        L55:
            java.lang.String r1 = "46002"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L6f
        L5e:
            java.lang.String r1 = "46001"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
            goto L85
        L67:
            java.lang.String r1 = "46000"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
        L6f:
            com.g.gysdk.a.ax r0 = com.g.gysdk.a.ax.CM     // Catch: java.lang.Throwable -> L8d
            return r0
        L72:
            java.lang.String r1 = "46011"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
        L7a:
            com.g.gysdk.a.ax r0 = com.g.gysdk.a.ax.CT     // Catch: java.lang.Throwable -> L8d
            return r0
        L7d:
            java.lang.String r1 = "46009"
            boolean r1 = r0.equals(r1)     // Catch: java.lang.Throwable -> L8d
            if (r1 == 0) goto L88
        L85:
            com.g.gysdk.a.ax r0 = com.g.gysdk.a.ax.CU     // Catch: java.lang.Throwable -> L8d
            return r0
        L88:
            com.g.gysdk.a.ax r1 = com.g.gysdk.a.ax.UNKNOWN     // Catch: java.lang.Throwable -> L8d
            r1.f = r0     // Catch: java.lang.Throwable -> L8d
            goto L91
        L8d:
            r0 = move-exception
            com.g.gysdk.a.ap.e(r0)
        L91:
            com.g.gysdk.a.ax r0 = com.g.gysdk.a.ax.UNKNOWN
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.g.gysdk.a.aw.a():com.g.gysdk.a.ax");
    }

    public static ax a(int i) {
        if (d.a(d.a.DEBUG_UI)) {
            ao.c("DEBUG_UI模式");
            return ax.CU;
        }
        if (i <= -2) {
            return a;
        }
        if (i != -1) {
            return ax.a(i);
        }
        ax axVarA = a();
        a = axVarA;
        return axVarA;
    }

    public static boolean b(Context context) {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo != null) {
                return activeNetworkInfo.isAvailable();
            }
            return false;
        } catch (Throwable th) {
            ao.b(th);
            return true;
        }
    }

    public static boolean c(Context context) {
        int simState;
        try {
            simState = ((TelephonyManager) context.getSystemService("phone")).getSimState();
        } catch (Throwable th) {
            ao.b(th);
        }
        return (simState == 0 || simState == 1) ? false : true;
    }

    public static boolean d(Context context) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            Method declaredMethod = ConnectivityManager.class.getDeclaredMethod("getMobileDataEnabled", null);
            declaredMethod.setAccessible(true);
            return ((Boolean) declaredMethod.invoke(connectivityManager, null)).booleanValue();
        } catch (Throwable th) {
            ao.b(th);
            return true;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x0028  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x002b  */
    /* JADX WARN: Removed duplicated region for block: B:20:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static int e(android.content.Context r4) {
        /*
            r0 = 0
            r1 = 1
            java.lang.String r2 = "connectivity"
            java.lang.Object r2 = r4.getSystemService(r2)     // Catch: java.lang.Throwable -> L19
            android.net.ConnectivityManager r2 = (android.net.ConnectivityManager) r2     // Catch: java.lang.Throwable -> L19
            android.net.NetworkInfo r2 = r2.getNetworkInfo(r1)     // Catch: java.lang.Throwable -> L19
            if (r2 == 0) goto L17
            boolean r2 = r2.isConnectedOrConnecting()     // Catch: java.lang.Throwable -> L19
            if (r2 == 0) goto L17
            goto L1f
        L17:
            r2 = 0
            goto L20
        L19:
            r2 = move-exception
            java.lang.String r3 = "getNetworkType error"
            com.g.gysdk.a.ap.e(r3, r2)
        L1f:
            r2 = 1
        L20:
            com.g.gysdk.GyErrorCode r4 = a(r4)
            com.g.gysdk.GyErrorCode r3 = com.g.gysdk.GyErrorCode.SUCCESS
            if (r4 != r3) goto L29
            r0 = 1
        L29:
            if (r2 == 0) goto L2d
            int r0 = r0 + 2
        L2d:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.g.gysdk.a.aw.e(android.content.Context):int");
    }

    public static String f(Context context) {
        try {
            if (!CommonUtil.hasPermission(context, Permission.READ_PHONE_STATE, false)) {
                ap.c("getRadioType: hasPermission(READ_PHONE_STATE) return false");
                return "";
            }
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            switch (telephonyManager != null ? Build.VERSION.SDK_INT >= 24 ? telephonyManager.getDataNetworkType() : telephonyManager.getNetworkType() : 0) {
            }
            return "";
        } catch (Throwable th) {
            ap.e("getRadioType error", th);
            return "";
        }
    }
}
