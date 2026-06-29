package com.mtxny.ibms.recyclerview_fastscroll.views;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import androidx.core.view.ViewCompat;
import androidx.interpolator.view.animation.FastOutLinearInInterpolator;
import androidx.interpolator.view.animation.LinearOutSlowInInterpolator;
import androidx.recyclerview.widget.RecyclerView;
import com.mtxny.ibms.R;
import com.mtxny.ibms.recyclerview_fastscroll.interfaces.OnFastScrollStateChangeListener;
import com.mtxny.ibms.recyclerview_fastscroll.utils.Utils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes2.dex */
public class FastScroller {
    private static final int DEFAULT_AUTO_HIDE_DELAY = 1500;
    private boolean mAnimatingShow;
    private Animator mAutoHideAnimator;
    private int mAutoHideDelay;
    private boolean mAutoHideEnabled;
    private final Runnable mHideRunnable;
    private boolean mIsDragging;
    private int mLastY;
    private FastScrollPopup mPopup;
    private FastScrollRecyclerView mRecyclerView;
    private Paint mThumb;
    private int mThumbActiveColor;
    private int mThumbHeight;
    private int mThumbInactiveColor;
    private boolean mThumbInactiveState;
    private int mThumbWidth;
    private int mTouchInset;
    private int mTouchOffset;
    private int mTouchSlop;
    private Paint mTrack;
    private int mTrackWidth;
    private Rect mTmpRect = new Rect();
    private Rect mInvalidateRect = new Rect();
    private Rect mInvalidateTmpRect = new Rect();
    private Point mThumbPosition = new Point(-1, -1);
    private Point mOffset = new Point(0, 0);
    RectF rect = new RectF();

    public @interface PopupPosition {
        public static final int ADJACENT = 0;
        public static final int CENTER = 1;
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface PopupTextVerticalAlignmentMode {
        public static final int FONT_METRICS = 1;
        public static final int TEXT_BOUNDS = 0;
    }

