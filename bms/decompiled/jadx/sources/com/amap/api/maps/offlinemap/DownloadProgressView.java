package com.amap.api.maps.offlinemap;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.view.View;
import com.amap.api.map3d.C0896R;

/* JADX INFO: loaded from: classes.dex */
public class DownloadProgressView extends View {

    /* JADX INFO: renamed from: a */
    private String f3085a;

    /* JADX INFO: renamed from: b */
    private int f3086b;

    /* JADX INFO: renamed from: c */
    private int f3087c;

    /* JADX INFO: renamed from: d */
    private float f3088d;

    /* JADX INFO: renamed from: e */
    private float f3089e;

    /* JADX INFO: renamed from: f */
    private TextPaint f3090f;

    /* JADX INFO: renamed from: g */
    private TextPaint f3091g;

    /* JADX INFO: renamed from: h */
    private float f3092h;

    /* JADX INFO: renamed from: i */
    private float f3093i;

    public DownloadProgressView(Context context) {
        super(context);
        this.f3086b = -65536;
        this.f3087c = -65536;
        this.f3088d = 0.0f;
        this.f3089e = 0.6f;
        m3929a(null, 0);
    }

    public DownloadProgressView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3086b = -65536;
        this.f3087c = -65536;
        this.f3088d = 0.0f;
        this.f3089e = 0.6f;
        m3929a(attributeSet, 0);
    }

    public DownloadProgressView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f3086b = -65536;
        this.f3087c = -65536;
        this.f3088d = 0.0f;
        this.f3089e = 0.6f;
        m3929a(attributeSet, i);
    }

    /* JADX INFO: renamed from: a */
    private void m3929a(AttributeSet attributeSet, int i) {
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, C0896R.styleable.f2967a, i, 0);
        this.f3085a = typedArrayObtainStyledAttributes.getString(0);
        this.f3086b = typedArrayObtainStyledAttributes.getColor(3, this.f3086b);
        this.f3088d = typedArrayObtainStyledAttributes.getDimension(1, this.f3088d);
        this.f3087c = typedArrayObtainStyledAttributes.getColor(2, this.f3087c);
        typedArrayObtainStyledAttributes.recycle();
        TextPaint textPaint = new TextPaint();
        this.f3090f = textPaint;
        textPaint.setFlags(1);
        this.f3090f.setTextAlign(Paint.Align.RIGHT);
        TextPaint textPaint2 = new TextPaint();
        this.f3091g = textPaint2;
        textPaint2.setStyle(Paint.Style.FILL);
        m3928a();
    }

    /* JADX INFO: renamed from: a */
    private void m3928a() {
        this.f3090f.setTextSize(this.f3088d);
        this.f3090f.setColor(this.f3086b);
        this.f3091g.setColor(this.f3087c);
        this.f3092h = this.f3090f.measureText(this.f3085a);
        this.f3093i = this.f3090f.getFontMetrics().bottom;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = getPaddingRight();
        int paddingBottom = getPaddingBottom();
        int width = (getWidth() - paddingLeft) - paddingRight;
        int height = (getHeight() - paddingTop) - paddingBottom;
        double d = height * 0.8f;
        float f = width;
        double d2 = this.f3089e * f;
        Double.isNaN(d);
        String str = String.valueOf((int) (this.f3089e * 100.0f)) + "%";
        canvas.drawRect(new Rect(0, (int) d, (int) (f * this.f3089e), height), this.f3091g);
        canvas.drawText(str, (int) d2, (int) (d - 3.0d), this.f3090f);
    }

    public void setProgress(int i) {
        if (i > 100 || i < 0) {
            return;
        }
        this.f3089e = i / 100.0f;
        invalidate();
    }
}
