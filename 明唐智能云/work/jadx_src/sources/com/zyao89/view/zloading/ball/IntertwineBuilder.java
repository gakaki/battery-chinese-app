package com.zyao89.view.zloading.ball;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.animation.AccelerateInterpolator;
import com.zyao89.view.zloading.ball.BaseBallBuilder;

/* JADX INFO: loaded from: classes2.dex */
public class IntertwineBuilder extends BaseBallBuilder {
    private static final int FINAL_STATE = 1;
    private float mBallR;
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
        this.mBallR = getAllSize();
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
        super.drawBall(canvas, this.mPath, this.mPaint);
        canvas.restore();
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void computeUpdateValue(ValueAnimator valueAnimator, float f) {
        int i = this.mCurrAnimatorState;
        int i2 = 0;
        if (i == 0) {
            valueAnimator.setInterpolator(new AccelerateInterpolator());
            while (i2 < this.mBallPoints.size()) {
                BaseBallBuilder.CirclePoint circlePoint = this.mBallPoints.get(i2);
                if (2 <= i2 && i2 <= 7) {
                    circlePoint.setOffsetX((-this.mBallR) * f);
                    circlePoint.setOffsetY((-this.mBallR) * f);
                } else {
                    circlePoint.setOffsetX(this.mBallR * f);
                    circlePoint.setOffsetY(this.mBallR * f);
                }
                i2++;
            }
            return;
        }
        if (i != 1) {
            return;
        }
        valueAnimator.setInterpolator(new AccelerateInterpolator());
        while (i2 < this.mBallPoints.size()) {
            BaseBallBuilder.CirclePoint circlePoint2 = this.mBallPoints.get(i2);
            if (2 <= i2 && i2 <= 7) {
                float f2 = 1.0f - f;
                circlePoint2.setOffsetX((-this.mBallR) * f2);
                circlePoint2.setOffsetY((-this.mBallR) * f2);
            } else {
                float f3 = 1.0f - f;
                circlePoint2.setOffsetX(this.mBallR * f3);
                circlePoint2.setOffsetY(this.mBallR * f3);
            }
            i2++;
        }
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
        int i = this.mCurrAnimatorState + 1;
        this.mCurrAnimatorState = i;
        if (i > 1) {
            this.mCurrAnimatorState = 0;
            for (BaseBallBuilder.CirclePoint circlePoint : this.mBallPoints) {
                circlePoint.setOffsetY(0.0f);
                circlePoint.setOffsetX(0.0f);
            }
        }
    }
}
