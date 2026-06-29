package com.alibaba.sdk.android.feedback.util;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import com.alibaba.sdk.android.feedback.impl.FeedbackAPI;
import com.ta.utdid2.device.UTDevice;
import com.umeng.analytics.pro.ak;
import java.util.HashMap;
import java.util.Map;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes.dex */
public class i {
    private static final String a = i.class.getSimpleName();

    public static Map a(Context context) {
        HashMap map = new HashMap();
        if (context != null) {
            try {
                map.put("package", context.getPackageName());
                PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
                String string = packageInfo.versionName;
                String str = "";
                if (string == null || string.length() <= 0) {
                    string = "";
                }
                if (FeedbackAPI.mExtInfo != null && FeedbackAPI.mExtInfo.has("AppVersionReplacement")) {
                    string = FeedbackAPI.mExtInfo.getString("AppVersionReplacement");
                    com.alibaba.sdk.android.feedback.xblink.i.g.a(a, "FeedbackAPI Read property of AppVersionReplacement, the actual app_version " + packageInfo.versionName + " has been replaced with " + string);
                }
                if (string == null || string.length() <= 0) {
                    string = "";
                }
                map.put("app_version", string);
                map.put("sdk_version", "3.3.0");
                map.put("os", MessageService.MSG_DB_READY_REPORT);
                map.put(ak.y, Build.VERSION.RELEASE);
                map.put("device_model", Build.MODEL);
                DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
                int i = displayMetrics.widthPixels;
                map.put("resolution", displayMetrics.heightPixels + "x" + i);
                try {
                    String[] strArrC = c(context);
                    map.put(ak.Q, strArrC[0]);
                    if (strArrC[0].equals("2G/3G")) {
                        map.put(ak.R, strArrC[1]);
                    } else {
                        map.put(ak.R, "Unknown");
                    }
                } catch (Exception unused) {
                    map.put(ak.Q, "Unknown");
                    map.put(ak.R, "Unknown");
                }
                TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
                if (telephonyManager != null) {
                    String networkOperatorName = telephonyManager.getNetworkOperatorName();
                    if (!TextUtils.isEmpty(networkOperatorName)) {
                        str = networkOperatorName;
                    }
                    map.put("carrier", str);
                }
                map.put(ak.E, Build.BOARD);
                map.put(ak.F, Build.BRAND);
                map.put(ak.H, Build.MANUFACTURER);
                map.put("device_uuid", b(context));
            } catch (Exception e) {
                com.alibaba.sdk.android.feedback.xblink.i.g.a(a, "getDeviceInfo Exception", e);
            }
        }
        return map;
    }

    public static String b(Context context) {
        return UTDevice.getUtdid(context);
    }

    private static String[] c(Context context) {
        String[] strArr = {"Unknown", "Unknown"};
        try {
        } catch (Exception e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a(a, "getNetworkState Exception", e);
        }
        if (context.getPackageManager().checkPermission("android.permission.ACCESS_NETWORK_STATE", context.getPackageName()) != 0) {
            strArr[0] = "Unknown";
            return strArr;
        }
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        if (connectivityManager == null) {
            strArr[0] = "Unknown";
            return strArr;
        }
        NetworkInfo networkInfo = connectivityManager.getNetworkInfo(1);
        if (networkInfo != null && networkInfo.getState() == NetworkInfo.State.CONNECTED) {
            strArr[0] = "Wi-Fi";
            return strArr;
        }
        NetworkInfo networkInfo2 = connectivityManager.getNetworkInfo(0);
        if (networkInfo2 != null && networkInfo2.getState() == NetworkInfo.State.CONNECTED) {
            strArr[0] = "2G/3G";
            strArr[1] = networkInfo2.getSubtypeName();
            return strArr;
        }
        return strArr;
    }
}
