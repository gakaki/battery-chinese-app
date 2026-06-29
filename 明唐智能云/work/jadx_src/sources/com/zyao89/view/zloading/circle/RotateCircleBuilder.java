package com.zyao89.view.zloading.circle;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import androidx.core.view.ViewCompat;
import com.zyao89.view.zloading.ZLoadingBuilder;

/* JADX INFO: loaded from: classes2.dex */
public class RotateCircleBuilder extends ZLoadingBuilder {
    private static final int CIRCLE_NUM = 10;
    private float mDefaultAngle;
    private Paint mFullPaint;
    private float mInterRadius;
    private float mOuterRadius;

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareEnd() {
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareStart(ValueAnimator valueAnimator) {
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void initParams(Context context) {
        this.mOuterRadius = getAllSize();
        initPaint();
        this.mInterRadius = dip2px(context, 2.0f);
    }

    private void initPaint() {
        Paint paint = new Paint(1);
        this.mFullPaint = paint;
        paint.setStyle(Paint.Style.FILL);
        this.mFullPaint.setColor(ViewCompat.MEASURED_STATE_MASK);
        this.mFullPaint.setDither(true);
        this.mFullPaint.setFilterBitmap(true);
        this.mFullPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mFullPaint.setStrokeJoin(Paint.Join.ROUND);
    }

    private void drawCircles(Canvas canvas) {
        for (int i = 0; i < 10; i++) {
            int i2 = (int) ((36 * i) + this.mDefaultAngle);
            float viewCenterX = getViewCenterX() + (this.mOuterRadius * cos(i2));
            float viewCenterY = getViewCenterY() + (this.mOuterRadius * sin(i2));
            this.mFullPaint.setAlpha(25 * i);
            canvas.drawCircle(viewCenterX, viewCenterY, i + this.mInterRadius, this.mFullPaint);
        }
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void onDraw(Canvas canvas) {
        drawCircles(canvas);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void setAlpha(int i) {
        this.mFullPaint.setAlpha(i);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void computeUpdateValue(ValueAnimator valueAnimator, float f) {
        this.mDefaultAngle = f * 360.0f;
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void setColorFilter(ColorFilter colorFilter) {
        this.mFullPaint.setColorFilter(colorFilter);
    }

    protected final float cos(int i) {
        return (float) Math.cos((((double) i) * 3.141592653589793d) / 180.0d);
    }

    protected final float sin(int i) {
        return (float) Math.sin((((double) i) * 3.141592653589793d) / 180.0d);
    }
}
