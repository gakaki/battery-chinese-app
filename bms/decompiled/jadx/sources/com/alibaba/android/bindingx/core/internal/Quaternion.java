package com.alibaba.android.bindingx.core.internal;

import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: loaded from: classes.dex */
class Quaternion {

    /* JADX INFO: renamed from: w */
    double f42w;

    /* JADX INFO: renamed from: x */
    double f43x;

    /* JADX INFO: renamed from: y */
    double f44y;

    /* JADX INFO: renamed from: z */
    double f45z;

    Quaternion() {
    }

    Quaternion(double d, double d2, double d3, double d4) {
        this.f43x = d;
        this.f44y = d2;
        this.f45z = d3;
        this.f42w = d4;
    }

    Quaternion multiply(Quaternion quaternion) {
        return multiplyQuaternions(this, quaternion);
    }

    Quaternion multiplyQuaternions(Quaternion quaternion, Quaternion quaternion2) {
        double d = quaternion.f43x;
        double d2 = quaternion.f44y;
        double d3 = quaternion.f45z;
        double d4 = quaternion.f42w;
        double d5 = quaternion2.f43x;
        double d6 = quaternion2.f44y;
        double d7 = quaternion2.f45z;
        double d8 = quaternion2.f42w;
        this.f43x = (((d * d8) + (d4 * d5)) + (d2 * d7)) - (d3 * d6);
        this.f44y = (((d2 * d8) + (d4 * d6)) + (d3 * d5)) - (d * d7);
        this.f45z = (((d3 * d8) + (d4 * d7)) + (d * d6)) - (d2 * d5);
        this.f42w = (((d4 * d8) - (d * d5)) - (d2 * d6)) - (d3 * d7);
        return this;
    }

    Quaternion setFromAxisAngle(Vector3 vector3, double d) {
        double d2 = d / 2.0d;
        double dSin = Math.sin(d2);
        this.f43x = vector3.f50x * dSin;
        this.f44y = vector3.f51y * dSin;
        this.f45z = vector3.f52z * dSin;
        this.f42w = Math.cos(d2);
        return this;
    }

    Quaternion setFromEuler(Euler euler) {
        double d;
        double d2;
        double d3;
        double d4;
        double d5;
        double d6;
        double d7;
        double d8;
        double d9;
        double d10;
        if (euler == null || !euler.isEuler) {
            return null;
        }
        double dCos = Math.cos(euler.f35x / 2.0d);
        double dCos2 = Math.cos(euler.f36y / 2.0d);
        double dCos3 = Math.cos(euler.f37z / 2.0d);
        double dSin = Math.sin(euler.f35x / 2.0d);
        double dSin2 = Math.sin(euler.f36y / 2.0d);
        double dSin3 = Math.sin(euler.f37z / 2.0d);
        String str = euler.order;
        if (!"XYZ".equals(str)) {
            d = dSin;
            if ("YXZ".equals(str)) {
                double d11 = d * dCos2;
                double d12 = dCos * dSin2;
                this.f43x = (d11 * dCos3) + (d12 * dSin3);
                d8 = (d12 * dCos3) - (d11 * dSin3);
            } else if ("ZXY".equals(str)) {
                double d13 = d * dCos2;
                double d14 = dCos * dSin2;
                this.f43x = (d13 * dCos3) - (d14 * dSin3);
                d9 = (d14 * dCos3) + (d13 * dSin3);
            } else {
                if (!"ZYX".equals(str)) {
                    if ("YZX".equals(str)) {
                        double d15 = d * dCos2;
                        double d16 = dCos * dSin2;
                        this.f43x = (d15 * dCos3) + (d16 * dSin3);
                        this.f44y = (d16 * dCos3) + (d15 * dSin3);
                        d5 = dCos * dCos2;
                        d6 = d * dSin2;
                        d7 = (d5 * dSin3) - (d6 * dCos3);
                        this.f45z = d7;
                        d10 = (d5 * dCos3) - (d6 * dSin3);
                        this.f42w = d10;
                        return this;
                    }
                    if ("XZY".equals(str)) {
                        double d17 = d * dCos2;
                        double d18 = dCos * dSin2;
                        this.f43x = (d17 * dCos3) - (d18 * dSin3);
                        this.f44y = (d18 * dCos3) - (d17 * dSin3);
                        d2 = dCos * dCos2;
                        d3 = d * dSin2;
                        d4 = (d2 * dSin3) + (d3 * dCos3);
                        this.f45z = d4;
                        d10 = (d2 * dCos3) + (d3 * dSin3);
                        this.f42w = d10;
                    }
                    return this;
                }
                double d19 = d * dCos2;
                double d20 = dCos * dSin2;
                this.f43x = (d19 * dCos3) - (d20 * dSin3);
                d8 = (d20 * dCos3) + (d19 * dSin3);
            }
            this.f44y = d8;
            d2 = dCos * dCos2;
            d3 = d * dSin2;
            d4 = (d2 * dSin3) - (d3 * dCos3);
            this.f45z = d4;
            d10 = (d2 * dCos3) + (d3 * dSin3);
            this.f42w = d10;
            return this;
        }
        double d21 = dSin * dCos2;
        double d22 = dCos * dSin2;
        d = dSin;
        this.f43x = (d21 * dCos3) + (d22 * dSin3);
        d9 = (d22 * dCos3) - (d21 * dSin3);
        this.f44y = d9;
        d5 = dCos * dCos2;
        d6 = d * dSin2;
        d7 = (d5 * dSin3) + (d6 * dCos3);
        this.f45z = d7;
        d10 = (d5 * dCos3) - (d6 * dSin3);
        this.f42w = d10;
        return this;
    }

    public String toString() {
        return "Quaternion{x=" + this.f43x + ", y=" + this.f44y + ", z=" + this.f45z + ", w=" + this.f42w + Operators.BLOCK_END;
    }
}
