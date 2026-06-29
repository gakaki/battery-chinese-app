package com.xiaomi.push;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
class az {
    static int a;

    public static au a(Context context) {
        if (m.m767a()) {
            a = 1;
            return new ay(context);
        }
        if (as.a(context)) {
            a = 2;
            return new as(context);
        }
        if (bb.a(context)) {
            a = 4;
            return new bb(context);
        }
        if (bf.a(context)) {
            a = 5;
            return new bf(context);
        }
        if (ax.a(context)) {
            a = 3;
            return new av(context);
        }
        a = 0;
        return new be();
    }
}
