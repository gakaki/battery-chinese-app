package com.alibaba.android.bindingx.core;

import android.util.Log;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class LogProxy {
    private static final String KEY_DEBUG = "debug";
    public static boolean sEnableLog = false;

    /* JADX INFO: renamed from: d */
    public static void m705d(String str) {
        if (sEnableLog) {
            Log.d(BindingXConstants.TAG, str);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m706d(String str, Throwable th) {
        if (sEnableLog) {
            Log.d(BindingXConstants.TAG, str, th);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m707e(String str) {
        if (sEnableLog) {
            Log.e(BindingXConstants.TAG, str);
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m708e(String str, Throwable th) {
        if (sEnableLog) {
            Log.e(BindingXConstants.TAG, str, th);
        }
    }

    public static void enableLogIfNeeded(Map<String, Object> map) {
        Object obj;
        if (map == null || (obj = map.get("debug")) == null) {
            return;
        }
        sEnableLog = obj instanceof Boolean ? ((Boolean) obj).booleanValue() : obj instanceof String ? AbsoluteConst.TRUE.equals((String) obj) : false;
    }

    /* JADX INFO: renamed from: i */
    public static void m709i(String str) {
        if (sEnableLog) {
            Log.i(BindingXConstants.TAG, str);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m710i(String str, Throwable th) {
        if (sEnableLog) {
            Log.i(BindingXConstants.TAG, str, th);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m711v(String str) {
        if (sEnableLog) {
            Log.v(BindingXConstants.TAG, str);
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m712v(String str, Throwable th) {
        if (sEnableLog) {
            Log.v(BindingXConstants.TAG, str, th);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m713w(String str) {
        if (sEnableLog) {
            Log.w(BindingXConstants.TAG, str);
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m714w(String str, Throwable th) {
        if (sEnableLog) {
            Log.w(BindingXConstants.TAG, str, th);
        }
    }
}
