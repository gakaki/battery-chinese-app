package com.zyao89.view.zloading.ball;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import com.zyao89.view.zloading.ball.BaseBallBuilder;

/* JADX INFO: loaded from: classes2.dex */
public class InfectionBallBuilder extends BaseBallBuilder {
    private static final long DURATION_TIME = 888;
    private static final long DURATION_TIME_1 = 222;
    private static final long DURATION_TIME_2 = 333;
    private static final long DURATION_TIME_3 = 1333;
    private static final long DURATION_TIME_4 = 1333;
    private static final int FINAL_STATE = 4;
    private static final int SUM_POINT_POS = 3;
    private float mBallR;
    private float mCanvasTranslateOffset;
    private int mCurrAnimatorState = 0;
    private Path mPath;

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareEnd() {
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareStart(ValueAnimator valueAnimator) {
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void initParams(Context context) {
        this.mBallR = getAllSize() / 3.0f;
        this.mCanvasTranslateOffset = getIntrinsicWidth() / 3.0f;
        this.mPath = new Path();
        initPaint(5.0f);
        initPoints(this.mBallR);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void onDraw(Canvas canvas) {
        drawBall(canvas);
    }

    private void drawBall(Canvas canvas) {
        canvas.save();
        this.mPaint.setStyle(Paint.Style.FILL_AND_STROKE);
        canvas.translate(0.0f, -this.mCanvasTranslateOffset);
        super.drawBall(canvas, this.mPath, this.mPaint);
        canvas.restore();
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void computeUpdateValue(ValueAnimator valueAnimator, float f) {
        float f2 = this.mCanvasTranslateOffset;
        int i = this.mCurrAnimatorState;
        if (i == 0) {
            valueAnimator.setDuration(DURATION_TIME);
            valueAnimator.setInterpolator(new AccelerateInterpolator());
            float f3 = f * f2;
            this.mBallPoints.get(2).setOffsetY(f3);
            this.mBallPoints.get(3).setOffsetY(f3);
            this.mBallPoints.get(4).setOffsetY(f3);
            return;
        }
        if (i == 1) {
            valueAnimator.setDuration(DURATION_TIME_1);
            valueAnimator.setInterpolator(new LinearInterpolator());
            float f4 = f * f2;
            this.mBallPoints.get(5).setOffsetY(f4);
            this.mBallPoints.get(6).setOffsetY(f4);
            this.mBallPoints.get(7).setOffsetY(f4);
            this.mBallPoints.get(1).setOffsetY(f4);
            this.mBallPoints.get(0).setOffsetY(f4);
            this.mBallPoints.get(11).setOffsetY(f4);
            return;
        }
        if (i == 2) {
            valueAnimator.setDuration(DURATION_TIME_2);
            valueAnimator.setInterpolator(new AccelerateInterpolator());
            for (int i2 = 0; i2 < this.mBallPoints.size(); i2++) {
                if (i2 > 10 || i2 < 8) {
                    this.mBallPoints.get(i2).setOffsetY((f * f2) + f2);
                } else {
                    this.mBallPoints.get(i2).setOffsetY(f * f2);
                }
            }
            return;
        }
        if (i != 3) {
            if (i != 4) {
                return;
            }
            valueAnimator.setDuration(1333L);
            this.mPaint.setAlpha((int) ((1.0f - f) * 255.0f));
            return;
        }
        valueAnimator.setDuration(1333L);
        valueAnimator.setInterpolator(new DecelerateInterpolator());
        float f5 = f * f2;
        float f6 = f5 + f2;
        this.mBallPoints.get(8).setOffsetY(f6);
        this.mBallPoints.get(9).setOffsetY(f6);
        this.mBallPoints.get(10).setOffsetY(f6);
        this.mBallPoints.get(5).setOffsetX(f5);
        this.mBallPoints.get(6).setOffsetX(f5);
        this.mBallPoints.get(7).setOffsetX(f5);
        float f7 = (-f) * f2;
        this.mBallPoints.get(1).setOffsetX(f7);
        this.mBallPoints.get(0).setOffsetX(f7);
        this.mBallPoints.get(11).setOffsetX(f7);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
        int i = this.mCurrAnimatorState + 1;
        this.mCurrAnimatorState = i;
        if (i > 4) {
            this.mCurrAnimatorState = 0;
            for (BaseBallBuilder.CirclePoint circlePoint : this.mBallPoints) {
                circlePoint.setOffsetY(0.0f);
                circlePoint.setOffsetX(0.0f);
            }
            this.mPaint.setAlpha(255);
        }
    }
}
