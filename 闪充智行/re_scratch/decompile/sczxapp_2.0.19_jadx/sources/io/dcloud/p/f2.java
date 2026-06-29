package io.dcloud.p;

import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class f2 {
    public float a;
    public float b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f747c;
    public float d;

    public f2(float f, float f2, float f3, float f4) {
        this.a = f;
        this.b = f2;
        this.f747c = f3;
        this.d = f4;
    }

    public void a(float f, float f2, float f3, float f4) {
        this.a = f;
        this.b = f2;
        this.f747c = f3;
        this.d = f4;
    }

    public String toString() {
        return "IMGHoming{x=" + this.a + ", y=" + this.b + ", scale=" + this.f747c + ", rotate=" + this.d + Operators.BLOCK_END;
    }

    public void a(f2 f2Var) {
        this.f747c *= f2Var.f747c;
        this.a -= f2Var.a;
        this.b -= f2Var.b;
    }

    public static boolean a(f2 f2Var, f2 f2Var2) {
        return Float.compare(f2Var.d, f2Var2.d) != 0;
    }
}
