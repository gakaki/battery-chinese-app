package com.xiaomi.push;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes2.dex */
public class hi {
    public static boolean a(Context context) {
        return !com.xiaomi.push.service.ca.f1425a.isEmpty() && bj.e(context) && j.m744b(context);
    }

    public static boolean a(Context context, int i) {
        if (context != null && i > 0) {
            String strM888a = com.xiaomi.push.service.u.m888a(context);
            if (!TextUtils.isEmpty(strM888a)) {
                for (int i2 = 1; i2 <= i; i2++) {
                    if (g.a(10) == w.a(strM888a.substring(strM888a.length() - 1, strM888a.length()), -1)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }
}
