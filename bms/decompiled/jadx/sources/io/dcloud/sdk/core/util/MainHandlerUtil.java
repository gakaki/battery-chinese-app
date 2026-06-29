package io.dcloud.sdk.core.util;

import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public class MainHandlerUtil {

    /* JADX INFO: renamed from: a */
    private static volatile Handler f7161a = new Handler(Looper.getMainLooper());

    public static Handler getMainHandler() {
        if (f7161a == null) {
            synchronized (MainHandlerUtil.class) {
                if (f7161a == null) {
                    f7161a = new Handler(Looper.getMainLooper());
                }
            }
        }
        return f7161a;
    }
}
