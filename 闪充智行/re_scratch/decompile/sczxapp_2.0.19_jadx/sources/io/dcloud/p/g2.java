package io.dcloud.p;

import android.animation.ValueAnimator;
import android.view.animation.AccelerateDecelerateInterpolator;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class g2 extends ValueAnimator {
    private boolean a = false;
    private h2 b;

    public g2() {
        setInterpolator(new AccelerateDecelerateInterpolator());
    }

    public void a(f2 f2Var, f2 f2Var2) {
        setObjectValues(f2Var, f2Var2);
        this.a = f2.a(f2Var, f2Var2);
    }

    @Override // android.animation.ValueAnimator
    public void setObjectValues(Object... objArr) {
        super.setObjectValues(objArr);
        if (this.b == null) {
            this.b = new h2();
        }
        setEvaluator(this.b);
    }

    public boolean a() {
        return this.a;
    }
}
