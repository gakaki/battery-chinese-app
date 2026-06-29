package io.dcloud.feature.gallery.imageedit.p046c.p050i;

import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.i.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2133a {

    /* JADX INFO: renamed from: a */
    public float f5727a;

    /* JADX INFO: renamed from: b */
    public float f5728b;

    /* JADX INFO: renamed from: c */
    public float f5729c;

    /* JADX INFO: renamed from: d */
    public float f5730d;

    public C2133a(float f, float f2, float f3, float f4) {
        this.f5727a = f;
        this.f5728b = f2;
        this.f5729c = f3;
        this.f5730d = f4;
    }

    /* JADX INFO: renamed from: a */
    public void m6034a(float f, float f2, float f3, float f4) {
        this.f5727a = f;
        this.f5728b = f2;
        this.f5729c = f3;
        this.f5730d = f4;
    }

    public String toString() {
        return "IMGHoming{x=" + this.f5727a + ", y=" + this.f5728b + ", scale=" + this.f5729c + ", rotate=" + this.f5730d + Operators.BLOCK_END;
    }

    /* JADX INFO: renamed from: a */
    public void m6035a(C2133a c2133a) {
        this.f5729c *= c2133a.f5729c;
        this.f5727a -= c2133a.f5727a;
        this.f5728b -= c2133a.f5728b;
    }

    /* JADX INFO: renamed from: a */
    public static boolean m6033a(C2133a c2133a, C2133a c2133a2) {
        return Float.compare(c2133a.f5730d, c2133a2.f5730d) != 0;
    }
}
