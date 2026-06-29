package com.zyao89.view.zloading.clock;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import androidx.core.view.ViewCompat;
import com.zyao89.view.zloading.ZLoadingBuilder;

/* JADX INFO: loaded from: classes2.dex */
public class CircleBuilder extends ZLoadingBuilder {
    private static final float DEFAULT_ANGLE = -90.0f;
    private float mEndAngle;
    private RectF mInnerCircleRectF;
    private boolean mIsFirstState = true;
    private Paint mPaint;
    private float mStartAngle;

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareEnd() {
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareStart(ValueAnimator valueAnimator) {
    }

    private void initValues(Context context) {
        float allSize = getAllSize() - dip2px(context, 3.0f);
        this.mInnerCircleRectF = new RectF();
        this.mStartAngle = DEFAULT_ANGLE;
        this.mEndAngle = DEFAULT_ANGLE;
        float viewCenterX = getViewCenterX();
        float viewCenterY = getViewCenterY();
        this.mInnerCircleRectF.set(viewCenterX - allSize, viewCenterY - allSize, viewCenterX + allSize, viewCenterY + allSize);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void initParams(Context context) {
        Paint paint = new Paint(1);
        this.mPaint = paint;
        paint.setColor(ViewCompat.MEASURED_STATE_MASK);
        initValues(context);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void onDraw(Canvas canvas) {
        canvas.save();
        RectF rectF = this.mInnerCircleRectF;
        float f = this.mStartAngle;
        canvas.drawArc(rectF, f, this.mEndAngle - f, true, this.mPaint);
        canvas.restore();
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void setAlpha(int i) {
        this.mPaint.setAlpha(i);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void computeUpdateValue(ValueAnimator valueAnimator, float f) {
        if (this.mIsFirstState) {
            this.mEndAngle = (f * 360.0f) + DEFAULT_ANGLE;
        } else {
            this.mStartAngle = (f * 360.0f) + DEFAULT_ANGLE;
        }
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void setColorFilter(ColorFilter colorFilter) {
        this.mPaint.setColorFilter(colorFilter);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        this.mStartAngle = DEFAULT_ANGLE;
        this.mEndAngle = DEFAULT_ANGLE;
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        this.mStartAngle = DEFAULT_ANGLE;
        this.mEndAngle = DEFAULT_ANGLE;
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
        this.mStartAngle = DEFAULT_ANGLE;
        this.mEndAngle = DEFAULT_ANGLE;
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
        boolean z = !this.mIsFirstState;
        this.mIsFirstState = z;
        if (z) {
            this.mStartAngle = DEFAULT_ANGLE;
            this.mEndAngle = DEFAULT_ANGLE;
        } else {
            this.mStartAngle = DEFAULT_ANGLE;
            this.mEndAngle = 270.0f;
        }
    }

    protected Paint getPaint() {
        return this.mPaint;
    }
}
