package com.alibaba.sdk.android.push.utils;

import android.content.Context;
import com.alibaba.sdk.android.logger.ILog;
import com.taobao.accs.utl.AdapterUtilityImpl;

/* JADX INFO: loaded from: classes.dex */
public class SysUtils {
    private static ILog log = ThirdPushLogger.getLogger(SysUtils.class);
    private static Boolean isMainProcess = null;

    public static boolean isMainProcess(Context context) {
        Boolean bool = isMainProcess;
        if (bool != null) {
            return bool.booleanValue();
        }
        try {
            Boolean boolValueOf = Boolean.valueOf(AdapterUtilityImpl.isMainProcess(context));
            isMainProcess = boolValueOf;
            return boolValueOf.booleanValue();
        } catch (Throwable th) {
            log.e("isMainProcess exception!! third push will be disabled", th);
            return false;
        }
    }
}