    public FastScroller(Context context, FastScrollRecyclerView fastScrollRecyclerView, AttributeSet attributeSet) {
        this.mAutoHideDelay = DEFAULT_AUTO_HIDE_DELAY;
        this.mAutoHideEnabled = true;
        this.mThumbInactiveColor = 2030043136;
        Resources resources = context.getResources();
        this.mRecyclerView = fastScrollRecyclerView;
        this.mPopup = new FastScrollPopup(resources, fastScrollRecyclerView);
        this.mThumbHeight = Utils.toPixels(resources, 52.0f);
        this.mThumbWidth = Utils.toPixels(resources, 14.0f);
        this.mTrackWidth = Utils.toPixels(resources, 12.0f);
        this.mTouchInset = Utils.toPixels(resources, -24.0f);
        this.mThumb = new Paint(1);
        this.mTrack = new Paint(1);
        this.mTouchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, R.styleable.FastScrollRecyclerView, 0, 0);
        try {
            this.mAutoHideEnabled = typedArrayObtainStyledAttributes.getBoolean(0, true);
            this.mAutoHideDelay = typedArrayObtainStyledAttributes.getInteger(1, DEFAULT_AUTO_HIDE_DELAY);
            this.mThumbInactiveState = typedArrayObtainStyledAttributes.getBoolean(2, true);
            this.mThumbActiveColor = typedArrayObtainStyledAttributes.getColor(9, 2030043136);
            this.mThumbInactiveColor = typedArrayObtainStyledAttributes.getColor(11, 2030043136);
            int color = typedArrayObtainStyledAttributes.getColor(13, 671088640);
            int color2 = typedArrayObtainStyledAttributes.getColor(4, ViewCompat.MEASURED_STATE_MASK);
            int color3 = typedArrayObtainStyledAttributes.getColor(6, -1);
            int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, Utils.toScreenPixels(resources, 32.0f));
            int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, Utils.toPixels(resources, 62.0f));
            int integer = typedArrayObtainStyledAttributes.getInteger(8, 0);
            int integer2 = typedArrayObtainStyledAttributes.getInteger(5, 0);
            this.mThumbWidth = typedArrayObtainStyledAttributes.getDimensionPixelSize(12, this.mThumbWidth);
            this.mTrackWidth = typedArrayObtainStyledAttributes.getDimensionPixelSize(14, this.mTrackWidth);
            this.mTrack.setColor(color);
            this.mThumb.setColor(this.mThumbInactiveState ? this.mThumbInactiveColor : this.mThumbActiveColor);
            this.mPopup.setBgColor(color2);
            this.mPopup.setTextColor(color3);
            this.mPopup.setTextSize(dimensionPixelSize);
            this.mPopup.setBackgroundSize(dimensionPixelSize2);
            this.mPopup.setPopupTextVerticalAlignmentMode(integer);
            this.mPopup.setPopupPosition(integer2);
            typedArrayObtainStyledAttributes.recycle();
            this.mHideRunnable = new Runnable() { // from class: com.mtxny.ibms.recyclerview_fastscroll.views.FastScroller.1
                @Override // java.lang.Runnable
                public void run() {
                    if (FastScroller.this.mIsDragging) {
                        return;
                    }
                    if (FastScroller.this.mAutoHideAnimator != null) {
                        FastScroller.this.mAutoHideAnimator.cancel();
                    }
                    FastScroller fastScroller = FastScroller.this;
                    int[] iArr = new int[1];
                    iArr[0] = (Utils.isRtl(fastScroller.mRecyclerView.getResources()) ? -1 : 1) * FastScroller.this.getWidth();
                    fastScroller.mAutoHideAnimator = ObjectAnimator.ofInt(fastScroller, "offsetX", iArr);
                    FastScroller.this.mAutoHideAnimator.setInterpolator(new FastOutLinearInInterpolator());
                    FastScroller.this.mAutoHideAnimator.setDuration(200L);
                    FastScroller.this.mAutoHideAnimator.start();
                }
            };
            this.mRecyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.mtxny.ibms.recyclerview_fastscroll.views.FastScroller.2
                @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
                public void onScrolled(RecyclerView recyclerView, int i, int i2) {
                    super.onScrolled(recyclerView, i, i2);
                    if (FastScroller.this.mRecyclerView.isInEditMode()) {
                        return;
                    }
                    FastScroller.this.show();
                }
            });
            if (this.mAutoHideEnabled) {
                postAutoHideDelayed();
            }
        } catch (Throwable th) {
            typedArrayObtainStyledAttributes.recycle();
            throw th;
        }
    }

    public int getThumbHeight() {
        return this.mThumbHeight;
    }

    public int getWidth() {
        return Math.max(this.mTrackWidth, this.mThumbWidth);
    }

    public boolean isDragging() {
        return this.mIsDragging;
    }

    public void handleTouchEvent(MotionEvent motionEvent, int i, int i2, int i3, OnFastScrollStateChangeListener onFastScrollStateChangeListener) {
        int action = motionEvent.getAction();
        int y = (int) motionEvent.getY();
        if (action == 0) {
            if (isNearPoint(i, i2)) {
                this.mTouchOffset = i2 - this.mThumbPosition.y;
                return;
            }
            return;
        }
        if (action != 1) {
            if (action == 2) {
                if (!this.mIsDragging && isNearPoint(i, i2) && Math.abs(y - i2) > this.mTouchSlop) {
                    this.mRecyclerView.getParent().requestDisallowInterceptTouchEvent(true);
                    this.mIsDragging = true;
                    this.mTouchOffset += i3 - i2;
                    this.mPopup.animateVisibility(true);
                    if (onFastScrollStateChangeListener != null) {
                        onFastScrollStateChangeListener.onFastScrollStart();
                    }
                    if (this.mThumbInactiveState) {
                        this.mThumb.setColor(this.mThumbActiveColor);
                    }
                }
                if (this.mIsDragging) {
                    int i4 = this.mLastY;
                    if (i4 == 0 || Math.abs(i4 - y) >= this.mTouchSlop) {
                        this.mLastY = y;
                        boolean zIsLayoutManagerReversed = this.mRecyclerView.isLayoutManagerReversed();
                        float fMax = Math.max(0, Math.min(r7, y - this.mTouchOffset)) / (this.mRecyclerView.getHeight() - this.mThumbHeight);
                        if (zIsLayoutManagerReversed) {
                            fMax = 1.0f - fMax;
                        }
                        this.mPopup.setSectionName(this.mRecyclerView.scrollToPositionAtProgress(fMax));
                        this.mPopup.animateVisibility(!r5.isEmpty());
                        FastScrollRecyclerView fastScrollRecyclerView = this.mRecyclerView;
                        fastScrollRecyclerView.invalidate(this.mPopup.updateFastScrollerBounds(fastScrollRecyclerView, this.mThumbPosition.y));
                        return;
                    }
                    return;
                }
                return;
            }
            if (action != 3) {
                return;
            }
        }
        this.mTouchOffset = 0;
        this.mLastY = 0;
        if (this.mIsDragging) {
            this.mIsDragging = false;
            this.mPopup.animateVisibility(false);
            if (onFastScrollStateChangeListener != null) {
                onFastScrollStateChangeListener.onFastScrollStop();
            }
        }
        if (this.mThumbInactiveState) {
            this.mThumb.setColor(this.mThumbInactiveColor);
        }
    }

    public void draw(Canvas canvas) {
        if (this.mThumbPosition.x < 0 || this.mThumbPosition.y < 0) {
            return;
        }
        RectF rectF = this.rect;
        float f = this.mThumbPosition.x + this.mOffset.x + (this.mThumbWidth - this.mTrackWidth);
        float paddingTop = this.mOffset.y + this.mRecyclerView.getPaddingTop();
        int i = this.mThumbPosition.x + this.mOffset.x;
        int i2 = this.mTrackWidth;
        rectF.set(f, paddingTop, i + i2 + (this.mThumbWidth - i2), (this.mRecyclerView.getHeight() + this.mOffset.y) - this.mRecyclerView.getPaddingBottom());
        RectF rectF2 = this.rect;
        int i3 = this.mTrackWidth;
        canvas.drawRoundRect(rectF2, i3, i3, this.mTrack);
        RectF rectF3 = this.rect;
        float f2 = this.mThumbPosition.x + this.mOffset.x + ((this.mThumbWidth - this.mTrackWidth) / 2);
        float f3 = this.mThumbPosition.y + this.mOffset.y;
        int i4 = this.mThumbPosition.x + this.mOffset.x;
        int i5 = this.mThumbWidth;
        rectF3.set(f2, f3, i4 + i5 + ((i5 - this.mTrackWidth) / 2), this.mThumbPosition.y + this.mOffset.y + this.mThumbHeight);
        RectF rectF4 = this.rect;
        int i6 = this.mThumbWidth;
        canvas.drawRoundRect(rectF4, i6, i6, this.mThumb);
        this.mPopup.draw(canvas);
    }

    private boolean isNearPoint(int i, int i2) {
        this.mTmpRect.set(this.mThumbPosition.x, this.mThumbPosition.y, this.mThumbPosition.x + this.mTrackWidth, this.mThumbPosition.y + this.mThumbHeight);
        Rect rect = this.mTmpRect;
        int i3 = this.mTouchInset;
        rect.inset(i3, i3);
        return this.mTmpRect.contains(i, i2);
    }

    public void setThumbPosition(int i, int i2) {
        if (this.mThumbPosition.x == i && this.mThumbPosition.y == i2) {
            return;
        }
        this.mInvalidateRect.set(this.mThumbPosition.x + this.mOffset.x, this.mOffset.y, this.mThumbPosition.x + this.mOffset.x + this.mTrackWidth, this.mRecyclerView.getHeight() + this.mOffset.y);
        this.mThumbPosition.set(i, i2);
        this.mInvalidateTmpRect.set(this.mThumbPosition.x + this.mOffset.x, this.mOffset.y, this.mThumbPosition.x + this.mOffset.x + this.mTrackWidth, this.mRecyclerView.getHeight() + this.mOffset.y);
        this.mInvalidateRect.union(this.mInvalidateTmpRect);
        this.mRecyclerView.invalidate(this.mInvalidateRect);
    }

    public void setOffset(int i, int i2) {
        if (this.mOffset.x == i && this.mOffset.y == i2) {
            return;
        }
        this.mInvalidateRect.set(this.mThumbPosition.x + this.mOffset.x, this.mOffset.y, this.mThumbPosition.x + this.mOffset.x + this.mTrackWidth, this.mRecyclerView.getHeight() + this.mOffset.y);
        this.mOffset.set(i, i2);
        this.mInvalidateTmpRect.set(this.mThumbPosition.x + this.mOffset.x, this.mOffset.y, this.mThumbPosition.x + this.mOffset.x + this.mTrackWidth, this.mRecyclerView.getHeight() + this.mOffset.y);
        this.mInvalidateRect.union(this.mInvalidateTmpRect);
        this.mRecyclerView.invalidate(this.mInvalidateRect);
    }

    public void setOffsetX(int i) {
        setOffset(i, this.mOffset.y);
    }

    public int getOffsetX() {
        return this.mOffset.x;
    }

    public void show() {
        if (!this.mAnimatingShow) {
            Animator animator = this.mAutoHideAnimator;
            if (animator != null) {
                animator.cancel();
            }
            ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(this, "offsetX", 0);
            this.mAutoHideAnimator = objectAnimatorOfInt;
            objectAnimatorOfInt.setInterpolator(new LinearOutSlowInInterpolator());
            this.mAutoHideAnimator.setDuration(150L);
            this.mAutoHideAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.mtxny.ibms.recyclerview_fastscroll.views.FastScroller.3
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator2) {
                    super.onAnimationCancel(animator2);
                    FastScroller.this.mAnimatingShow = false;
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator2) {
                    super.onAnimationEnd(animator2);
                    FastScroller.this.mAnimatingShow = false;
                }
            });
            this.mAnimatingShow = true;
            this.mAutoHideAnimator.start();
        }
        if (this.mAutoHideEnabled) {
            postAutoHideDelayed();
        } else {
            cancelAutoHide();
        }
    }

    protected void postAutoHideDelayed() {
        if (this.mRecyclerView != null) {
            cancelAutoHide();
            this.mRecyclerView.postDelayed(this.mHideRunnable, this.mAutoHideDelay);
        }
    }

    protected void cancelAutoHide() {
        FastScrollRecyclerView fastScrollRecyclerView = this.mRecyclerView;
        if (fastScrollRecyclerView != null) {
            fastScrollRecyclerView.removeCallbacks(this.mHideRunnable);
        }
    }

    public void setThumbColor(int i) {
        this.mThumbActiveColor = i;
        this.mThumb.setColor(i);
        this.mRecyclerView.invalidate(this.mInvalidateRect);
    }

    public void setTrackColor(int i) {
        this.mTrack.setColor(i);
        this.mRecyclerView.invalidate(this.mInvalidateRect);
    }

    public void setPopupBgColor(int i) {
        this.mPopup.setBgColor(i);
    }

    public void setPopupTextColor(int i) {
        this.mPopup.setTextColor(i);
    }

    public void setPopupTypeface(Typeface typeface) {
        this.mPopup.setTypeface(typeface);
    }

    public void setPopupTextSize(int i) {
        this.mPopup.setTextSize(i);
    }

    public void setAutoHideDelay(int i) {
        this.mAutoHideDelay = i;
        if (this.mAutoHideEnabled) {
            postAutoHideDelayed();
        }
    }

    public void setAutoHideEnabled(boolean z) {
        this.mAutoHideEnabled = z;
        if (z) {
            postAutoHideDelayed();
        } else {
            cancelAutoHide();
        }
    }

    public void setPopupPosition(int i) {
        this.mPopup.setPopupPosition(i);
    }

    public void setThumbInactiveColor(int i) {
        this.mThumbInactiveColor = i;
        enableThumbInactiveColor(true);
    }

    public void enableThumbInactiveColor(boolean z) {
        this.mThumbInactiveState = z;
        this.mThumb.setColor(z ? this.mThumbInactiveColor : this.mThumbActiveColor);
    }

    @Deprecated
    public void setThumbInactiveColor(boolean z) {
        enableThumbInactiveColor(z);
    }
}
