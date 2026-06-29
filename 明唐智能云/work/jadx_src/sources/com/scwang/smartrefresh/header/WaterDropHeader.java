package com.scwang.smartrefresh.header;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.constraintlayout.solver.widgets.analyzer.BasicMeasure;
import com.amap.api.maps.utils.SpatialRelationUtil;
import com.scwang.smartrefresh.header.internal.MaterialProgressDrawable;
import com.scwang.smartrefresh.header.waterdrop.WaterDropView;
import com.scwang.smartrefresh.layout.api.RefreshHeader;
import com.scwang.smartrefresh.layout.api.RefreshKernel;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.constant.RefreshState;
import com.scwang.smartrefresh.layout.constant.SpinnerStyle;
import com.scwang.smartrefresh.layout.internal.ProgressDrawable;
import com.scwang.smartrefresh.layout.util.DensityUtil;

/* JADX INFO: loaded from: classes2.dex */
public class WaterDropHeader extends ViewGroup implements RefreshHeader {
    private static final float MAX_PROGRESS_ANGLE = 0.8f;
    private ImageView mImageView;
    private MaterialProgressDrawable mProgress;
    private int mProgressDegree;
    private ProgressDrawable mProgressDrawable;
    private RefreshState mState;
    private WaterDropView mWaterDropView;

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public View getView() {
        return this;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public boolean isSupportHorizontalDrag() {
        return false;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public int onFinish(RefreshLayout refreshLayout, boolean z) {
        return 0;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onHorizontalDrag(float f, int i, int i2) {
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onInitialized(RefreshKernel refreshKernel, int i, int i2) {
    }

    public WaterDropHeader(Context context) {
        super(context);
        this.mProgressDegree = 0;
        initView(context);
    }

    public WaterDropHeader(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mProgressDegree = 0;
        initView(context);
    }

    public WaterDropHeader(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mProgressDegree = 0;
        initView(context);
    }

    public WaterDropHeader(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.mProgressDegree = 0;
        initView(context);
    }

    private void initView(Context context) {
        DensityUtil densityUtil = new DensityUtil();
        WaterDropView waterDropView = new WaterDropView(context);
        this.mWaterDropView = waterDropView;
        addView(waterDropView, -1, -1);
        this.mWaterDropView.updateComleteState(0);
        ProgressDrawable progressDrawable = new ProgressDrawable();
        this.mProgressDrawable = progressDrawable;
        progressDrawable.setBounds(0, 0, densityUtil.dip2px(20.0f), densityUtil.dip2px(20.0f));
        this.mImageView = new ImageView(context);
        MaterialProgressDrawable materialProgressDrawable = new MaterialProgressDrawable(context, this.mImageView);
        this.mProgress = materialProgressDrawable;
        materialProgressDrawable.setBackgroundColor(-1);
        this.mProgress.setAlpha(255);
        this.mProgress.setColorSchemeColors(-1, -16737844, -48060, -10053376, -5609780, -30720);
        this.mImageView.setImageDrawable(this.mProgress);
        addView(this.mImageView, densityUtil.dip2px(30.0f), densityUtil.dip2px(30.0f));
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        ViewGroup.LayoutParams layoutParams = this.mImageView.getLayoutParams();
        this.mImageView.measure(View.MeasureSpec.makeMeasureSpec(layoutParams.width, BasicMeasure.EXACTLY), View.MeasureSpec.makeMeasureSpec(layoutParams.height, BasicMeasure.EXACTLY));
        this.mWaterDropView.measure(View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i), Integer.MIN_VALUE), i2);
        setMeasuredDimension(resolveSize(Math.max(this.mImageView.getMeasuredWidth(), this.mWaterDropView.getMeasuredHeight()), i), resolveSize(Math.max(this.mImageView.getMeasuredHeight(), this.mWaterDropView.getMeasuredHeight()), i2));
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int measuredWidth = getMeasuredWidth();
        int measuredWidth2 = this.mWaterDropView.getMeasuredWidth();
        int i5 = measuredWidth / 2;
        int i6 = measuredWidth2 / 2;
        int i7 = i5 - i6;
        this.mWaterDropView.layout(i7, 0, i7 + measuredWidth2, this.mWaterDropView.getMeasuredHeight() + 0);
        int measuredWidth3 = this.mImageView.getMeasuredWidth();
        int measuredHeight = this.mImageView.getMeasuredHeight();
        int i8 = measuredWidth3 / 2;
        int i9 = i5 - i8;
        int bottom = i6 - i8;
        int i10 = (measuredWidth2 - measuredWidth3) / 2;
        if (bottom + measuredHeight > this.mWaterDropView.getBottom() - i10) {
            bottom = (this.mWaterDropView.getBottom() - i10) - measuredHeight;
        }
        this.mImageView.layout(i9, bottom, measuredWidth3 + i9, measuredHeight + bottom);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.mState == RefreshState.Refreshing) {
            canvas.save();
            canvas.translate((getWidth() / 2) - (this.mProgressDrawable.width() / 2), (getHeight() / 2) - (this.mProgressDrawable.height() / 2));
            canvas.rotate(this.mProgressDegree, this.mProgressDrawable.width() / 2, this.mProgressDrawable.height() / 2);
            this.mProgressDrawable.draw(canvas);
            canvas.restore();
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshHeader
    public void onPullingDown(float f, int i, int i2, int i3) {
        this.mWaterDropView.updateComleteState(i, i3 + i2);
        this.mWaterDropView.postInvalidate();
        float f2 = i2;
        float fMax = (((float) Math.max(((double) Math.min(1.0f, Math.abs((i * 1.0f) / f2))) - 0.4d, 0.0d)) * 5.0f) / 3.0f;
        double dMax = Math.max(0.0f, Math.min(Math.abs(i) - i2, f2 * 2.0f) / f2) / 4.0f;
        float fPow = ((float) (dMax - Math.pow(dMax, 2.0d))) * 2.0f;
        float f3 = fMax * MAX_PROGRESS_ANGLE;
        this.mProgress.showArrow(true);
        this.mProgress.setStartEndTrim(0.0f, Math.min(MAX_PROGRESS_ANGLE, f3));
        this.mProgress.setArrowScale(Math.min(1.0f, fMax));
        this.mProgress.setProgressRotation((((0.4f * fMax) - 0.25f) + (fPow * 2.0f)) * 0.5f);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshHeader
    public void onReleasing(float f, int i, int i2, int i3) {
        if (this.mState != RefreshState.Refreshing) {
            this.mWaterDropView.updateComleteState(Math.max(i, 0), i2 + i3);
            this.mWaterDropView.postInvalidate();
        }
    }

    /* JADX INFO: renamed from: com.scwang.smartrefresh.header.WaterDropHeader$3, reason: invalid class name */
    static /* synthetic */ class AnonymousClass3 {
        static final /* synthetic */ int[] $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState;

        static {
            int[] iArr = new int[RefreshState.values().length];
            $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState = iArr;
            try {
                iArr[RefreshState.None.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState[RefreshState.PullDownToRefresh.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState[RefreshState.PullDownCanceled.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState[RefreshState.ReleaseToRefresh.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState[RefreshState.Refreshing.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState[RefreshState.RefreshFinish.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    @Override // com.scwang.smartrefresh.layout.listener.OnStateChangedListener
    public void onStateChanged(RefreshLayout refreshLayout, RefreshState refreshState, RefreshState refreshState2) {
        this.mState = refreshState2;
        int i = AnonymousClass3.$SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState[refreshState2.ordinal()];
        if (i == 1) {
            this.mWaterDropView.setVisibility(0);
            return;
        }
        if (i == 2) {
            this.mWaterDropView.setVisibility(0);
        } else if (i == 4) {
            this.mWaterDropView.setVisibility(0);
        } else {
            if (i != 6) {
                return;
            }
            this.mWaterDropView.setVisibility(8);
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onStartAnimator(final RefreshLayout refreshLayout, int i, int i2) {
        Animator animatorCreateAnimator = this.mWaterDropView.createAnimator();
        animatorCreateAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.scwang.smartrefresh.header.WaterDropHeader.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                WaterDropHeader.this.mWaterDropView.animate().alpha(0.0f).setListener(new AnimatorListenerAdapter() { // from class: com.scwang.smartrefresh.header.WaterDropHeader.1.1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator2) {
                        WaterDropHeader.this.mWaterDropView.setVisibility(8);
                        WaterDropHeader.this.mWaterDropView.setAlpha(1.0f);
                    }
                });
            }
        });
        animatorCreateAnimator.start();
        refreshLayout.getLayout().postDelayed(new Runnable() { // from class: com.scwang.smartrefresh.header.WaterDropHeader.2
            @Override // java.lang.Runnable
            public void run() {
                WaterDropHeader waterDropHeader = WaterDropHeader.this;
                waterDropHeader.mProgressDegree = (waterDropHeader.mProgressDegree + 30) % SpatialRelationUtil.A_CIRCLE_DEGREE;
                WaterDropHeader.this.invalidate();
                if (WaterDropHeader.this.mState == RefreshState.Refreshing) {
                    refreshLayout.getLayout().postDelayed(this, 100L);
                }
            }
        }, 100L);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void setPrimaryColors(int... iArr) {
        if (iArr.length > 0) {
            this.mWaterDropView.setIndicatorColor(iArr[0]);
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public SpinnerStyle getSpinnerStyle() {
        return SpinnerStyle.Scale;
    }
}
