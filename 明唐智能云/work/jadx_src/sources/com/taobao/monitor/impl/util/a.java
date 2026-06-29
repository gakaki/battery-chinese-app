package com.taobao.monitor.impl.util;

import android.app.Activity;

/* JADX INFO: compiled from: ActivityUtils.java */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    public static String a(Activity activity) {
        return activity == null ? "" : activity.getClass().getName();
    }

    public static String b(Activity activity) {
        return activity == null ? "" : activity.getClass().getSimpleName();
    }
}
