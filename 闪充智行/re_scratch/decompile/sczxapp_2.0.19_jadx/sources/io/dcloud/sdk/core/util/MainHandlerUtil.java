package io.dcloud.sdk.core.util;

import android.os.Handler;
import android.os.Looper;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class MainHandlerUtil {
    private static volatile Handler a = new Handler(Looper.getMainLooper());

    public static Handler getMainHandler() {
        if (a == null) {
            synchronized (MainHandlerUtil.class) {
                if (a == null) {
                    a = new Handler(Looper.getMainLooper());
                }
            }
        }
        return a;
    }
}
