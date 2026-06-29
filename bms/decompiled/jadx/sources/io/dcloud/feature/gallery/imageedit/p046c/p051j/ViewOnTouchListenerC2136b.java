package io.dcloud.feature.gallery.imageedit.p046c.p051j;

import android.graphics.Matrix;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.gallery.imageedit.view.IMGStickerView;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.j.b */
/* JADX INFO: loaded from: classes2.dex */
public class ViewOnTouchListenerC2136b implements View.OnTouchListener {

    /* JADX INFO: renamed from: a */
    private View f5732a;

    /* JADX INFO: renamed from: b */
    private IMGStickerView f5733b;

    /* JADX INFO: renamed from: c */
    private float f5734c;

    /* JADX INFO: renamed from: d */
    private float f5735d;

    /* JADX INFO: renamed from: e */
    private double f5736e;

    /* JADX INFO: renamed from: f */
    private double f5737f;

    /* JADX INFO: renamed from: g */
    private Matrix f5738g = new Matrix();

    public ViewOnTouchListenerC2136b(IMGStickerView iMGStickerView, View view) {
        this.f5732a = view;
        this.f5733b = iMGStickerView;
        view.setOnTouchListener(this);
    }

    /* JADX INFO: renamed from: a */
    private static double m6037a(float f, float f2) {
        return Math.toDegrees(Math.atan2(f, f2));
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            this.f5735d = 0.0f;
            this.f5734c = 0.0f;
            float x2 = (this.f5732a.getX() + x) - this.f5733b.getPivotX();
            float y2 = (this.f5732a.getY() + y) - this.f5733b.getPivotY();
            Log.d("IMGStickerAdjustHelper", StringUtil.format("X=%f,Y=%f", Float.valueOf(x2), Float.valueOf(y2)));
            this.f5736e = m6038a(0.0f, 0.0f, x2, y2);
            this.f5737f = m6037a(y2, x2);
            this.f5738g.setTranslate(x2 - x, y2 - y);
            Log.d("IMGStickerAdjustHelper", StringUtil.format("degrees=%f", Double.valueOf(m6037a(y2, x2))));
            this.f5738g.postRotate((float) (-m6037a(y2, x2)), this.f5734c, this.f5735d);
            return true;
        }
        if (action != 2) {
            return false;
        }
        float[] fArr = {motionEvent.getX(), motionEvent.getY()};
        float x3 = (this.f5732a.getX() + fArr[0]) - this.f5733b.getPivotX();
        float y3 = (this.f5732a.getY() + fArr[1]) - this.f5733b.getPivotY();
        Log.d("IMGStickerAdjustHelper", StringUtil.format("X=%f,Y=%f", Float.valueOf(x3), Float.valueOf(y3)));
        double dM6038a = m6038a(0.0f, 0.0f, x3, y3);
        double dM6037a = m6037a(y3, x3);
        this.f5733b.mo6002a((float) (dM6038a / this.f5736e));
        Log.d("IMGStickerAdjustHelper", "    D   = " + (dM6037a - this.f5737f));
        IMGStickerView iMGStickerView = this.f5733b;
        double rotation = (double) iMGStickerView.getRotation();
        Double.isNaN(rotation);
        iMGStickerView.setRotation((float) ((rotation + dM6037a) - this.f5737f));
        this.f5736e = dM6038a;
        return true;
    }

    /* JADX INFO: renamed from: a */
    private static double m6038a(float f, float f2, float f3, float f4) {
        float f5 = f - f3;
        float f6 = f2 - f4;
        return Math.sqrt((f5 * f5) + (f6 * f6));
    }
}
