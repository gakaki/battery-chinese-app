package com.zyao89.view.zloading.clock;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import androidx.core.view.ViewCompat;

/* JADX INFO: loaded from: classes2.dex */
public class ClockBuilder extends CircleBuilder {
    private RectF mBottomBtnRectF;
    private RectF mBtnRectF;
    private float mCircleSpace;
    private Paint mFillPaint;
    private float mOuterRadius;
    private Paint mStrokePaint;

    @Override // com.zyao89.view.zloading.clock.CircleBuilder, com.zyao89.view.zloading.ZLoadingBuilder
    protected void initParams(Context context) {
        super.initParams(context);
        initOptions(context);
        createStrokePaint();
        createFillPaint();
    }

    private void initOptions(Context context) {
        float allSize = getAllSize();
        this.mCircleSpace = 4.0f;
        this.mOuterRadius = allSize - 4.0f;
        float fDip2px = dip2px(context, 8.0f);
        float fDip2px2 = dip2px(context, 3.0f);
        float fDip2px3 = dip2px(context, 3.0f);
        float fDip2px4 = dip2px(context, 2.0f);
        float f = fDip2px / 2.0f;
        this.mBtnRectF = new RectF(getViewCenterX() - f, ((getViewCenterY() - allSize) - fDip2px4) - fDip2px2, getViewCenterX() + f, (getViewCenterY() - allSize) - fDip2px4);
        float f2 = fDip2px3 / 2.0f;
        this.mBottomBtnRectF = new RectF(getViewCenterX() - f2, (getViewCenterY() - allSize) - fDip2px4, getViewCenterX() + f2, getViewCenterY() - allSize);
    }

    private void createStrokePaint() {
        Paint paint = new Paint(1);
        this.mStrokePaint = paint;
        paint.setStyle(Paint.Style.STROKE);
        this.mStrokePaint.setStrokeWidth(this.mCircleSpace);
        this.mStrokePaint.setColor(ViewCompat.MEASURED_STATE_MASK);
    }

    private void createFillPaint() {
        Paint paint = new Paint(1);
        this.mFillPaint = paint;
        paint.setStyle(Paint.Style.FILL_AND_STROKE);
        this.mFillPaint.setColor(ViewCompat.MEASURED_STATE_MASK);
    }

    @Override // com.zyao89.view.zloading.clock.CircleBuilder, com.zyao89.view.zloading.ZLoadingBuilder
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawCircle(getViewCenterX(), getViewCenterY(), this.mOuterRadius, this.mStrokePaint);
        canvas.drawRect(this.mBtnRectF, this.mFillPaint);
        canvas.drawRect(this.mBottomBtnRectF, this.mFillPaint);
        canvas.save();
        canvas.rotate(45.0f, getViewCenterX(), getViewCenterY());
        canvas.drawRect(this.mBottomBtnRectF, this.mFillPaint);
        canvas.restore();
        canvas.translate(0.0f, 20.0f);
    }

    @Override // com.zyao89.view.zloading.clock.CircleBuilder, com.zyao89.view.zloading.ZLoadingBuilder
    protected void setAlpha(int i) {
        super.setAlpha(i);
        this.mStrokePaint.setAlpha(i);
        this.mFillPaint.setAlpha(i);
    }

    @Override // com.zyao89.view.zloading.clock.CircleBuilder, com.zyao89.view.zloading.ZLoadingBuilder
    protected void setColorFilter(ColorFilter colorFilter) {
        super.setColorFilter(colorFilter);
        this.mStrokePaint.setColorFilter(colorFilter);
        this.mFillPaint.setColorFilter(colorFilter);
    }
}
