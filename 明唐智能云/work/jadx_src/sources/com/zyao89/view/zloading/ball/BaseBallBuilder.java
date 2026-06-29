package com.zyao89.view.zloading.ball;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import androidx.core.view.ViewCompat;
import com.zyao89.view.zloading.ZLoadingBuilder;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes2.dex */
abstract class BaseBallBuilder extends ZLoadingBuilder {
    private static final float PROP_VALUE = 0.55191505f;
    protected final LinkedList<CirclePoint> mBallPoints = new LinkedList<>();
    protected Paint mPaint;

    BaseBallBuilder() {
    }

    protected void initPaint(float f) {
        Paint paint = new Paint(1);
        this.mPaint = paint;
        paint.setStyle(Paint.Style.FILL_AND_STROKE);
        this.mPaint.setStrokeWidth(f);
        this.mPaint.setColor(ViewCompat.MEASURED_STATE_MASK);
        this.mPaint.setDither(true);
        this.mPaint.setFilterBitmap(true);
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mPaint.setStrokeJoin(Paint.Join.ROUND);
    }

    protected final void initPoints(float f) {
        float viewCenterX = getViewCenterX();
        float viewCenterY = getViewCenterY();
        float f2 = viewCenterX - f;
        this.mBallPoints.add(new CirclePoint(f2, viewCenterY));
        float f3 = PROP_VALUE * f;
        float f4 = viewCenterY + f3;
        this.mBallPoints.add(new CirclePoint(f2, f4));
        float f5 = viewCenterX - f3;
        float f6 = viewCenterY + f;
        this.mBallPoints.add(new CirclePoint(f5, f6));
        this.mBallPoints.add(new CirclePoint(viewCenterX, f6));
        float f7 = viewCenterX + f3;
        this.mBallPoints.add(new CirclePoint(f7, f6));
        float f8 = viewCenterX + f;
        this.mBallPoints.add(new CirclePoint(f8, f4));
        this.mBallPoints.add(new CirclePoint(f8, viewCenterY));
        float f9 = viewCenterY - f3;
        this.mBallPoints.add(new CirclePoint(f8, f9));
        float f10 = viewCenterY - f;
        this.mBallPoints.add(new CirclePoint(f7, f10));
        this.mBallPoints.add(new CirclePoint(viewCenterX, f10));
        this.mBallPoints.add(new CirclePoint(f5, f10));
        this.mBallPoints.add(new CirclePoint(f2, f9));
    }

    protected final void drawBall(Canvas canvas, Path path, Paint paint) {
        path.reset();
        path.moveTo(this.mBallPoints.get(0).getX(), this.mBallPoints.get(0).getY());
        path.cubicTo(this.mBallPoints.get(1).getX(), this.mBallPoints.get(1).getY(), this.mBallPoints.get(2).getX(), this.mBallPoints.get(2).getY(), this.mBallPoints.get(3).getX(), this.mBallPoints.get(3).getY());
        path.cubicTo(this.mBallPoints.get(4).getX(), this.mBallPoints.get(4).getY(), this.mBallPoints.get(5).getX(), this.mBallPoints.get(5).getY(), this.mBallPoints.get(6).getX(), this.mBallPoints.get(6).getY());
        path.cubicTo(this.mBallPoints.get(7).getX(), this.mBallPoints.get(7).getY(), this.mBallPoints.get(8).getX(), this.mBallPoints.get(8).getY(), this.mBallPoints.get(9).getX(), this.mBallPoints.get(9).getY());
        path.cubicTo(this.mBallPoints.get(10).getX(), this.mBallPoints.get(10).getY(), this.mBallPoints.get(11).getX(), this.mBallPoints.get(11).getY(), this.mBallPoints.get(0).getX(), this.mBallPoints.get(0).getY());
        canvas.drawPath(path, paint);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void setAlpha(int i) {
        this.mPaint.setAlpha(i);
    }

    @Override // com.zyao89.view.zloading.ZLoadingBuilder
    protected void setColorFilter(ColorFilter colorFilter) {
        this.mPaint.setColorFilter(colorFilter);
    }

    static class CirclePoint {
        private final float mX;
        private final float mY;
        private float mOffsetX = 0.0f;
        private float mOffsetY = 0.0f;
        private boolean mEnabled = true;

        CirclePoint(float f, float f2) {
            this.mX = f;
            this.mY = f2;
        }

        float getX() {
            return this.mX + this.mOffsetX;
        }

        float getY() {
            return this.mY + this.mOffsetY;
        }

        void setOffsetX(float f) {
            this.mOffsetX = f;
        }

        void setOffsetY(float f) {
            this.mOffsetY = f;
        }

        public void setEnabled(boolean z) {
            this.mEnabled = z;
        }

        void draw(Canvas canvas, float f, Paint paint) {
            if (this.mEnabled) {
                canvas.drawCircle(getX(), getY(), f, paint);
            }
        }
    }
}
