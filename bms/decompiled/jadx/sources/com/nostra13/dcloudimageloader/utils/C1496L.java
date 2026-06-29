package com.nostra13.dcloudimageloader.utils;

import android.util.Log;
import com.nostra13.dcloudimageloader.core.ImageLoader;

/* JADX INFO: renamed from: com.nostra13.dcloudimageloader.utils.L */
/* JADX INFO: loaded from: classes2.dex */
public final class C1496L {
    private static volatile boolean DISABLED = false;
    private static final String LOG_FORMAT = "%1$s\n%2$s";

    private C1496L() {
    }

    /* JADX INFO: renamed from: d */
    public static void m5025d(String str, Object... objArr) {
        log(3, null, str, objArr);
    }

    public static void disableLogging() {
        DISABLED = true;
    }

    /* JADX INFO: renamed from: e */
    public static void m5027e(Throwable th) {
        log(6, th, null, new Object[0]);
    }

    public static void enableLogging() {
        DISABLED = false;
    }

    /* JADX INFO: renamed from: i */
    public static void m5029i(String str, Object... objArr) {
        log(4, null, str, objArr);
    }

    /* JADX INFO: renamed from: w */
    public static void m5030w(String str, Object... objArr) {
        log(5, null, str, objArr);
    }

    /* JADX INFO: renamed from: e */
    public static void m5026e(String str, Object... objArr) {
        log(6, null, str, objArr);
    }

    private static void log(int i, Throwable th, String str, Object... objArr) {
        if (DISABLED) {
            return;
        }
        if (objArr.length > 0) {
            str = String.format(str, objArr);
        }
        if (th != null) {
            if (str == null) {
                str = th.getMessage();
            }
            str = String.format(LOG_FORMAT, str, Log.getStackTraceString(th));
        }
        Log.println(i, ImageLoader.TAG, str);
    }

    /* JADX INFO: renamed from: e */
    public static void m5028e(Throwable th, String str, Object... objArr) {
        log(6, th, str, objArr);
    }
}
