package com.scwang.smartrefresh.header.fungame;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.scwang.smartrefresh.layout.api.RefreshContent;
import com.scwang.smartrefresh.layout.api.RefreshHeader;
import com.scwang.smartrefresh.layout.api.RefreshKernel;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.constant.RefreshState;
import com.scwang.smartrefresh.layout.constant.SpinnerStyle;

/* JADX INFO: loaded from: classes2.dex */
public class FunGameBase extends FrameLayout implements RefreshHeader {
    boolean enableLoadmore;
    protected int mHeaderHeight;
    protected boolean mIsFinish;
    protected boolean mLastFinish;
    protected boolean mManualOperation;
    protected int mOffset;
    protected RefreshContent mRefreshContent;
    protected RefreshKernel mRefreshKernel;
    protected int mScreenHeightPixels;
    protected RefreshState mState;
    protected float mTouchY;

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

    protected void onManualOperationMove(float f, int i, int i2, int i3) {
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void setPrimaryColors(int... iArr) {
    }

    public FunGameBase(Context context) {
        super(context);
        initView(context);
    }

    public FunGameBase(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        initView(context);
    }

    public FunGameBase(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        initView(context);
    }

    public FunGameBase(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        initView(context);
    }

    private void initView(Context context) {
        this.mScreenHeightPixels = context.getResources().getDisplayMetrics().heightPixels;
    }

    @Override // android.view.View
    public void setTranslationY(float f) {
        if (isInEditMode()) {
            return;
        }
        super.setTranslationY(f);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return this.mState == RefreshState.Refreshing || super.onInterceptTouchEvent(motionEvent);
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x00a0  */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean onTouchEvent(android.view.MotionEvent r16) {
        /*
            r15 = this;
            r0 = r15
            com.scwang.smartrefresh.layout.constant.RefreshState r1 = r0.mState
            com.scwang.smartrefresh.layout.constant.RefreshState r2 = com.scwang.smartrefresh.layout.constant.RefreshState.Refreshing
            if (r1 == r2) goto L13
            com.scwang.smartrefresh.layout.constant.RefreshState r1 = r0.mState
            com.scwang.smartrefresh.layout.constant.RefreshState r2 = com.scwang.smartrefresh.layout.constant.RefreshState.RefreshFinish
            if (r1 != r2) goto Le
            goto L13
        Le:
            boolean r1 = super.onTouchEvent(r16)
            return r1
        L13:
            boolean r1 = r0.mManualOperation
            if (r1 != 0) goto L1a
            r15.onManualOperationStart()
        L1a:
            int r1 = r16.getAction()
            r1 = r1 & 255(0xff, float:3.57E-43)
            r3 = 1
            if (r1 == 0) goto Lab
            if (r1 == r3) goto L95
            r4 = 3
            r5 = 2
            if (r1 == r5) goto L2d
            if (r1 == r4) goto L95
            goto Lb7
        L2d:
            float r1 = r16.getRawY()
            float r6 = r0.mTouchY
            float r1 = r1 - r6
            r6 = 0
            r7 = 4636737291354636288(0x4059000000000000, double:100.0)
            r11 = 4602678819172646912(0x3fe0000000000000, double:0.5)
            r13 = 0
            int r6 = (r1 > r6 ? 1 : (r1 == r6 ? 0 : -1))
            if (r6 < 0) goto L69
            int r6 = r0.mHeaderHeight
            int r6 = r6 * 2
            double r2 = (double) r6
            int r6 = r0.mScreenHeightPixels
            int r6 = r6 * 2
            int r6 = r6 / r4
            double r4 = (double) r6
            double r9 = (double) r1
            double r9 = r9 * r11
            double r9 = java.lang.Math.max(r13, r9)
            double r11 = -r9
            double r11 = r11 / r4
            double r4 = java.lang.Math.pow(r7, r11)
            r6 = 4607182418800017408(0x3ff0000000000000, double:1.0)
            double r4 = r6 - r4
            double r2 = r2 * r4
            double r1 = java.lang.Math.min(r2, r9)
            com.scwang.smartrefresh.layout.api.RefreshKernel r3 = r0.mRefreshKernel
            int r1 = (int) r1
            r2 = 0
            r3.moveSpinner(r1, r2)
            goto La9
        L69:
            int r2 = r0.mHeaderHeight
            int r2 = r2 * 2
            double r2 = (double) r2
            int r6 = r0.mScreenHeightPixels
            int r6 = r6 * 2
            int r6 = r6 / r4
            double r4 = (double) r6
            double r9 = (double) r1
            double r9 = r9 * r11
            double r9 = java.lang.Math.min(r13, r9)
            double r9 = -r9
            double r11 = -r9
            double r11 = r11 / r4
            double r4 = java.lang.Math.pow(r7, r11)
            r6 = 4607182418800017408(0x3ff0000000000000, double:1.0)
            double r4 = r6 - r4
            double r2 = r2 * r4
            double r1 = java.lang.Math.min(r2, r9)
            double r1 = -r1
            com.scwang.smartrefresh.layout.api.RefreshKernel r3 = r0.mRefreshKernel
            int r1 = (int) r1
            r2 = 0
            r3.moveSpinner(r1, r2)
            goto La9
        L95:
            r15.onManualOperationRelease()
            r1 = -1082130432(0xffffffffbf800000, float:-1.0)
            r0.mTouchY = r1
            boolean r1 = r0.mIsFinish
            if (r1 == 0) goto La9
            com.scwang.smartrefresh.layout.api.RefreshKernel r1 = r0.mRefreshKernel
            int r2 = r0.mHeaderHeight
            r3 = 1
            r1.moveSpinner(r2, r3)
            goto Lb7
        La9:
            r3 = 1
            goto Lb7
        Lab:
            float r1 = r16.getRawY()
            r0.mTouchY = r1
            com.scwang.smartrefresh.layout.api.RefreshKernel r1 = r0.mRefreshKernel
            r2 = 0
            r1.moveSpinner(r2, r3)
        Lb7:
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.scwang.smartrefresh.header.fungame.FunGameBase.onTouchEvent(android.view.MotionEvent):boolean");
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.mRefreshKernel = null;
        this.mRefreshContent = null;
    }

    protected void onManualOperationStart() {
        if (this.mManualOperation) {
            return;
        }
        this.mManualOperation = true;
        this.mRefreshContent = this.mRefreshKernel.getRefreshContent();
        this.enableLoadmore = this.mRefreshKernel.getRefreshLayout().isEnableLoadmore();
        this.mRefreshKernel.getRefreshLayout().setEnableLoadmore(false);
        View view = this.mRefreshContent.getView();
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        marginLayoutParams.topMargin += this.mHeaderHeight;
        view.setLayoutParams(marginLayoutParams);
    }

    protected void onManualOperationRelease() {
        if (this.mIsFinish) {
            this.mManualOperation = false;
            this.mRefreshKernel.getRefreshLayout().setEnableLoadmore(this.enableLoadmore);
            if (this.mTouchY != -1.0f) {
                onFinish(this.mRefreshKernel.getRefreshLayout(), this.mLastFinish);
                this.mRefreshKernel.setStateRefresingFinish();
                this.mRefreshKernel.animSpinner(0);
            } else {
                this.mRefreshKernel.moveSpinner(this.mHeaderHeight, true);
            }
            View view = this.mRefreshContent.getView();
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
            marginLayoutParams.topMargin -= this.mHeaderHeight;
            view.setLayoutParams(marginLayoutParams);
            return;
        }
        this.mRefreshKernel.moveSpinner(0, true);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshHeader
    public void onPullingDown(float f, int i, int i2, int i3) {
        if (this.mManualOperation) {
            onManualOperationMove(f, i, i2, i3);
        } else {
            this.mOffset = i;
            setTranslationY(i - this.mHeaderHeight);
        }
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshHeader
    public void onReleasing(float f, int i, int i2, int i3) {
        onPullingDown(f, i, i2, i3);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onStartAnimator(RefreshLayout refreshLayout, int i, int i2) {
        this.mIsFinish = false;
    }

    @Override // com.scwang.smartrefresh.layout.listener.OnStateChangedListener
    public void onStateChanged(RefreshLayout refreshLayout, RefreshState refreshState, RefreshState refreshState2) {
        this.mState = refreshState2;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onInitialized(RefreshKernel refreshKernel, int i, int i2) {
        this.mRefreshKernel = refreshKernel;
        this.mHeaderHeight = i;
        setTranslationY(this.mOffset - i);
        refreshKernel.requestHeaderNeedTouchEventWhenRefreshing(true);
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public int onFinish(RefreshLayout refreshLayout, boolean z) {
        this.mLastFinish = z;
        if (!this.mIsFinish) {
            this.mIsFinish = true;
            if (this.mManualOperation) {
                if (this.mTouchY != -1.0f) {
                    return Integer.MAX_VALUE;
                }
                onManualOperationRelease();
                onFinish(refreshLayout, z);
                return 0;
            }
        }
        return 0;
    }

    @Override // com.scwang.smartrefresh.layout.api.RefreshInternal
    public SpinnerStyle getSpinnerStyle() {
        return SpinnerStyle.MatchLayout;
    }
}
