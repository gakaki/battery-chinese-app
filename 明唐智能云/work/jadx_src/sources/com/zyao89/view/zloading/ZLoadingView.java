package com.zyao89.view.zloading;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import androidx.core.view.ViewCompat;

/* JADX INFO: loaded from: classes2.dex */
public class ZLoadingView extends ImageView {
    protected ZLoadingBuilder mZLoadingBuilder;
    private ZLoadingDrawable mZLoadingDrawable;

    public ZLoadingView(Context context) {
        this(context, null);
    }

    public ZLoadingView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, -1);
    }

    public ZLoadingView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context, attributeSet);
    }

    private void init(Context context, AttributeSet attributeSet) {
        try {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ZLoadingView);
            int i = typedArrayObtainStyledAttributes.getInt(R.styleable.ZLoadingView_z_type, 0);
            int color = typedArrayObtainStyledAttributes.getColor(R.styleable.ZLoadingView_z_color, ViewCompat.MEASURED_STATE_MASK);
            typedArrayObtainStyledAttributes.recycle();
            setLoadingBuilder(Z_TYPE.values()[i]);
            setColorFilter(color);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setLoadingBuilder(Z_TYPE z_type) {
        this.mZLoadingBuilder = z_type.newInstance();
        ZLoadingDrawable zLoadingDrawable = new ZLoadingDrawable(this.mZLoadingBuilder);
        this.mZLoadingDrawable = zLoadingDrawable;
        zLoadingDrawable.initParams(getContext());
        setImageDrawable(this.mZLoadingDrawable);
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        startAnimation();
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        stopAnimation();
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        if (i == 0 && getVisibility() == 0) {
            startAnimation();
        } else {
            stopAnimation();
        }
    }

    private void startAnimation() {
        ZLoadingDrawable zLoadingDrawable = this.mZLoadingDrawable;
        if (zLoadingDrawable != null) {
            zLoadingDrawable.start();
        }
    }

    private void stopAnimation() {
        ZLoadingDrawable zLoadingDrawable = this.mZLoadingDrawable;
        if (zLoadingDrawable != null) {
            zLoadingDrawable.stop();
        }
    }
}
