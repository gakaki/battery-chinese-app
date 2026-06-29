package com.scwang.smartrefresh.header.fungame;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import com.scwang.smartrefresh.header.R;
import com.scwang.smartrefresh.layout.api.RefreshHeader;
import com.scwang.smartrefresh.layout.api.RefreshKernel;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.util.ColorUtils;
import com.scwang.smartrefresh.layout.util.DensityUtil;

/* JADX INFO: loaded from: classes2.dex */
public class FunGameHeader extends FunGameBase implements RefreshHeader {
    protected float DIVIDING_LINE_SIZE;
    private int bottomMaskTextSize;
    private TextView bottomMaskView;
    private String bottomMaskViewText;
    private RelativeLayout curtainReLayout;
    private int halfHitBlockHeight;
    private boolean isStart;
    private RelativeLayout maskReLayout;
    private int topMaskTextSize;
    private TextView topMaskView;
    private String topMaskViewText;

    protected void onGameStart() {
    }

    public FunGameHeader(Context context) {
        super(context);
        this.DIVIDING_LINE_SIZE = 1.0f;
        this.isStart = false;
        this.topMaskViewText = "下拉即将展开";
        this.bottomMaskViewText = "拖动控制游戏";
        this.topMaskTextSize = 16;
        this.bottomMaskTextSize = 16;
        initView(context, null);
    }

    public FunGameHeader(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.DIVIDING_LINE_SIZE = 1.0f;
        this.isStart = false;
        this.topMaskViewText = "下拉即将展开";
        this.bottomMaskViewText = "拖动控制游戏";
        this.topMaskTextSize = 16;
        this.bottomMaskTextSize = 16;
        initView(context, attributeSet);
    }

    public FunGameHeader(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.DIVIDING_LINE_SIZE = 1.0f;
        this.isStart = false;
        this.topMaskViewText = "下拉即将展开";
        this.bottomMaskViewText = "拖动控制游戏";
        this.topMaskTextSize = 16;
        this.bottomMaskTextSize = 16;
        initView(context, attributeSet);
    }

    public FunGameHeader(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.DIVIDING_LINE_SIZE = 1.0f;
        this.isStart = false;
        this.topMaskViewText = "下拉即将展开";
        this.bottomMaskViewText = "拖动控制游戏";
        this.topMaskTextSize = 16;
        this.bottomMaskTextSize = 16;
        initView(context, attributeSet);
    }

