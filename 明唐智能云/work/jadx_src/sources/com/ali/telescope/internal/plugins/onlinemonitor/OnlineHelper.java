package com.ali.telescope.internal.plugins.onlinemonitor;

import com.ali.telescope.util.b;

/* JADX INFO: loaded from: classes.dex */
public class OnlineHelper {
    public static byte[] getDimension(String str) {
        if (str == null) {
            str = "";
        }
        return b.a(b.a(str.getBytes().length), str.getBytes());
    }

    public static byte[] getMeasure(Double d) {
        if (d == null) {
            d = Double.valueOf(0.0d);
        }
        return b.a(d.doubleValue());
    }
}
