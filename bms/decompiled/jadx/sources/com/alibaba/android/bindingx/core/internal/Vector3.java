package com.alibaba.android.bindingx.core.internal;

/* JADX INFO: loaded from: classes.dex */
class Vector3 {

    /* JADX INFO: renamed from: x */
    double f50x;

    /* JADX INFO: renamed from: y */
    double f51y;

    /* JADX INFO: renamed from: z */
    double f52z;

    Vector3(double d, double d2, double d3) {
        this.f50x = d;
        this.f51y = d2;
        this.f52z = d3;
    }

    Vector3 applyQuaternion(Quaternion quaternion) {
        double d = this.f50x;
        double d2 = this.f51y;
        double d3 = this.f52z;
        double d4 = quaternion.f43x;
        double d5 = quaternion.f44y;
        double d6 = quaternion.f45z;
        double d7 = quaternion.f42w;
        double d8 = ((d7 * d) + (d5 * d3)) - (d6 * d2);
        double d9 = ((d7 * d2) + (d6 * d)) - (d4 * d3);
        double d10 = ((d7 * d3) + (d4 * d2)) - (d5 * d);
        double d11 = -d4;
        double d12 = ((d * d11) - (d2 * d5)) - (d3 * d6);
        double d13 = -d6;
        double d14 = -d5;
        this.f50x = (((d8 * d7) + (d12 * d11)) + (d9 * d13)) - (d10 * d14);
        this.f51y = (((d9 * d7) + (d12 * d14)) + (d10 * d11)) - (d8 * d13);
        this.f52z = (((d10 * d7) + (d12 * d13)) + (d8 * d14)) - (d9 * d11);
        return this;
    }

    void set(double d, double d2, double d3) {
        this.f50x = d;
        this.f51y = d2;
        this.f52z = d3;
    }
}
