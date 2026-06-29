package io.dcloud.feature.gallery.imageedit.view;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.RadioButton;
import io.dcloud.base.C1853R;

/* JADX INFO: loaded from: classes2.dex */
public class IMGColorRadio extends RadioButton implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: a */
    private int f5748a;

    /* JADX INFO: renamed from: b */
    private int f5749b;

    /* JADX INFO: renamed from: c */
    private float f5750c;

    /* JADX INFO: renamed from: d */
    private ValueAnimator f5751d;

    /* JADX INFO: renamed from: e */
    private Paint f5752e;

    public IMGColorRadio(Context context) {
        this(context, null, 0);
    }

    /* JADX INFO: renamed from: a */
    private float m6064a(float f) {
        return f * ((this.f5750c * 0.120000005f) + 0.6f);
    }

    /* JADX INFO: renamed from: a */
    private void m6065a(Context context, AttributeSet attributeSet, int i) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, C1853R.styleable.IMGColorRadio);
        this.f5748a = typedArrayObtainStyledAttributes.getColor(C1853R.styleable.IMGColorRadio_image_color, -1);
        this.f5749b = typedArrayObtainStyledAttributes.getColor(C1853R.styleable.IMGColorRadio_image_stroke_color, -1);
        typedArrayObtainStyledAttributes.recycle();
        setButtonDrawable((Drawable) null);
        this.f5752e.setColor(this.f5748a);
        this.f5752e.setStrokeWidth(5.0f);
    }

    /* JADX INFO: renamed from: b */
    private float m6066b(float f) {
        return f * ((this.f5750c * 0.29999995f) + 0.6f);
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        super.draw(canvas);
        float width = getWidth() / 2.0f;
        float height = getHeight() / 2.0f;
        float fMin = Math.min(width, height);
        canvas.save();
        this.f5752e.setColor(this.f5748a);
        this.f5752e.setStyle(Paint.Style.FILL);
        canvas.drawCircle(width, height, m6064a(fMin), this.f5752e);
        this.f5752e.setColor(this.f5749b);
        this.f5752e.setStyle(Paint.Style.STROKE);
        canvas.drawCircle(width, height, m6066b(fMin), this.f5752e);
        canvas.restore();
    }

    public int getColor() {
        return this.f5748a;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        this.f5750c = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        invalidate();
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z) {
        boolean z2 = z != isChecked();
        super.setChecked(z);
        if (z2) {
            ValueAnimator animator = getAnimator();
            if (z) {
                animator.start();
            } else {
                animator.reverse();
            }
        }
    }

    public IMGColorRadio(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5748a = -1;
        this.f5749b = -1;
        this.f5750c = 0.0f;
        this.f5752e = new Paint(1);
        m6065a(context, attributeSet, 0);
    }

    private ValueAnimator getAnimator() {
        if (this.f5751d == null) {
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.f5751d = valueAnimatorOfFloat;
            valueAnimatorOfFloat.addUpdateListener(this);
            this.f5751d.setDuration(200L);
            this.f5751d.setInterpolator(new AccelerateDecelerateInterpolator());
        }
        return this.f5751d;
    }

    public void setColor(int i) {
        this.f5748a = i;
        this.f5752e.setColor(i);
    }

    public IMGColorRadio(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f5748a = -1;
        this.f5749b = -1;
        this.f5750c = 0.0f;
        this.f5752e = new Paint(1);
        m6065a(context, attributeSet, i);
    }
}
