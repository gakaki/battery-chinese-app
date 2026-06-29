package io.dcloud.feature.gallery.imageedit.p046c.p047f;

import android.animation.ValueAnimator;
import android.view.animation.AccelerateDecelerateInterpolator;
import io.dcloud.feature.gallery.imageedit.p046c.p050i.C2133a;
import io.dcloud.feature.gallery.imageedit.p046c.p050i.C2134b;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.f.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2127a extends ValueAnimator {

    /* JADX INFO: renamed from: a */
    private boolean f5690a = false;

    /* JADX INFO: renamed from: b */
    private C2134b f5691b;

    public C2127a() {
        setInterpolator(new AccelerateDecelerateInterpolator());
    }

    /* JADX INFO: renamed from: a */
    public void m6003a(C2133a c2133a, C2133a c2133a2) {
        setObjectValues(c2133a, c2133a2);
        this.f5690a = C2133a.m6033a(c2133a, c2133a2);
    }

    /* JADX INFO: renamed from: a */
    public boolean m6004a() {
        return this.f5690a;
    }

    @Override // android.animation.ValueAnimator
    public void setObjectValues(Object... objArr) {
        super.setObjectValues(objArr);
        if (this.f5691b == null) {
            this.f5691b = new C2134b();
        }
        setEvaluator(this.f5691b);
    }
}
