package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import androidx.core.content.ContextCompat;
import com.hjq.permissions.Permission;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.sdk.poly.base.utils.PrivacyManager;
import java.lang.reflect.Method;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.d */
/* JADX INFO: loaded from: classes.dex */
public class C2464d {

    /* JADX INFO: renamed from: a */
    private static boolean f6297a = false;

    /* JADX INFO: renamed from: b */
    private static String[] f6298b = null;

    /* JADX INFO: renamed from: c */
    private static boolean f6299c = false;

    /* JADX INFO: renamed from: d */
    private static String f6300d = null;

    /* JADX INFO: renamed from: e */
    private static boolean f6301e = false;

    /* JADX INFO: renamed from: f */
    private static String f6302f = null;

    /* JADX INFO: renamed from: g */
    private static boolean f6303g = false;

    /* JADX INFO: renamed from: h */
    private static String f6304h = null;

    /* JADX INFO: renamed from: i */
    private static String f6305i = "";

    /* JADX INFO: renamed from: j */
    private static boolean f6306j = false;

    /* JADX INFO: renamed from: a */
    public static String m6458a(Context context) {
        if (PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context)) {
            if (PrivacyManager.getInstance().m7466e()) {
                String strM7464c = PrivacyManager.getInstance().m7464c();
                f6302f = strM7464c;
                return strM7464c;
            }
            if (!f6301e) {
                f6302f = Settings.System.getString(context.getContentResolver(), "android_id");
                f6301e = true;
            }
            return f6302f;
        }
        return f6302f;
    }

    /* JADX INFO: renamed from: b */
    private static String m6461b(Context context) {
        try {
            return ((TelephonyManager) context.getSystemService("phone")).getSubscriberId();
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: d */
    public static String m6463d(Context context) {
        String strM6461b;
        if (context == null) {
            return "";
        }
        try {
        } catch (Exception unused) {
            strM6461b = null;
        }
        if (ContextCompat.checkSelfPermission(context, Permission.READ_PHONE_STATE) == 0 && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context)) {
            if (PrivacyManager.getInstance().m7466e()) {
                String strM7463b = PrivacyManager.getInstance().m7463b();
                f6300d = strM7463b;
                return strM7463b;
            }
            if (f6299c) {
                return f6300d;
            }
            int iM6460b = m6460b(0, context);
            int iM6460b2 = m6460b(1, context);
            if (iM6460b == -1 && iM6460b2 == -1) {
                strM6461b = m6461b(context);
            } else {
                String str = (String) m6456a(iM6460b, context);
                String str2 = (String) m6456a(iM6460b2, context);
                if (TextUtils.isEmpty(str)) {
                    strM6461b = !TextUtils.isEmpty(str2) ? str2 : m6461b(context);
                } else if (TextUtils.isEmpty(str2) || str.equals(str2)) {
                    strM6461b = str;
                } else {
                    strM6461b = str + "," + str2;
                }
            }
            f6299c = true;
            f6300d = strM6461b;
            return strM6461b;
        }
        return f6300d;
    }

    /* JADX INFO: renamed from: e */
    public static String m6464e(Context context) {
        if (ContextCompat.checkSelfPermission(context, "android.permission.ACCESS_WIFI_STATE") == 0 && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context) && !f6303g) {
            WifiInfo connectionInfo = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getConnectionInfo();
            String macAddress = connectionInfo == null ? null : connectionInfo.getMacAddress();
            f6304h = macAddress;
            f6303g = true;
            return macAddress;
        }
        return f6304h;
    }

    /* JADX INFO: renamed from: f */
    public static String[] m6465f(Context context) {
        String deviceId;
        String deviceId2;
        if (context == null) {
            return null;
        }
        if (ContextCompat.checkSelfPermission(context, Permission.READ_PHONE_STATE) == 0 && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context)) {
            if (PrivacyManager.getInstance().m7466e()) {
                String[] strArrM7462a = PrivacyManager.getInstance().m7462a();
                f6298b = strArrM7462a;
                return strArrM7462a;
            }
            if (f6297a) {
                return f6298b;
            }
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            try {
                deviceId = telephonyManager.getDeviceId();
                deviceId2 = telephonyManager.getDeviceId(1);
                if (m6459a(deviceId)) {
                    deviceId = null;
                }
            } catch (Exception unused) {
                deviceId = null;
            }
            if (m6459a(deviceId2)) {
                deviceId2 = null;
            }
            if (!m6459a(deviceId) && !m6459a(deviceId2)) {
                f6298b = new String[]{deviceId, deviceId2};
            } else if (!m6459a(deviceId)) {
                f6298b = new String[]{deviceId};
            } else if (m6459a(deviceId2)) {
                f6298b = null;
            } else {
                f6298b = new String[]{deviceId2};
            }
            f6297a = true;
            return f6298b;
        }
        return f6298b;
    }

    /* JADX INFO: renamed from: b */
    private static int m6460b(int i, Context context) {
        Uri uri = Uri.parse("content://telephony/siminfo");
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(uri, new String[]{"_id", "sim_id"}, "sim_id = ?", new String[]{String.valueOf(i)}, null);
            if (cursorQuery != null && cursorQuery.moveToFirst()) {
                int i2 = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
                cursorQuery.close();
                return i2;
            }
            if (cursorQuery == null) {
                return -1;
            }
        } catch (Exception unused) {
            if (cursorQuery == null) {
                return -1;
            }
        } catch (Throwable th) {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            throw th;
        }
        cursorQuery.close();
        return -1;
    }

    /* JADX INFO: renamed from: c */
    public static String m6462c(Context context) {
        String simSerialNumber;
        if (context != null && ContextCompat.checkSelfPermission(context, Permission.READ_PHONE_STATE) == 0 && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context) && !f6306j) {
            if (C2491a.m6744a().m6755a(context) && PrivacyManager.getInstance().m7465d()) {
                try {
                    simSerialNumber = ((TelephonyManager) context.getSystemService("phone")).getSimSerialNumber();
                } catch (Exception unused) {
                    simSerialNumber = null;
                }
            } else {
                simSerialNumber = null;
            }
            f6305i = simSerialNumber;
            f6306j = true;
            return simSerialNumber;
        }
        return f6305i;
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0049, code lost:
    
        r6 = null;
     */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Object m6456a(int i, Context context) {
        Object objM6457a;
        Object systemService;
        int i2;
        try {
            systemService = context.getSystemService("phone");
            i2 = Build.VERSION.SDK_INT;
        } catch (Exception unused) {
        }
        if (i2 > 21) {
            objM6457a = m6457a(systemService.getClass().getName(), "getSubscriberId", systemService, new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
        } else {
            objM6457a = i2 == 21 ? m6457a(systemService.getClass().getName(), "getSubscriberId", systemService, new Class[]{Long.TYPE}, new Object[]{Integer.valueOf(i)}) : null;
        }
        return objM6457a;
    }

    /* JADX INFO: renamed from: a */
    private static Object m6457a(String str, String str2, Object obj, Class[] clsArr, Object[] objArr) {
        try {
            Method method = Class.forName(str).getMethod(str2, clsArr);
            if (method != null) {
                method.setAccessible(true);
                return method.invoke(obj, objArr);
            }
        } catch (ClassNotFoundException | NoSuchMethodException | Exception unused) {
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m6459a(String str) {
        return TextUtils.isEmpty(str) || str.contains("Unknown") || str.contains("00000000");
    }
}
