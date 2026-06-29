package com.dcloud.android.p019v4.view;

import android.view.View;
import android.view.animation.Interpolator;

/* JADX INFO: loaded from: classes.dex */
class ViewPropertyAnimatorCompatJellybeanMr2 {
    ViewPropertyAnimatorCompatJellybeanMr2() {
    }

    public static Interpolator getInterpolator(View view) {
        return (Interpolator) view.animate().getInterpolator();
    }
}
