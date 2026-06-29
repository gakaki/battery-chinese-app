package io.dcloud.sdk.base.dcloud;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.renderscript.Allocation;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import android.view.View;
import io.dcloud.sdk.base.dcloud.ADHandler;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.g */
/* JADX INFO: loaded from: classes.dex */
public class C2629g extends View {

    /* JADX INFO: renamed from: a */
    Bitmap f7003a;

    /* JADX INFO: renamed from: b */
    int f7004b;

    /* JADX INFO: renamed from: c */
    int f7005c;

    /* JADX INFO: renamed from: d */
    ADHandler.C2619e f7006d;

    /* JADX INFO: renamed from: e */
    Paint f7007e;

    /* JADX INFO: renamed from: f */
    Rect f7008f;

    /* JADX INFO: renamed from: g */
    RectF f7009g;

    /* JADX INFO: renamed from: h */
    Bitmap f7010h;

    /* JADX INFO: renamed from: i */
    RectF f7011i;

    public C2629g(Context context, Bitmap bitmap, ADHandler.C2619e c2619e) {
        super(context);
        this.f7003a = null;
        this.f7004b = 0;
        this.f7005c = 0;
        this.f7006d = null;
        this.f7007e = new Paint();
        this.f7008f = null;
        this.f7009g = null;
        this.f7010h = null;
        this.f7011i = null;
        this.f7003a = bitmap;
        this.f7006d = c2619e;
    }

    /* JADX INFO: renamed from: a */
    private void m7318a(Canvas canvas) {
        float height = this.f7003a.getHeight();
        float width = this.f7003a.getWidth();
        float height2 = getHeight() > 0 ? getHeight() : canvas.getHeight();
        float width2 = getWidth() > 0 ? getWidth() : canvas.getWidth();
        float f = height / width;
        float f2 = (height2 / width2) - f;
        if (f2 <= 0.15d) {
            this.f7009g = new RectF(0.0f, 0.0f, width2, height2);
            return;
        }
        float f3 = (height2 - (f * width2)) / 2.0f;
        this.f7009g = new RectF(0.0f, f3, width2, height2 - f3);
        if (this.f7011i == null) {
            int i = (int) width;
            int i2 = (int) height;
            this.f7010h = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
            Canvas canvas2 = new Canvas(this.f7010h);
            canvas2.drawBitmap(this.f7003a, new Rect(0, 0, i, i2), new Rect(0, 0, i, i2), new Paint());
            canvas2.drawColor(m7319b(this.f7003a) >= 128 ? 1711276032 : 1728053247);
            float f4 = (f2 * width) / 2.0f;
            this.f7011i = new RectF(-f4, 0.0f, width2 + f4, height2);
            m7317a(this.f7010h);
        }
    }

    /* JADX INFO: renamed from: b */
    public int m7319b(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < width; i3++) {
            for (int i4 = 0; i4 < height; i4++) {
                i2++;
                int pixel = bitmap.getPixel(i3, i4);
                double d = i;
                double d2 = (((-16711681) | pixel) >> 16) & 255;
                Double.isNaN(d2);
                Double.isNaN(d);
                double d3 = (((-65281) | pixel) >> 8) & 255;
                Double.isNaN(d3);
                double d4 = (pixel | (-256)) & 255;
                Double.isNaN(d4);
                i = (int) (d + (d2 * 0.299d) + (d3 * 0.587d) + (d4 * 0.114d));
            }
        }
        return i / i2;
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f7010h = null;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Bitmap bitmap = this.f7003a;
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        m7318a(canvas);
        Bitmap bitmap2 = this.f7010h;
        if (bitmap2 != null) {
            canvas.drawBitmap(bitmap2, this.f7008f, this.f7011i, this.f7007e);
        }
        canvas.drawBitmap(this.f7003a, this.f7008f, this.f7009g, this.f7007e);
    }

    /* JADX INFO: renamed from: a */
    private void m7317a(Bitmap bitmap) {
        RenderScript renderScriptCreate = RenderScript.create(getContext());
        Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmap);
        ScriptIntrinsicBlur scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, allocationCreateFromBitmap.getElement());
        scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
        scriptIntrinsicBlurCreate.setRadius(20.0f);
        scriptIntrinsicBlurCreate.forEach(allocationCreateFromBitmap);
        allocationCreateFromBitmap.copyTo(bitmap);
        renderScriptCreate.destroy();
    }
}
