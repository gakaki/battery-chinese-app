package io.dcloud.feature.gallery.imageedit.p046c.p050i;

import android.animation.TypeEvaluator;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.i.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2134b implements TypeEvaluator<C2133a> {

    /* JADX INFO: renamed from: a */
    private C2133a f5731a;

    @Override // android.animation.TypeEvaluator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public C2133a evaluate(float f, C2133a c2133a, C2133a c2133a2) {
        float f2 = c2133a.f5727a;
        float f3 = f2 + ((c2133a2.f5727a - f2) * f);
        float f4 = c2133a.f5728b;
        float f5 = f4 + ((c2133a2.f5728b - f4) * f);
        float f6 = c2133a.f5729c;
        float f7 = f6 + ((c2133a2.f5729c - f6) * f);
        float f8 = c2133a.f5730d;
        float f9 = f8 + (f * (c2133a2.f5730d - f8));
        C2133a c2133a3 = this.f5731a;
        if (c2133a3 == null) {
            this.f5731a = new C2133a(f3, f5, f7, f9);
        } else {
            c2133a3.m6034a(f3, f5, f7, f9);
        }
        return this.f5731a;
    }
}
