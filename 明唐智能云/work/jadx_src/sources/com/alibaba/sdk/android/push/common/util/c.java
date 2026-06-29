package com.alibaba.sdk.android.push.common.util;

import android.content.Context;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;

/* JADX INFO: loaded from: classes.dex */
public class c {
    protected static final String a;
    private static AmsLogger b;

    static {
        String name = c.class.getName();
        a = name;
        b = AmsLogger.getLogger(name);
    }

    public static boolean a(Context context) {
        return AppInfoUtil.isMainProcess(context);
    }
}
