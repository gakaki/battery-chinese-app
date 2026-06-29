package com.mtxny.ibms.util;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Process;
import com.amap.api.maps.model.LatLng;
import com.mtxny.ibms.R;
import com.xiaomi.mipush.sdk.Constants;
import java.util.Iterator;
import java.util.List;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class GoogleNavigateUtil {
    private static double x_pi = 52.35987755982988d;

    public static boolean startGaodeNavigate(Context context, LatLng latLng) {
        if (!appIsInstalled(context, "com.autonavi.minimap")) {
            ToastUtil.showMsg(context.getString(R.string.str_nogaodemap));
            return false;
        }
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("androidamap://navi?sourceApplication=" + getAppName(context) + "&lat=" + MathUtil.changeDoubleToTenString(latLng.latitude) + "&lon=" + MathUtil.changeDoubleToTenString(latLng.longitude) + "&dev=0&style=2"));
        intent.setPackage("com.autonavi.minimap");
        context.startActivity(intent);
        return true;
    }

    public static boolean startGoogleNavigate(Context context, LatLng latLng) {
        if (!appIsInstalled(context, "com.google.android.apps.maps")) {
            return false;
        }
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("google.navigation:q=" + latLng.latitude + Constants.ACCEPT_TIME_SEPARATOR_SP + latLng.longitude));
        intent.setPackage("com.google.android.apps.maps");
        context.startActivity(intent);
        return true;
    }

    public static boolean startBaiduNavigate(Context context, LatLng latLng, LatLng latLng2) {
        if (!appIsInstalled(context, "com.baidu.BaiduMap")) {
            return false;
        }
        MathUtil.changeDoubleToTenString(latLng.latitude);
        String strChangeDoubleToTenString = MathUtil.changeDoubleToTenString(latLng.longitude);
        String str = strChangeDoubleToTenString + Constants.ACCEPT_TIME_SEPARATOR_SP + strChangeDoubleToTenString;
        String str2 = MathUtil.changeDoubleToTenString(latLng2.latitude) + Constants.ACCEPT_TIME_SEPARATOR_SP + MathUtil.changeDoubleToTenString(latLng2.longitude);
        Intent intent = new Intent();
        intent.setData(Uri.parse("baidumap://map/navi?origin=" + str + "&location=" + str2 + "&src=" + getAppProcessName(context) + "." + getAppName(context)));
        context.startActivity(intent);
        return true;
    }

    public static boolean startBaiduNavigate(Context context, LatLng latLng) {
        if (!appIsInstalled(context, "com.baidu.BaiduMap")) {
            ToastUtil.showMsg(context.getString(R.string.str_nobaidumap));
            return false;
        }
        context.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("baidumap://map/direction?destination=latlng:" + MathUtil.changeDoubleToTenString(latLng.latitude) + Constants.ACCEPT_TIME_SEPARATOR_SP + MathUtil.changeDoubleToTenString(latLng.longitude) + "|name:设备地址&mode=driving")));
        return true;
    }

    public static boolean appIsInstalled(Context context, String str) {
        PackageManager packageManager = context.getPackageManager();
        if (Build.VERSION.SDK_INT >= 30) {
            Iterator<ApplicationInfo> it = packageManager.getInstalledApplications(0).iterator();
            while (it.hasNext()) {
                if (str.equals(it.next().packageName)) {
                    return true;
                }
            }
            return false;
        }
        List<PackageInfo> installedPackages = packageManager.getInstalledPackages(0);
        if (installedPackages != null) {
            for (int i = 0; i < installedPackages.size(); i++) {
                if (installedPackages.get(i).packageName.equals(str)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static synchronized String getAppName(Context context) {
        try {
        } catch (Exception e) {
            e.printStackTrace();
            return "";
        }
        return context.getResources().getString(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).applicationInfo.labelRes);
    }

    public static String getAppProcessName(Context context) {
        int iMyPid = Process.myPid();
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : ((ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME)).getRunningAppProcesses()) {
            if (runningAppProcessInfo.pid == iMyPid) {
                return runningAppProcessInfo.processName;
            }
        }
        return "";
    }

    public static LatLng baiduToGaode(LatLng latLng) {
        double d = latLng.longitude - 0.0065d;
        double d2 = latLng.latitude - 0.006d;
        double dSqrt = Math.sqrt((d * d) + (d2 * d2)) - (Math.sin(x_pi * d2) * 2.0E-5d);
        double dAtan2 = Math.atan2(d2, d) - (Math.cos(d * x_pi) * 3.0E-6d);
        return new LatLng(Math.sin(dAtan2) * dSqrt, dSqrt * Math.cos(dAtan2));
    }

    public static LatLng gaodeToBaidu(LatLng latLng) {
        return gaodeToBaidu(latLng.latitude, latLng.longitude);
    }

    public static LatLng gaodeToBaidu(double d, double d2) {
        double dSqrt = Math.sqrt((d * d) + (d2 * d2)) + (Math.sin(x_pi * d2) * 2.0E-5d);
        double dAtan2 = Math.atan2(d2, d) + (Math.cos(d * x_pi) * 3.0E-6d);
        double[] dArr = {(Math.cos(dAtan2) * dSqrt) + 0.0065d, (dSqrt * Math.sin(dAtan2)) + 0.006d};
        return new LatLng(dArr[0], dArr[1]);
    }
}
