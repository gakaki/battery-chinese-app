package io.dcloud.feature.gallery.imageedit.p046c.p051j;

import android.graphics.Matrix;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.j.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2138d {

    /* JADX INFO: renamed from: a */
    private static final Matrix f5743a = new Matrix();

    /* JADX INFO: renamed from: b */
    private View f5744b;

    /* JADX INFO: renamed from: c */
    private float f5745c;

    /* JADX INFO: renamed from: d */
    private float f5746d;

    public C2138d(View view) {
        this.f5744b = view;
    }

    /* JADX INFO: renamed from: a */
    public boolean m6047a(View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f5745c = motionEvent.getX();
            this.f5746d = motionEvent.getY();
            Matrix matrix = f5743a;
            matrix.reset();
            matrix.setRotate(view.getRotation());
            return true;
        }
        if (actionMasked != 2) {
            return false;
        }
        float[] fArr = {motionEvent.getX() - this.f5745c, motionEvent.getY() - this.f5746d};
        f5743a.mapPoints(fArr);
        view.setTranslationX(this.f5744b.getTranslationX() + fArr[0]);
        view.setTranslationY(this.f5744b.getTranslationY() + fArr[1]);
        return true;
    }
}
