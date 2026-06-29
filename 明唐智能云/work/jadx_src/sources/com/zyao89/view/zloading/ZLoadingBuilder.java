package com.zyao89.view.zloading;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.drawable.Drawable;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ZLoadingBuilder implements ValueAnimator.AnimatorUpdateListener, Animator.AnimatorListener {
    protected static final long ANIMATION_DURATION = 1333;
    protected static final long ANIMATION_START_DELAY = 333;
    protected static final float DEFAULT_SIZE = 56.0f;
    private float mAllSize;
    private Drawable.Callback mCallback;
    private long mDuration;
    private ValueAnimator mFloatValueAnimator;
    private float mViewHeight;
    private float mViewWidth;

    protected abstract void computeUpdateValue(ValueAnimator valueAnimator, float f);

    protected abstract void initParams(Context context);

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationCancel(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
    }

    protected abstract void onDraw(Canvas canvas);

    protected abstract void prepareEnd();

    protected abstract void prepareStart(ValueAnimator valueAnimator);

    protected abstract void setAlpha(int i);

    protected abstract void setColorFilter(ColorFilter colorFilter);

    void init(Context context) {
        this.mAllSize = dip2px(context, 18.0f);
        this.mViewWidth = dip2px(context, DEFAULT_SIZE);
        this.mViewHeight = dip2px(context, DEFAULT_SIZE);
        this.mDuration = ANIMATION_DURATION;
        initAnimators();
    }

    private void initAnimators() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.mFloatValueAnimator = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setRepeatCount(-1);
        this.mFloatValueAnimator.setDuration(this.mDuration);
        this.mFloatValueAnimator.setStartDelay(ANIMATION_START_DELAY);
        this.mFloatValueAnimator.setInterpolator(new LinearInterpolator());
    }

    void setCallback(Drawable.Callback callback) {
        this.mCallback = callback;
    }

    void draw(Canvas canvas) {
        onDraw(canvas);
    }

    void start() {
        if (this.mFloatValueAnimator.isStarted()) {
            return;
        }
        this.mFloatValueAnimator.addUpdateListener(this);
        this.mFloatValueAnimator.addListener(this);
        this.mFloatValueAnimator.setRepeatCount(-1);
        this.mFloatValueAnimator.setDuration(this.mDuration);
        prepareStart(this.mFloatValueAnimator);
        this.mFloatValueAnimator.start();
    }

    void stop() {
        this.mFloatValueAnimator.removeAllUpdateListeners();
        this.mFloatValueAnimator.removeAllListeners();
        this.mFloatValueAnimator.setRepeatCount(0);
        this.mFloatValueAnimator.setDuration(0L);
        prepareEnd();
        this.mFloatValueAnimator.end();
    }

    boolean isRunning() {
        return this.mFloatValueAnimator.isRunning();
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        computeUpdateValue(valueAnimator, ((Float) valueAnimator.getAnimatedValue()).floatValue());
        invalidateSelf();
    }

    private void invalidateSelf() {
        Drawable.Callback callback = this.mCallback;
        if (callback != null) {
            callback.invalidateDrawable(null);
        }
    }

    protected float getIntrinsicHeight() {
        return this.mViewHeight;
    }

    protected float getIntrinsicWidth() {
        return this.mViewWidth;
    }

    protected final float getViewCenterX() {
        return getIntrinsicWidth() * 0.5f;
    }

    protected final float getViewCenterY() {
        return getIntrinsicHeight() * 0.5f;
    }

    protected final float getAllSize() {
        return this.mAllSize;
    }

    protected static float dip2px(Context context, float f) {
        return f * context.getResources().getDisplayMetrics().density;
    }
}
