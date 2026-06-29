package com.alibaba.sdk.android.push.common.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.ServiceInfo;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import com.mtxny.ibms.receiver.MyMessageReceiver;
import com.taobao.accs.utl.AdapterUtilityImpl;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes.dex */
public class AppInfoUtil {
    public static final int CHANNEL_SERVICE_PROCESS = 1;
    private static final String TAG = "MPS:AppInfoUtil";
    private static AmsLogger sLogger = AmsLogger.getLogger(TAG);

    public static String getAppVersionName(Context context) {
        if (context == null) {
            sLogger.e("Get app version name failed: context null");
            return null;
        }
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (PackageManager.NameNotFoundException e) {
            sLogger.e("version name not found!", e);
            return null;
        }
    }

    public static String getChannelServiceData(Context context, int i) {
        try {
            ServiceInfo serviceInfo = context.getPackageManager().getServiceInfo(new ComponentName(context.getPackageName(), com.alibaba.sdk.android.push.common.a.a.CHANNEL_SERVICE.a()), 131584);
            if (i != 1) {
                return null;
            }
            return serviceInfo.processName;
        } catch (PackageManager.NameNotFoundException unused) {
            sLogger.e("Meta data name " + com.alibaba.sdk.android.push.common.a.a.CHANNEL_SERVICE.a() + " not found!");
            return null;
        }
    }

    public static String getProcessName(Context context) {
        return AdapterUtilityImpl.getProcessName(context);
    }

    public static boolean isChannelProcess(Context context) {
        try {
            String str = context.getPackageName() + com.alibaba.sdk.android.push.common.a.b.d();
            String processName = getProcessName(context);
            if (str.equals("")) {
                return false;
            }
            return str.equalsIgnoreCase(processName);
        } catch (Throwable th) {
            sLogger.e("isChannelProcess:get process name failed.", th);
            return false;
        }
    }

    public static boolean isComponentExists(Context context, String str, String str2) {
        if (context == null) {
            sLogger.e("Get component info failed: context null");
            return false;
        }
        PackageManager packageManager = context.getPackageManager();
        ComponentName componentName = new ComponentName(context.getPackageName(), str);
        try {
            if (str2.equals("service")) {
                packageManager.getServiceInfo(componentName, 131584);
            } else if (str2.equals(AgooConstants.OPEN_ACTIIVTY_NAME)) {
                packageManager.getActivityInfo(componentName, 131584);
            } else {
                if (!str2.equals(MyMessageReceiver.REC_TAG)) {
                    return false;
                }
                packageManager.getReceiverInfo(componentName, 131584);
            }
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            sLogger.e("component:" + str + " not found!");
            return false;
        }
    }

    public static boolean isMainProcess(Context context) {
        return AdapterUtilityImpl.isMainProcess(context);
    }

    public static boolean isPermissionGranted(Context context, String str) {
        if (context == null) {
            sLogger.e("Get permission info failed: context null");
            return false;
        }
        try {
            return context.getPackageManager().checkPermission(str, context.getPackageName()) == 0;
        } catch (Throwable th) {
            sLogger.e("isPermissionGranted:Get permission info failed.", th);
            return false;
        }
    }
}
