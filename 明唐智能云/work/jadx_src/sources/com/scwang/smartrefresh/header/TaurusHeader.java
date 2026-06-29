package com.scwang.smartrefresh.header;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.Interpolator;
import android.view.animation.Transformation;
import com.scwang.smartrefresh.layout.api.RefreshHeader;
import com.scwang.smartrefresh.layout.api.RefreshKernel;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.constant.RefreshState;
import com.scwang.smartrefresh.layout.constant.SpinnerStyle;
import com.scwang.smartrefresh.layout.internal.pathview.PathsDrawable;
import com.scwang.smartrefresh.layout.util.DensityUtil;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Random;

/* JADX INFO: loaded from: classes2.dex */
public class TaurusHeader extends View implements RefreshHeader {
    private static final Interpolator ACCELERATE_DECELERATE_INTERPOLATOR = new AccelerateDecelerateInterpolator();
    private static final int ANIMATION_DURATION = 1000;
    private static final float CENTER_CLOUDS_FINAL_SCALE = 1.0f;
    private static final float CENTER_CLOUDS_INITIAL_SCALE = 0.8f;
    private static final int LOADING_ANIMATION_COEFFICIENT = 80;
    private static final int MAX_WIND_LINE_WIDTH = 300;
    private static final int MAX_WIND_X_OFFSET = 2000;
    private static final int MIN_WIND_LINE_WIDTH = 50;
    private static final int MIN_WIND_X_OFFSET = 1000;
    private static final int RANDOM_Y_COEFFICIENT = 5;
    private static final float SCALE_START_PERCENT = 0.5f;
    private static final float SIDE_CLOUDS_FINAL_SCALE = 1.0f;
    private static final float SIDE_CLOUDS_INITIAL_SCALE = 0.6f;
    private static final int SLOW_DOWN_ANIMATION_COEFFICIENT = 6;
    private static final int WIND_SET_AMOUNT = 10;
    private static final int X_SIDE_CLOUDS_SLOW_DOWN_COF = 2;
    private static final int Y_SIDE_CLOUDS_SLOW_DOWN_COF = 4;
    private boolean isRefreshing;
    private PathsDrawable mAirplane;
    private Animation mAnimation;
    private PathsDrawable mCloudCenter;
    private PathsDrawable mCloudLeft;
    private PathsDrawable mCloudRight;
    private boolean mEndOfRefreshing;
    private int mHeaderHeight;
    private boolean mInverseDirection;
    private float mLastAnimationTime;
    private float mLoadingAnimationTime;
    private Matrix mMatrix;
    private boolean mNewWindSet;
    private float mPercent;
    private Random mRandom;
    private float mWindLineWidth;
    private Paint mWindPaint;
    private Map<Float, Float> mWinds;

