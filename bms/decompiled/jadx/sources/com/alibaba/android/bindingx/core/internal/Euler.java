package com.alibaba.android.bindingx.core.internal;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
class Euler {
    private static final String DEFAULT_ORDER = "XYZ";
    String order;
    boolean isEuler = true;

    /* JADX INFO: renamed from: x */
    double f35x = 0.0d;

    /* JADX INFO: renamed from: y */
    double f36y = 0.0d;

    /* JADX INFO: renamed from: z */
    double f37z = 0.0d;

    Euler() {
    }

    void setValue(double d, double d2, double d3, String str) {
        this.f35x = d;
        this.f36y = d2;
        this.f37z = d3;
        if (TextUtils.isEmpty(str)) {
            str = DEFAULT_ORDER;
        }
        this.order = str;
    }
}
