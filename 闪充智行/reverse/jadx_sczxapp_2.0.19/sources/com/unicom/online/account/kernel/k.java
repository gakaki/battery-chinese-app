package com.unicom.online.account.kernel;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public final class k {
    private static boolean a = false;

    public static boolean a(Context context) {
        if (a) {
            return true;
        }
        Long lB = l.b(context, "success_limit_time");
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (lB == null) {
            l.a(context, "success_limit_time", Long.valueOf(jCurrentTimeMillis));
            return true;
        }
        if (jCurrentTimeMillis - lB.longValue() > 600000) {
            l.a(context, "success_limit_time", Long.valueOf(jCurrentTimeMillis));
            l.a(context, "success_limit_count", (Long) 0L);
            return true;
        }
        Long lB2 = l.b(context, "success_limit_count");
        if (lB2 != null) {
            return lB2.longValue() <= 50;
        }
        l.a(context, "success_limit_count", (Long) 0L);
        return true;
    }

    public static void b(Context context) {
        Long lB = l.b(context, "success_limit_count");
        l.a(context, "success_limit_count", Long.valueOf(lB == null ? 0L : lB.longValue() + 1));
    }

    public static boolean c(Context context) {
        if (a) {
            return true;
        }
        Long lB = l.b(context, "failed_limit_time");
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (lB == null) {
            l.a(context, "failed_limit_time", Long.valueOf(jCurrentTimeMillis));
            return true;
        }
        if (jCurrentTimeMillis - lB.longValue() > 600000) {
            l.a(context, "failed_limit_time", Long.valueOf(jCurrentTimeMillis));
            l.a(context, "count_limit_count", (Long) 0L);
            return true;
        }
        Long lB2 = l.b(context, "count_limit_count");
        if (lB2 != null) {
            return lB2.longValue() <= 50;
        }
        l.a(context, "count_limit_count", (Long) 0L);
        return true;
    }

    public static void d(Context context) {
        Long lB = l.b(context, "count_limit_count");
        l.a(context, "count_limit_count", Long.valueOf(lB == null ? 0L : lB.longValue() + 1));
    }
}
