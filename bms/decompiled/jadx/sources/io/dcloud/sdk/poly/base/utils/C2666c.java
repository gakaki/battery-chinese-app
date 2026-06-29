package io.dcloud.sdk.poly.base.utils;

import android.content.Context;
import android.os.Build;

/* JADX INFO: renamed from: io.dcloud.sdk.poly.base.utils.c */
/* JADX INFO: loaded from: classes.dex */
public class C2666c {
    /* JADX INFO: renamed from: a */
    public static boolean m7490a(Context context) {
        int i = Build.VERSION.SDK_INT;
        return (i >= 29 && context.getApplicationInfo().targetSdkVersion >= 29) || i >= 30;
    }
}
