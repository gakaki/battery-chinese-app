package com.autonavi.amap.mapcore;

import android.content.Context;
import com.amap.api.col.p1093sl.C0763ka;

/* JADX INFO: loaded from: classes.dex */
public class MsgProcessor {
    private static C0763ka mDelegate = new C0763ka();

    public static native int nativeInit(Context context);

    public static void nativeInitInfo(Context context, boolean z, String str, String str2, String str3, String[] strArr) {
        mDelegate.m2945a(context, z, str, str2, str3, strArr);
        nativeInit(context);
    }

    public static void nativeMsgProcessor(String str, String str2) {
        mDelegate.m2946a(str, str2);
    }
}