    private void initView(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.FunGameHeader);
        if (typedArrayObtainStyledAttributes.hasValue(R.styleable.FunGameHeader_fgvMaskTopText)) {
            this.topMaskViewText = typedArrayObtainStyledAttributes.getString(R.styleable.FunGameHeader_fgvMaskTopText);
        }
        if (typedArrayObtainStyledAttributes.hasValue(R.styleable.FunGameHeader_fgvMaskBottomText)) {
            this.bottomMaskViewText = typedArrayObtainStyledAttributes.getString(R.styleable.FunGameHeader_fgvMaskBottomText);
        }
        this.topMaskTextSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.FunGameHeader_fgvBottomTextSize, this.topMaskTextSize);
        this.bottomMaskTextSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.FunGameHeader_fgvBottomTextSize, this.bottomMaskTextSize);
        typedArrayObtainStyledAttributes.recycle();
        this.curtainReLayout = new RelativeLayout(context);
        RelativeLayout relativeLayout = new RelativeLayout(context);
        this.maskReLayout = relativeLayout;
        relativeLayout.setBackgroundColor(Color.parseColor("#3A3A3A"));
        this.topMaskView = createMaskTextView(context, this.topMaskViewText, this.topMaskTextSize, 80);
        this.bottomMaskView = createMaskTextView(context, this.bottomMaskViewText, this.bottomMaskTextSize, 48);
        this.DIVIDING_LINE_SIZE = Math.max(1, DensityUtil.dp2px(0.5f));
    }

    private TextView createMaskTextView(Context context, String str, int i, int i2) {
        TextView textView = new TextView(context);
        textView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        textView.setBackgroundColor(-1);
        textView.setGravity(i2 | 1);
        textView.setTextSize(2, i);
        textView.setText(str);
        return textView;
    }

    private void coverMaskView() {
        if (getChildCount() >= 2 || isInEditMode()) {
            return;
        }
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, this.mHeaderHeight);
        addView(this.maskReLayout, layoutParams);
        addView(this.curtainReLayout, layoutParams);
        this.halfHitBlockHeight = (int) (this.mHeaderHeight * 0.5f);
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-1, this.halfHitBlockHeight);
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(-1, this.halfHitBlockHeight);
        layoutParams3.topMargin = this.mHeaderHeight - this.halfHitBlockHeight;
        this.curtainReLayout.addView(this.topMaskView, layoutParams2);
        this.curtainReLayout.addView(this.bottomMaskView, layoutParams3);
    }

    private void doStart(long j) {
        TextView textView = this.topMaskView;
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(textView, "translationY", textView.getTranslationY(), -this.halfHitBlockHeight);
        TextView textView2 = this.bottomMaskView;
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(textView2, "translationY", textView2.getTranslationY(), this.halfHitBlockHeight);
        RelativeLayout relativeLayout = this.maskReLayout;
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(relativeLayout, "alpha", relativeLayout.getAlpha(), 0.0f);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.play(objectAnimatorOfFloat).with(objectAnimatorOfFloat2).with(objectAnimatorOfFloat3);
        animatorSet.setDuration(800L);
        animatorSet.setStartDelay(j);
        animatorSet.start();
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.scwang.smartrefresh.header.fungame.FunGameHeader.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                FunGameHeader.this.topMaskView.setVisibility(8);
                FunGameHeader.this.bottomMaskView.setVisibility(8);
                FunGameHeader.this.maskReLayout.setVisibility(8);
                FunGameHeader.this.onGameStart();
            }
        });
    }

    public void postStart() {
        if (this.isStart) {
            return;
        }
        doStart(200L);
        this.isStart = true;
    }

    public void postEnd() {
        this.isStart = false;
        TextView textView = this.topMaskView;
        textView.setTranslationY(textView.getTranslationY() + this.halfHitBlockHeight);
        TextView textView2 = this.bottomMaskView;
        textView2.setTranslationY(textView2.getTranslationY() - this.halfHitBlockHeight);
        this.maskReLayout.setAlpha(1.0f);
        this.topMaskView.setVisibility(0);
        this.bottomMaskView.setVisibility(0);
        this.maskReLayout.setVisibility(0);
    }

    public void setTopMaskViewText(String str) {
        this.topMaskViewText = str;
        this.topMaskView.setText(str);
    }

    public void setBottomMaskViewText(String str) {
        this.bottomMaskViewText = str;
        this.bottomMaskView.setText(str);
    }

    @Override // com.scwang.smartrefresh.header.fungame.FunGameBase, com.scwang.smartrefresh.layout.api.RefreshInternal
    public void setPrimaryColors(int... iArr) {
        super.setPrimaryColors(iArr);
        if (iArr.length > 0) {
            this.topMaskView.setTextColor(iArr[0]);
            this.bottomMaskView.setTextColor(iArr[0]);
            if (iArr.length > 1) {
                this.maskReLayout.setBackgroundColor(ColorUtils.setAlphaComponent(iArr[1], 200));
                this.topMaskView.setBackgroundColor(ColorUtils.setAlphaComponent(iArr[1], 200));
                this.bottomMaskView.setBackgroundColor(ColorUtils.setAlphaComponent(iArr[1], 200));
            }
        }
    }

    @Override // com.scwang.smartrefresh.header.fungame.FunGameBase, com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onInitialized(RefreshKernel refreshKernel, int i, int i2) {
        super.onInitialized(refreshKernel, i, i2);
        coverMaskView();
    }

    @Override // com.scwang.smartrefresh.header.fungame.FunGameBase, com.scwang.smartrefresh.layout.api.RefreshInternal
    public void onStartAnimator(RefreshLayout refreshLayout, int i, int i2) {
        super.onStartAnimator(refreshLayout, i, i2);
        postStart();
    }

    @Override // com.scwang.smartrefresh.header.fungame.FunGameBase, com.scwang.smartrefresh.layout.api.RefreshInternal
    public int onFinish(RefreshLayout refreshLayout, boolean z) {
        if (!this.mManualOperation) {
            postEnd();
        }
        return super.onFinish(refreshLayout, z);
    }
}
