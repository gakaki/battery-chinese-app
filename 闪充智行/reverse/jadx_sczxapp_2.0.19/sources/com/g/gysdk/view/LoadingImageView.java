package com.g.gysdk.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.LinearInterpolator;
import android.widget.ImageView;
import com.g.gysdk.R;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class LoadingImageView extends ImageView {
    private Animation a;
    private LinearInterpolator b;

    public LoadingImageView(Context context) {
        super(context);
        this.a = null;
        this.b = null;
        a();
    }

    public LoadingImageView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.a = null;
        this.b = null;
        a();
    }

    public LoadingImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.a = null;
        this.b = null;
        a();
    }

    protected void a() {
        this.a = AnimationUtils.loadAnimation(getContext(), R.anim.gy_anim_loading);
        LinearInterpolator linearInterpolator = new LinearInterpolator();
        this.b = linearInterpolator;
        this.a.setInterpolator(linearInterpolator);
    }

    public void b() {
        setVisibility(0);
        startAnimation(this.a);
    }

    public void c() {
        setVisibility(8);
        clearAnimation();
    }
}