    private enum AnimationPart {
        FIRST,
        SECOND,
        THIRD,
        FOURTH
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public View getView() {
        return this;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public boolean isSupportHorizontalDrag() {
        return false;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onHorizontalDrag(float f, int i, int i2) {
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onInitialized(RefreshKernel refreshKernel, int i, int i2) {
    }

    @Override // com.scwang.smartrefresh.layout.listener.OnStateChangedListener
    public void onStateChanged(RefreshLayout refreshLayout, RefreshState refreshState, RefreshState refreshState2) {
    }

    public TaurusHeader(Context context) {
        super(context);
        this.isRefreshing = false;
        initView(context, null);
    }

    public TaurusHeader(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.isRefreshing = false;
        initView(context, attributeSet);
    }

    public TaurusHeader(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.isRefreshing = false;
        initView(context, attributeSet);
    }

    public TaurusHeader(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.isRefreshing = false;
        initView(context, attributeSet);
    }

    private void initView(Context context, AttributeSet attributeSet) {
        this.mMatrix = new Matrix();
        this.mWinds = new HashMap();
        this.mRandom = new Random();
        Paint paint = new Paint();
        this.mWindPaint = paint;
        paint.setColor(-1);
        this.mWindPaint.setStrokeWidth(DensityUtil.dp2px(3.0f));
        this.mWindPaint.setAlpha(50);
        setupAnimations();
        setupPathDrawable();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.TaurusHeader);
        int color = typedArrayObtainStyledAttributes.getColor(R.styleable.TaurusHeader_thPrimaryColor, 0);
        if (color != 0) {
            setBackgroundColor(color);
        } else {
            setBackgroundColor(-15614977);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshHeader
    public void onPullingDown(float f, int i, int i2, int i3) {
        this.mEndOfRefreshing = false;
        this.mPercent = (i * 1.0f) / i2;
        this.mHeaderHeight = i2;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshHeader
    public void onReleasing(float f, int i, int i2, int i3) {
        this.mPercent = (i * 1.0f) / i2;
        this.mHeaderHeight = i2;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onStartAnimator(RefreshLayout refreshLayout, int i, int i2) {
        this.isRefreshing = true;
        startAnimation(this.mAnimation);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public int onFinish(RefreshLayout refreshLayout, boolean z) {
        this.isRefreshing = false;
        this.mEndOfRefreshing = true;
        clearAnimation();
        return 0;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void setPrimaryColors(int... iArr) {
        setBackgroundColor(iArr[0]);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public SpinnerStyle getSpinnerStyle() {
        return SpinnerStyle.Scale;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        float f;
        int width = getWidth();
        int height = getHeight();
        if (this.isRefreshing) {
            while (this.mWinds.size() < 10) {
                float fRandom = (float) (((double) this.mHeaderHeight) / (Math.random() * 5.0d));
                float fRandom2 = random(1000, 2000);
                if (this.mWinds.size() > 1) {
                    while (true) {
                        f = 0.0f;
                        while (f == 0.0f) {
                            float fRandom3 = (float) (((double) this.mHeaderHeight) / (Math.random() * 5.0d));
                            Iterator<Map.Entry<Float, Float>> it = this.mWinds.entrySet().iterator();
                            while (it.hasNext()) {
                                if (Math.abs(it.next().getKey().floatValue() - fRandom3) > this.mHeaderHeight / 5) {
                                    f = fRandom3;
                                }
                            }
                        }
                    }
                    fRandom = f;
                }
                this.mWinds.put(Float.valueOf(fRandom), Float.valueOf(fRandom2));
                drawWind(canvas, fRandom, fRandom2, width);
            }
            if (this.mWinds.size() >= 10) {
                for (Map.Entry<Float, Float> entry : this.mWinds.entrySet()) {
                    drawWind(canvas, entry.getKey().floatValue(), entry.getValue().floatValue(), width);
                }
            }
            if (this.mInverseDirection && this.mNewWindSet) {
                this.mWinds.clear();
                this.mNewWindSet = false;
                this.mWindLineWidth = random(50, 300);
            }
            this.mLastAnimationTime = this.mLoadingAnimationTime;
        }
        drawAirplane(canvas, width, height);
        drawSideClouds(canvas, width, height);
        drawCenterClouds(canvas, width, height);
    }

    private void drawWind(Canvas canvas, float f, float f2, int i) {
        float f3 = i;
        float f4 = (f3 + f2) / 13.0f;
        float f5 = this.mLoadingAnimationTime;
        if (this.mLastAnimationTime - f5 > 0.0f) {
            this.mInverseDirection = true;
            f5 = 13.0f - f5;
        } else {
            this.mNewWindSet = true;
            this.mInverseDirection = false;
        }
        float f6 = (f3 - (f5 * f4)) + f2;
        float f7 = this.mWindLineWidth;
        float f8 = f6 - f7;
        canvas.drawLine(f8, f, f8 + f7, f, this.mWindPaint);
    }

    private void drawSideClouds(Canvas canvas, int i, int i2) {
        float animationPartValue;
        float animationPartValue2;
        Matrix matrix = this.mMatrix;
        matrix.reset();
        PathsDrawable pathsDrawable = this.mCloudCenter;
        this.mCloudLeft = pathsDrawable;
        this.mCloudRight = pathsDrawable;
        float fMin = Math.min(1.0f, Math.abs(this.mPercent));
        if (isInEditMode()) {
            this.mHeaderHeight = i2;
            fMin = 1.0f;
        }
        float f = fMin - 0.5f;
        float f2 = SIDE_CLOUDS_INITIAL_SCALE;
        if (f > 0.0f) {
            f2 = SIDE_CLOUDS_INITIAL_SCALE + ((f / 0.5f) * 0.39999998f);
        }
        float fHeight = this.mHeaderHeight * (1.0f - fMin);
        float fWidth = 0 - (this.mCloudLeft.width() / 2);
        float fWidth2 = i - (this.mCloudRight.width() / 2);
        if (this.isRefreshing) {
            if (checkCurrentAnimationPart(AnimationPart.FIRST)) {
                fWidth -= (getAnimationPartValue(AnimationPart.FIRST) * 2.0f) / 4.0f;
                animationPartValue2 = getAnimationPartValue(AnimationPart.FIRST);
            } else if (checkCurrentAnimationPart(AnimationPart.SECOND)) {
                fWidth -= (getAnimationPartValue(AnimationPart.SECOND) * 2.0f) / 4.0f;
                animationPartValue2 = getAnimationPartValue(AnimationPart.SECOND);
            } else if (checkCurrentAnimationPart(AnimationPart.THIRD)) {
                fWidth -= getAnimationPartValue(AnimationPart.THIRD) / 4.0f;
                animationPartValue2 = getAnimationPartValue(AnimationPart.THIRD) * 2.0f;
            } else if (checkCurrentAnimationPart(AnimationPart.FOURTH)) {
                fWidth -= getAnimationPartValue(AnimationPart.FOURTH) / 2.0f;
                animationPartValue = (getAnimationPartValue(AnimationPart.FOURTH) * 2.0f) / 4.0f;
                fWidth2 += animationPartValue;
            }
            animationPartValue = animationPartValue2 / 2.0f;
            fWidth2 += animationPartValue;
        }
        float f3 = i2 + 2;
        float fHeight2 = (((float) this.mCloudLeft.height()) * f2) + fHeight < f3 ? f3 - (this.mCloudLeft.height() * f2) : fHeight;
        if ((this.mCloudRight.height() * f2) + fHeight < f3) {
            fHeight = f3 - (this.mCloudRight.height() * f2);
        }
        int saveCount = canvas.getSaveCount();
        canvas.save();
        canvas.translate(fWidth, fHeight2);
        matrix.postScale(f2, f2, (this.mCloudLeft.width() * 3) / 4, this.mCloudLeft.height());
        canvas.concat(matrix);
        this.mCloudLeft.setAlpha(100);
        this.mCloudLeft.draw(canvas);
        this.mCloudLeft.setAlpha(255);
        canvas.restoreToCount(saveCount);
        canvas.save();
        canvas.translate(fWidth2, fHeight);
        matrix.postScale(f2, f2, 0.0f, this.mCloudRight.height());
        canvas.concat(matrix);
        this.mCloudRight.setAlpha(100);
        this.mCloudRight.draw(canvas);
        this.mCloudRight.setAlpha(255);
        canvas.restoreToCount(saveCount);
    }

    private void drawCenterClouds(Canvas canvas, int i, int i2) {
        float fAbs;
        boolean z;
        float f;
        float animationPartValue;
        float f2;
        float animationPartValue2;
        Matrix matrix = this.mMatrix;
        matrix.reset();
        float fMin = Math.min(1.0f, Math.abs(this.mPercent));
        if (isInEditMode()) {
            this.mHeaderHeight = i2;
            fMin = 1.0f;
        }
        float f3 = this.mPercent;
        boolean z2 = true;
        if (f3 > 1.0f) {
            fAbs = Math.abs(1.0f - f3);
            z = true;
        } else {
            fAbs = 0.0f;
            z = false;
        }
        float f4 = fMin - 0.5f;
        float f5 = CENTER_CLOUDS_INITIAL_SCALE;
        if (f4 > 0.0f) {
            f5 = CENTER_CLOUDS_INITIAL_SCALE + ((f4 / 0.5f) * 0.19999999f);
        }
        int i3 = this.mHeaderHeight;
        float f6 = i3 * fMin;
        float fHeight = i3 - (this.mCloudCenter.height() / 2);
        if (f6 > fHeight) {
            f = f6 - fHeight;
        } else {
            f = 0.0f;
            z2 = false;
        }
        float fWidth = (i / 2) - (this.mCloudCenter.width() / 2);
        float fHeight2 = f6 - (z2 ? (this.mCloudCenter.height() / 2) + f : this.mCloudCenter.height() / 2);
        float f7 = z ? (fAbs / 4.0f) + f5 : f5;
        float f8 = z ? (fAbs / 2.0f) + f5 : f5;
        if (this.isRefreshing && !z) {
            if (checkCurrentAnimationPart(AnimationPart.FIRST)) {
                animationPartValue2 = getAnimationPartValue(AnimationPart.FIRST);
            } else if (checkCurrentAnimationPart(AnimationPart.SECOND)) {
                animationPartValue2 = getAnimationPartValue(AnimationPart.SECOND);
            } else {
                if (checkCurrentAnimationPart(AnimationPart.THIRD)) {
                    animationPartValue = getAnimationPartValue(AnimationPart.THIRD);
                } else {
                    if (checkCurrentAnimationPart(AnimationPart.FOURTH)) {
                        animationPartValue = getAnimationPartValue(AnimationPart.FOURTH);
                    }
                    f8 = f7;
                }
                f2 = f5 + ((animationPartValue / 80.0f) / 6.0f);
                f7 = f2;
                f8 = f7;
            }
            f2 = f5 - ((animationPartValue2 / 80.0f) / 8.0f);
            f7 = f2;
            f8 = f7;
        }
        matrix.postScale(f7, f8, this.mCloudCenter.width() / 2, 0.0f);
        float f9 = i2 + 2;
        if ((this.mCloudCenter.height() * f8) + fHeight2 < f9) {
            fHeight2 = f9 - (f8 * this.mCloudCenter.height());
        }
        int saveCount = canvas.getSaveCount();
        canvas.save();
        canvas.translate(fWidth, fHeight2);
        canvas.concat(matrix);
        this.mCloudCenter.draw(canvas);
        canvas.restoreToCount(saveCount);
    }

    private void drawAirplane(Canvas canvas, int i, int i2) {
        float f;
        float animationPartValue;
        float animationPartValue2;
        Matrix matrix = this.mMatrix;
        matrix.reset();
        float f2 = this.mPercent;
        if (isInEditMode()) {
            this.mHeaderHeight = i2;
            f2 = 1.0f;
        }
        if (f2 > 1.0f) {
            f = (f2 % 1.0f) * 20.0f;
            f2 = 1.0f;
        } else {
            f = 0.0f;
        }
        float f3 = i;
        float fWidth = ((f3 * f2) / 2.0f) - (this.mAirplane.width() / 2);
        float fHeight = (this.mHeaderHeight * (1.0f - (f2 / 2.0f))) - (this.mAirplane.height() / 2);
        if (this.mEndOfRefreshing) {
            fWidth = ((i / 2) + ((f3 * (1.0f - f2)) / 2.0f)) - (this.mAirplane.width() / 2);
            fHeight = (f2 * ((this.mHeaderHeight / 2) + ((this.mAirplane.height() * 3) / 2))) - (this.mAirplane.height() * 2);
        }
        if (this.isRefreshing) {
            if (checkCurrentAnimationPart(AnimationPart.FIRST)) {
                animationPartValue2 = getAnimationPartValue(AnimationPart.FIRST);
            } else if (checkCurrentAnimationPart(AnimationPart.SECOND)) {
                animationPartValue2 = getAnimationPartValue(AnimationPart.SECOND);
            } else {
                if (checkCurrentAnimationPart(AnimationPart.THIRD)) {
                    animationPartValue = getAnimationPartValue(AnimationPart.THIRD);
                } else if (checkCurrentAnimationPart(AnimationPart.FOURTH)) {
                    animationPartValue = getAnimationPartValue(AnimationPart.FOURTH);
                }
                fHeight += animationPartValue;
            }
            fHeight -= animationPartValue2;
        }
        if (f > 0.0f) {
            matrix.postRotate(f, this.mAirplane.width() / 2, this.mAirplane.height() / 2);
        }
        int saveCount = canvas.getSaveCount();
        canvas.save();
        canvas.translate(fWidth, fHeight);
        canvas.concat(matrix);
        this.mAirplane.draw(canvas);
        canvas.restoreToCount(saveCount);
    }

    private void setupPathDrawable() {
        DensityUtil densityUtil = new DensityUtil();
        PathsDrawable pathsDrawable = new PathsDrawable();
        this.mAirplane = pathsDrawable;
        pathsDrawable.parserPaths("m23.01,81.48c-0.21,-0.3 -0.38,-0.83 -0.38,-1.19 0,-0.55 0.24,-0.78 1.5,-1.48 1.78,-0.97 2.62,-1.94 2.24,-2.57 -0.57,-0.93 -1.97,-1.24 -11.64,-2.59 -5.35,-0.74 -10.21,-1.44 -10.82,-1.54l-1.09,-0.18 1.19,-0.91c0.99,-0.76 1.38,-0.91 2.35,-0.91 0.64,0 6.39,0.33 12.79,0.74 6.39,0.41 12.09,0.71 12.65,0.67l1.03,-0.07 -1.24,-2.19C30.18,66.77 15.91,42 15.13,40.68l-0.51,-0.87 4.19,-1.26c2.3,-0.69 4.27,-1.26 4.37,-1.26 0.1,0 5.95,3.85 13,8.55 14.69,9.81 17.1,11.31 19.7,12.31 4.63,1.78 6.45,1.69 12.94,-0.64 13.18,-4.73 25.22,-9.13 25.75,-9.4 0.69,-0.36 3.6,1.33 -24.38,-14.22L50.73,23.07 46.74,16.42 42.75,9.77 43.63,8.89c0.83,-0.83 0.91,-0.86 1.46,-0.52 0.32,0.2 3.72,3.09 7.55,6.44 3.83,3.34 7.21,6.16 7.5,6.27 0.29,0.11 13.6,2.82 29.58,6.03 15.98,3.21 31.86,6.4 35.3,7.1l6.26,1.26 3.22,-1.13c41.63,-14.63 67.88,-23.23 85.38,-28 14.83,-4.04 23.75,-4.75 32.07,-2.57 7.04,1.84 9.87,4.88 7.71,8.27 -1.6,2.5 -4.6,4.63 -10.61,7.54 -5.94,2.88 -10.22,4.46 -25.4,9.41 -8.15,2.66 -16.66,5.72 -39.01,14.02 -66.79,24.82 -88.49,31.25 -121.66,36.07 -14.56,2.11 -24.17,2.95 -34.08,2.95 -5.43,0 -5.52,-0.01 -5.89,-0.54z");
        this.mAirplane.setBounds(0, 0, densityUtil.dip2px(65.0f), densityUtil.dip2px(20.0f));
        this.mAirplane.parserColors(-1);
        PathsDrawable pathsDrawable2 = new PathsDrawable();
        this.mCloudCenter = pathsDrawable2;
        pathsDrawable2.parserPaths("M551.81,1.01A65.42,65.42 0,0 0,504.38 21.5A50.65,50.65 0,0 0,492.4 20A50.65,50.65 0,0 0,441.75 70.65A50.65,50.65 0,0 0,492.4 121.3A50.65,50.65 0,0 0,511.22 117.64A65.42,65.42 0,0 0,517.45 122L586.25,122A65.42,65.42 0,0 0,599.79 110.78A59.79,59.79 0,0 0,607.81 122L696.34,122A59.79,59.79 0,0 0,711.87 81.9A59.79,59.79 0,0 0,652.07 22.11A59.79,59.79 0,0 0,610.93 38.57A65.42,65.42 0,0 0,551.81 1.01zM246.2,1.71A54.87,54.87 0,0 0,195.14 36.64A46.78,46.78 0,0 0,167.77 27.74A46.78,46.78 0,0 0,120.99 74.52A46.78,46.78 0,0 0,167.77 121.3A46.78,46.78 0,0 0,208.92 96.74A54.87,54.87 0,0 0,246.2 111.45A54.87,54.87 0,0 0,268.71 106.54A39.04,39.04 0,0 0,281.09 122L327.6,122A39.04,39.04 0,0 0,343.38 90.7A39.04,39.04 0,0 0,304.34 51.66A39.04,39.04 0,0 0,300.82 51.85A54.87,54.87 0,0 0,246.2 1.71z", "m506.71,31.37a53.11,53.11 0,0 0,-53.11 53.11,53.11 53.11,0 0,0 15.55,37.5h75.12a53.11,53.11 0,0 0,1.88 -2.01,28.49 28.49,0 0,0 0.81,2.01h212.96a96.72,96.72 0,0 0,-87.09 -54.85,96.72 96.72,0 0,0 -73.14,33.52 28.49,28.49 0,0 0,-26.74 -18.74,28.49 28.49,0 0,0 -13.16,3.23 53.11,53.11 0,0 0,0.03 -0.66,53.11 53.11,0 0,0 -53.11,-53.11zM206.23,31.81a53.81,53.81 0,0 0,-49.99 34.03,74.91 74.91,0 0,0 -47.45,-17 74.91,74.91 0,0 0,-73.54 60.82,31.3 31.3,0 0,0 -10.17,-1.73 31.3,31.3 0,0 0,-26.09 14.05L300.86,121.98a37.63,37.63 0,0 0,0.2 -3.85,37.63 37.63,0 0,0 -37.63,-37.63 37.63,37.63 0,0 0,-3.65 0.21,53.81 53.81,0 0,0 -53.54,-48.9z", "m424.05,36.88a53.46,53.46 0,0 0,-40.89 19.02,53.46 53.46,0 0,0 -1.34,1.76 62.6,62.6 0,0 0,-5.39 -0.27,62.6 62.6,0 0,0 -61.36,50.17 62.6,62.6 0,0 0,-0.53 3.51,15.83 15.83,0 0,0 -10.33,-3.84 15.83,15.83 0,0 0,-8.06 2.23,21.1 21.1,0 0,0 -18.31,-10.67 21.1,21.1 0,0 0,-19.47 12.97,21.81 21.81,0 0,0 -6.56,-1.01 21.81,21.81 0,0 0,-19.09 11.32L522.84,122.07a43.61,43.61 0,0 0,-43.11 -37.35,43.61 43.61,0 0,0 -2.57,0.09 53.46,53.46 0,0 0,-53.11 -47.93zM129.08,38.4a50.29,50.29 0,0 0,-50.29 50.29,50.29 50.29,0 0,0 2.37,15.06 15.48,15.83 0,0 0,-5.87 1.68,15.48 15.83,0 0,0 -0.98,0.58 16.53,16.18 0,0 0,-0.19 -0.21,16.53 16.18,0 0,0 -11.86,-4.91 16.53,16.18 0,0 0,-16.38 14.13,20.05 16.18,0 0,0 -14.97,7.04L223.95,122.07a42.56,42.56 0,0 0,1.14 -9.56,42.56 42.56,0 0,0 -42.56,-42.56 42.56,42.56 0,0 0,-6.58 0.54,50.29 50.29,0 0,0 -0,-0.01 50.29,50.29 0,0 0,-46.88 -32.07zM631.67,82.61a64.01,64.01 0,0 0,-44.9 18.42,26.73 26.73,0 0,0 -10.67,-2.24 26.73,26.73 0,0 0,-22.72 12.71,16.88 16.88,0 0,0 -0.25,-0.12 16.88,16.88 0,0 0,-6.57 -1.33,16.88 16.88,0 0,0 -16.15,12.03h160.36a64.01,64.01 0,0 0,-59.1 -39.46z");
        this.mCloudCenter.parserColors(-1429742351, -571935747, -131587);
        this.mCloudCenter.setBounds(0, 0, densityUtil.dip2px(260.0f), densityUtil.dip2px(45.0f));
    }

    private float random(int i, int i2) {
        return this.mRandom.nextInt((i2 - i) + 1) + i;
    }

    /* JADX INFO: renamed from: com.scwang.smartrefresh.header.TaurusHeader$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart;

        static {
            int[] iArr = new int[AnimationPart.values().length];
            $SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart = iArr;
            try {
                iArr[AnimationPart.FIRST.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart[AnimationPart.SECOND.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart[AnimationPart.THIRD.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart[AnimationPart.FOURTH.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private float getAnimationPartValue(AnimationPart animationPart) {
        float animationTimePart;
        float f;
        int animationTimePart2;
        float animationTimePart3;
        int i = AnonymousClass2.$SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart[animationPart.ordinal()];
        if (i == 1) {
            return this.mLoadingAnimationTime;
        }
        if (i == 2) {
            animationTimePart = getAnimationTimePart(AnimationPart.FOURTH);
            f = this.mLoadingAnimationTime;
            animationTimePart2 = getAnimationTimePart(AnimationPart.FOURTH);
        } else {
            if (i == 3) {
                animationTimePart = this.mLoadingAnimationTime;
                animationTimePart3 = getAnimationTimePart(AnimationPart.SECOND);
                return animationTimePart - animationTimePart3;
            }
            if (i != 4) {
                return 0.0f;
            }
            animationTimePart = getAnimationTimePart(AnimationPart.THIRD);
            f = this.mLoadingAnimationTime;
            animationTimePart2 = getAnimationTimePart(AnimationPart.FOURTH);
        }
        animationTimePart3 = f - animationTimePart2;
        return animationTimePart - animationTimePart3;
    }

    private boolean checkCurrentAnimationPart(AnimationPart animationPart) {
        int i = AnonymousClass2.$SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart[animationPart.ordinal()];
        return i != 1 ? (i == 2 || i == 3) ? this.mLoadingAnimationTime < ((float) getAnimationTimePart(animationPart)) : i == 4 && this.mLoadingAnimationTime > ((float) getAnimationTimePart(AnimationPart.THIRD)) : this.mLoadingAnimationTime < ((float) getAnimationTimePart(AnimationPart.FOURTH));
    }

    private int getAnimationTimePart(AnimationPart animationPart) {
        int i = AnonymousClass2.$SwitchMap$com$scwang$smartrefresh$header$TaurusHeader$AnimationPart[animationPart.ordinal()];
        if (i == 2) {
            return 40;
        }
        if (i != 3) {
            return i != 4 ? 0 : 20;
        }
        return getAnimationTimePart(AnimationPart.FOURTH) * 3;
    }

    private void setupAnimations() {
        Animation animation = new Animation() { // from class: com.scwang.smartrefresh.header.TaurusHeader.1
            @Override // android.view.animation.Animation
            public void applyTransformation(float f, Transformation transformation) {
                TaurusHeader.this.setLoadingAnimationTime(f);
            }
        };
        this.mAnimation = animation;
        animation.setRepeatCount(-1);
        this.mAnimation.setRepeatMode(2);
        this.mAnimation.setInterpolator(ACCELERATE_DECELERATE_INTERPOLATOR);
        this.mAnimation.setDuration(1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setLoadingAnimationTime(float f) {
        this.mLoadingAnimationTime = (f / 6.0f) * 80.0f;
        invalidate();
    }
}
