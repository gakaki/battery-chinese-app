package com.scwang.smartrefresh.header.waterdrop;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import com.scwang.smartrefresh.layout.util.DensityUtil;

/* JADX INFO: loaded from: classes2.dex */
public class WaterDropView extends View {
    private static final int BACK_ANIM_DURATION = 180;
    private static int STROKE_WIDTH = 2;
    private Circle bottomCircle;
    private float mMaxCircleRadius;
    private float mMinCircleRaidus;
    private Paint mPaint;
    private Path mPath;
    private Circle topCircle;

    public void updateComleteState(int i, int i2) {
    }

    public WaterDropView(Context context) {
        super(context);
        initView(context, null);
    }

    public WaterDropView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        initView(context, attributeSet);
    }

    public WaterDropView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        initView(context, attributeSet);
    }

    private void initView(Context context, AttributeSet attributeSet) {
        this.topCircle = new Circle();
        this.bottomCircle = new Circle();
        this.mPath = new Path();
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setColor(-7829368);
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.FILL_AND_STROKE);
        Paint paint2 = this.mPaint;
        int iDp2px = DensityUtil.dp2px(0.5f);
        STROKE_WIDTH = iDp2px;
        paint2.setStrokeWidth(iDp2px);
        this.mPaint.setShadowLayer(STROKE_WIDTH, 0.0f, 0.0f, -872415232);
        setLayerType(1, null);
        int i = STROKE_WIDTH * 4;
        setPadding(i, i, i, i);
        this.mPaint.setColor(-7829368);
        float fDp2px = DensityUtil.dp2px(20.0f);
        this.mMaxCircleRadius = fDp2px;
        this.mMinCircleRaidus = fDp2px / 5.0f;
        this.topCircle.radius = fDp2px;
        this.bottomCircle.radius = this.mMaxCircleRadius;
        this.topCircle.x = STROKE_WIDTH + this.mMaxCircleRadius;
        this.topCircle.y = STROKE_WIDTH + this.mMaxCircleRadius;
        this.bottomCircle.x = STROKE_WIDTH + this.mMaxCircleRadius;
        this.bottomCircle.y = STROKE_WIDTH + this.mMaxCircleRadius;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(((int) ((this.mMaxCircleRadius + STROKE_WIDTH) * 2.0f)) + getPaddingLeft() + getPaddingRight(), resolveSize(((int) Math.ceil(this.bottomCircle.y + this.bottomCircle.radius + (STROKE_WIDTH * 2))) + getPaddingTop() + getPaddingBottom(), i2));
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        updateComleteState(getHeight());
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int paddingTop = getPaddingTop();
        int paddingLeft = getPaddingLeft();
        int paddingBottom = getPaddingBottom();
        int height = getHeight();
        canvas.save();
        float f = height;
        float f2 = paddingTop;
        float f3 = paddingBottom;
        if (f <= (this.topCircle.radius * 2.0f) + f2 + f3) {
            canvas.translate(paddingLeft, (f - (this.topCircle.radius * 2.0f)) - f3);
            canvas.drawCircle(this.topCircle.x, this.topCircle.y, this.topCircle.radius, this.mPaint);
        } else {
            canvas.translate(paddingLeft, f2);
            makeBezierPath();
            canvas.drawPath(this.mPath, this.mPaint);
        }
        canvas.restore();
    }

    private void makeBezierPath() {
        this.mPath.reset();
        this.mPath.addCircle(this.topCircle.x, this.topCircle.y, this.topCircle.radius, Path.Direction.CCW);
        if (this.bottomCircle.y > this.topCircle.y + DensityUtil.dp2px(1.0f)) {
            this.mPath.addCircle(this.bottomCircle.x, this.bottomCircle.y, this.bottomCircle.radius, Path.Direction.CCW);
            double angle = getAngle();
            float fCos = (float) (((double) this.topCircle.x) - (((double) this.topCircle.radius) * Math.cos(angle)));
            float fSin = (float) (((double) this.topCircle.y) + (((double) this.topCircle.radius) * Math.sin(angle)));
            float fCos2 = (float) (((double) this.topCircle.x) + (((double) this.topCircle.radius) * Math.cos(angle)));
            float fCos3 = (float) (((double) this.bottomCircle.x) - (((double) this.bottomCircle.radius) * Math.cos(angle)));
            float fSin2 = (float) (((double) this.bottomCircle.y) + (((double) this.bottomCircle.radius) * Math.sin(angle)));
            float fCos4 = (float) (((double) this.bottomCircle.x) + (((double) this.bottomCircle.radius) * Math.cos(angle)));
            this.mPath.moveTo(this.topCircle.x, this.topCircle.y);
            this.mPath.lineTo(fCos, fSin);
            this.mPath.quadTo(this.bottomCircle.x - this.bottomCircle.radius, (this.bottomCircle.y + this.topCircle.y) / 2.0f, fCos3, fSin2);
            this.mPath.lineTo(fCos4, fSin2);
            this.mPath.quadTo(this.bottomCircle.x + this.bottomCircle.radius, (this.bottomCircle.y + fSin) / 2.0f, fCos2, fSin);
        }
        this.mPath.close();
    }

    private double getAngle() {
        if (this.bottomCircle.radius > this.topCircle.radius) {
            throw new IllegalStateException("bottomCircle's radius must be less than the topCircle's");
        }
        return Math.asin((this.topCircle.radius - this.bottomCircle.radius) / (this.bottomCircle.y - this.topCircle.y));
    }

    public Animator createAnimator() {
        ValueAnimator duration = ValueAnimator.ofFloat(1.0f, 0.001f).setDuration(180L);
        duration.setInterpolator(new DecelerateInterpolator());
        duration.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.scwang.smartrefresh.header.waterdrop.WaterDropView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                WaterDropView.this.updateComleteState(((Float) valueAnimator.getAnimatedValue()).floatValue());
                WaterDropView.this.postInvalidate();
            }
        });
        return duration;
    }

    public void updateComleteState(float f) {
        float f2 = this.mMaxCircleRadius;
        float f3 = (float) (((double) f2) - ((((double) f) * 0.25d) * ((double) f2)));
        float f4 = ((this.mMinCircleRaidus - f2) * f) + f2;
        float f5 = f * 4.0f * f2;
        this.topCircle.radius = f3;
        this.bottomCircle.radius = f4;
        this.bottomCircle.y = this.topCircle.y + f5;
    }

    public void updateComleteState(int i) {
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        float f = this.mMaxCircleRadius;
        if (i < (2.0f * f) + paddingTop + paddingBottom) {
            this.topCircle.radius = f;
            this.bottomCircle.radius = this.mMaxCircleRadius;
            this.bottomCircle.y = this.topCircle.y;
            return;
        }
        float fPow = (float) (((double) (f - this.mMinCircleRaidus)) * (1.0d - Math.pow(100.0d, (-Math.max(0.0f, r4 - r3)) / DensityUtil.dp2px(200.0f))));
        this.topCircle.radius = this.mMaxCircleRadius - (fPow / 4.0f);
        this.bottomCircle.radius = this.mMaxCircleRadius - fPow;
        int i2 = (i - paddingTop) - paddingBottom;
        Circle circle = this.bottomCircle;
        circle.y = i2 - circle.radius;
    }

    public Circle getTopCircle() {
        return this.topCircle;
    }

    public Circle getBottomCircle() {
        return this.bottomCircle;
    }

    public void setIndicatorColor(int i) {
        this.mPaint.setColor(i);
    }

    public int getIndicatorColor() {
        return this.mPaint.getColor();
    }
}
