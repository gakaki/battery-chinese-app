package c.t.m.g;

import android.content.Context;
import android.os.Build;
import android.telephony.TelephonyManager;
import androidx.core.content.PermissionChecker;
import com.hjq.permissions.Permission;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class s4 {
    public static s4 a = new s4();

    public static s4 a() {
        return a;
    }

    public final int a(int i) {
        if (i == 0) {
            return 64;
        }
        if (i == 1) {
            return 128;
        }
        if (i != 2) {
            return i != 3 ? 0 : 512;
        }
        return 256;
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0041  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0045  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0049  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public int b(android.content.Context r7) {
        /*
            r6 = this;
            java.lang.String r0 = "gps"
            if (r7 != 0) goto L6
            r7 = -1
            return r7
        L6:
            boolean r1 = r6.d(r7)
            r2 = 0
            java.lang.String r3 = "location"
            java.lang.Object r3 = r7.getSystemService(r3)     // Catch: java.lang.Exception -> L38
            android.location.LocationManager r3 = (android.location.LocationManager) r3     // Catch: java.lang.Exception -> L38
            if (r3 == 0) goto L36
            android.content.ContentResolver r4 = r7.getContentResolver()     // Catch: java.lang.Throwable -> L20
            java.lang.String r5 = "location_mode"
            int r4 = android.provider.Settings.Secure.getInt(r4, r5)     // Catch: java.lang.Throwable -> L20
            goto L21
        L20:
            r4 = 0
        L21:
            boolean r5 = r3.isProviderEnabled(r0)     // Catch: java.lang.Exception -> L34
            java.util.List r3 = r3.getAllProviders()     // Catch: java.lang.Exception -> L34
            if (r3 != 0) goto L2d
            r2 = r5
            goto L3a
        L2d:
            boolean r2 = r3.contains(r0)     // Catch: java.lang.Exception -> L34
            r0 = r2
            r2 = r5
            goto L3b
        L34:
            goto L3a
        L36:
            r4 = 0
            goto L3a
        L38:
            goto L36
        L3a:
            r0 = 0
        L3b:
            int r7 = r6.a(r7)
            if (r1 != 0) goto L43
            int r7 = r7 + 1
        L43:
            if (r2 != 0) goto L47
            int r7 = r7 + 4
        L47:
            if (r0 != 0) goto L4b
            int r7 = r7 + 16
        L4b:
            int r0 = r6.a(r4)
            int r7 = r7 + r0
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.s4.b(android.content.Context):int");
    }

    public String c(Context context) {
        try {
            String[] strArr = {Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION, "android.permission.ACCESS_WIFI_STATE", "android.permission.CHANGE_WIFI_STATE", "android.permission.ACCESS_NETWORK_STATE", "android.permission.CHANGE_NETWORK_STATE"};
            ArrayList arrayList = new ArrayList();
            Collections.addAll(arrayList, strArr);
            if (Build.VERSION.SDK_INT >= 29) {
                arrayList.add(Permission.ACCESS_BACKGROUND_LOCATION);
            }
            int i = context.getApplicationInfo().targetSdkVersion;
            int i2 = 0;
            for (int i3 = 0; i3 < arrayList.size(); i3++) {
                try {
                    if (!a(context, (String) arrayList.get(i3), i)) {
                        i2 |= 1 << i3;
                    }
                } catch (Throwable unused) {
                    i2 = -1;
                }
            }
            return Build.VERSION.SDK_INT + com.alipay.sdk.m.w.a.p + i + com.alipay.sdk.m.w.a.p + i2 + com.alipay.sdk.m.w.a.p + a().b(context);
        } catch (Throwable unused2) {
            return "";
        }
    }

    public boolean d(Context context) {
        try {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager == null) {
                return false;
            }
            if (g5.a(telephonyManager) == 5) {
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public final boolean a(Context context, String str, int i) {
        if (Build.VERSION.SDK_INT >= 23) {
            return i < 23 ? PermissionChecker.checkSelfPermission(context, str) == 0 : context.checkSelfPermission(str) == 0;
        }
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0024  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0027  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x002b  */
    /* JADX WARN: Removed duplicated region for block: B:26:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final int a(android.content.Context r4) {
        /*
            r3 = this;
            r0 = 0
            java.lang.String r1 = "wifi"
            java.lang.Object r4 = r4.getSystemService(r1)     // Catch: java.lang.Throwable -> L1e
            android.net.wifi.WifiManager r4 = (android.net.wifi.WifiManager) r4     // Catch: java.lang.Throwable -> L1e
            if (r4 == 0) goto L1c
            boolean r1 = r4.isWifiEnabled()     // Catch: java.lang.Throwable -> L1e
            boolean r4 = r4.isScanAlwaysAvailable()     // Catch: java.lang.Throwable -> L1a
            r2 = 1
            if (r4 == 0) goto L18
            r4 = 1
            goto L22
        L18:
            r4 = 0
            goto L22
        L1a:
            goto L20
        L1c:
            r1 = 0
            goto L20
        L1e:
            goto L1c
        L20:
            r4 = 0
            r2 = 0
        L22:
            if (r1 != 0) goto L25
            r0 = 2
        L25:
            if (r2 != 0) goto L29
            int r0 = r0 + 8
        L29:
            if (r4 != 0) goto L2d
            int r0 = r0 + 32
        L2d:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.s4.a(android.content.Context):int");
    }
}
