package com.zyao89.view.zloading.ball;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.BounceInterpolator;
import android.view.animation.DecelerateInterpolator;
import com.zyao89.view.zloading.ball.BaseBallBuilder;
import java.util.Iterator;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes2.dex */
public class ElasticBallBuilder extends BaseBallBuilder {
    private static final long DURATION_TIME = 333;
    private static final int FINAL_STATE = 2;
    private static final int SUM_POINT_POS = 5;
    private float mBallR;
    private float mCanvasTranslateOffset;
    private Path mPath;
    private final LinkedList<BaseBallBuilder.CirclePoint> mBGCircles = new LinkedList<>();
    private int mCurrAnimatorState = 0;
    private boolean mIsReverse = false;
    private int mCurrPointPos = 0;

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareEnd() {
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void initParams(Context context) {
        this.mBallR = getAllSize() / 5.0f;
        this.mCanvasTranslateOffset = getIntrinsicWidth() / 5.0f;
        this.mPath = new Path();
        initPaint(5.0f);
        initPoints(this.mBallR);
        initBGPoints();
    }

    private void initBGPoints() {
        float viewCenterX = getViewCenterX();
        float viewCenterY = getViewCenterY();
        BaseBallBuilder.CirclePoint circlePoint = new BaseBallBuilder.CirclePoint(viewCenterX - (this.mCanvasTranslateOffset * 2.0f), viewCenterY);
        BaseBallBuilder.CirclePoint circlePoint2 = new BaseBallBuilder.CirclePoint(viewCenterX - this.mCanvasTranslateOffset, viewCenterY);
        BaseBallBuilder.CirclePoint circlePoint3 = new BaseBallBuilder.CirclePoint(viewCenterX, viewCenterY);
        BaseBallBuilder.CirclePoint circlePoint4 = new BaseBallBuilder.CirclePoint(this.mCanvasTranslateOffset + viewCenterX, viewCenterY);
        BaseBallBuilder.CirclePoint circlePoint5 = new BaseBallBuilder.CirclePoint(viewCenterX + (this.mCanvasTranslateOffset * 2.0f), viewCenterY);
        circlePoint.setEnabled(false);
        this.mBGCircles.add(circlePoint);
        this.mBGCircles.add(circlePoint2);
        this.mBGCircles.add(circlePoint3);
        this.mBGCircles.add(circlePoint4);
        this.mBGCircles.add(circlePoint5);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void onDraw(Canvas canvas) {
        drawBG(canvas);
        drawBall(canvas);
    }

    private void drawBall(Canvas canvas) {
        canvas.save();
        this.mPaint.setStyle(Paint.Style.FILL_AND_STROKE);
        float size = this.mBGCircles.size() / 2;
        float f = this.mCanvasTranslateOffset;
        canvas.translate((-(size * f)) + (f * this.mCurrPointPos), 0.0f);
        super.drawBall(canvas, this.mPath, this.mPaint);
        canvas.restore();
    }

    private void drawBG(Canvas canvas) {
        canvas.save();
        this.mPaint.setStyle(Paint.Style.STROKE);
        Iterator<BaseBallBuilder.CirclePoint> it = this.mBGCircles.iterator();
        while (it.hasNext()) {
            it.next().draw(canvas, this.mBallR, this.mPaint);
        }
        canvas.restore();
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void prepareStart(ValueAnimator valueAnimator) {
        valueAnimator.setDuration(DURATION_TIME);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void computeUpdateValue(ValueAnimator valueAnimator, float f) {
        float f2 = this.mCanvasTranslateOffset;
        int i = this.mIsReverse ? this.mCurrAnimatorState + 3 : this.mCurrAnimatorState;
        if (i == 0) {
            valueAnimator.setDuration(DURATION_TIME);
            valueAnimator.setInterpolator(new AccelerateInterpolator());
            float f3 = f2 * f;
            this.mBallPoints.get(5).setOffsetX(f3);
            this.mBallPoints.get(6).setOffsetX(f3);
            this.mBallPoints.get(7).setOffsetX(f3);
            return;
        }
        if (i == 1) {
            valueAnimator.setDuration(444L);
            valueAnimator.setInterpolator(new DecelerateInterpolator());
            float f4 = f2 * f;
            this.mBallPoints.get(2).setOffsetX(f4);
            this.mBallPoints.get(3).setOffsetX(f4);
            this.mBallPoints.get(4).setOffsetX(f4);
            this.mBallPoints.get(8).setOffsetX(f4);
            this.mBallPoints.get(9).setOffsetX(f4);
            this.mBallPoints.get(10).setOffsetX(f4);
            return;
        }
        if (i == 2) {
            valueAnimator.setDuration(666L);
            valueAnimator.setInterpolator(new BounceInterpolator());
            float f5 = f2 * f;
            this.mBallPoints.get(0).setOffsetX(f5);
            this.mBallPoints.get(1).setOffsetX(f5);
            this.mBallPoints.get(11).setOffsetX(f5);
            return;
        }
        if (i == 3) {
            valueAnimator.setDuration(DURATION_TIME);
            valueAnimator.setInterpolator(new AccelerateInterpolator());
            float f6 = f2 * (1.0f - f);
            this.mBallPoints.get(0).setOffsetX(f6);
            this.mBallPoints.get(1).setOffsetX(f6);
            this.mBallPoints.get(11).setOffsetX(f6);
            return;
        }
        if (i != 4) {
            if (i != 5) {
                return;
            }
            valueAnimator.setDuration(666L);
            valueAnimator.setInterpolator(new BounceInterpolator());
            float f7 = f2 * (1.0f - f);
            this.mBallPoints.get(5).setOffsetX(f7);
            this.mBallPoints.get(6).setOffsetX(f7);
            this.mBallPoints.get(7).setOffsetX(f7);
            return;
        }
        valueAnimator.setDuration(444L);
        valueAnimator.setInterpolator(new DecelerateInterpolator());
        float f8 = f2 * (1.0f - f);
        this.mBallPoints.get(2).setOffsetX(f8);
        this.mBallPoints.get(3).setOffsetX(f8);
        this.mBallPoints.get(4).setOffsetX(f8);
        this.mBallPoints.get(8).setOffsetX(f8);
        this.mBallPoints.get(9).setOffsetX(f8);
        this.mBallPoints.get(10).setOffsetX(f8);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder, android.animation.Animator.AnimatorListener
    public void onAnimationRepeat(Animator animator) {
        int i = this.mCurrAnimatorState + 1;
        this.mCurrAnimatorState = i;
        if (i > 2) {
            this.mCurrAnimatorState = 0;
            if (this.mIsReverse) {
                this.mCurrPointPos--;
            } else {
                this.mCurrPointPos++;
            }
            int i2 = this.mCurrPointPos;
            if (i2 >= 4) {
                this.mIsReverse = true;
                this.mCurrPointPos = 3;
                for (int i3 = 0; i3 < this.mBGCircles.size(); i3++) {
                    BaseBallBuilder.CirclePoint circlePoint = this.mBGCircles.get(i3);
                    if (i3 == this.mBGCircles.size() - 1) {
                        circlePoint.setEnabled(true);
                    } else {
                        circlePoint.setEnabled(false);
                    }
                }
            } else if (i2 < 0) {
                this.mIsReverse = false;
                this.mCurrPointPos = 0;
                for (int i4 = 0; i4 < this.mBGCircles.size(); i4++) {
                    BaseBallBuilder.CirclePoint circlePoint2 = this.mBGCircles.get(i4);
                    if (i4 == 0) {
                        circlePoint2.setEnabled(false);
                    } else {
                        circlePoint2.setEnabled(true);
                    }
                }
            }
            if (this.mIsReverse) {
                Iterator<BaseBallBuilder.CirclePoint> it = this.mBallPoints.iterator();
                while (it.hasNext()) {
                    it.next().setOffsetX(this.mCanvasTranslateOffset);
                }
                this.mBGCircles.get(this.mCurrPointPos + 1).setEnabled(true);
                return;
            }
            Iterator<BaseBallBuilder.CirclePoint> it2 = this.mBallPoints.iterator();
            while (it2.hasNext()) {
                it2.next().setOffsetX(0.0f);
            }
            this.mBGCircles.get(this.mCurrPointPos).setEnabled(false);
        }
    }
}
