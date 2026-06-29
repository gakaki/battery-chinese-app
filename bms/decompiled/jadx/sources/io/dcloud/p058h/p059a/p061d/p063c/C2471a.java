package io.dcloud.p058h.p059a.p061d.p063c;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.renderscript.Allocation;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;

/* JADX INFO: renamed from: io.dcloud.h.a.d.c.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2471a extends Drawable {

    /* JADX INFO: renamed from: a */
    Paint f6331a = new Paint();

    /* JADX INFO: renamed from: b */
    RectF f6332b = null;

    /* JADX INFO: renamed from: c */
    Bitmap f6333c = null;

    /* JADX INFO: renamed from: d */
    RectF f6334d = null;

    /* JADX INFO: renamed from: e */
    Bitmap f6335e;

    /* JADX INFO: renamed from: f */
    Context f6336f;

    public C2471a(Bitmap bitmap, Context context) {
        this.f6335e = bitmap;
        this.f6336f = context;
    }

    /* JADX INFO: renamed from: a */
    private void m6529a() {
        Rect bounds = getBounds();
        float height = this.f6335e.getHeight();
        float width = this.f6335e.getWidth();
        float fHeight = bounds.height();
        float fWidth = bounds.width();
        float f = height / width;
        float f2 = (fHeight / fWidth) - f;
        if (f2 <= 0.15d) {
            this.f6332b = new RectF(0.0f, 0.0f, fWidth, fHeight);
            return;
        }
        float f3 = (fHeight - (f * fWidth)) / 2.0f;
        this.f6332b = new RectF(0.0f, f3, fWidth, fHeight - f3);
        if (this.f6334d == null) {
            this.f6333c = this.f6335e.copy(Bitmap.Config.ARGB_8888, true);
            Canvas canvas = new Canvas(this.f6333c);
            canvas.scale(0.25f, 0.25f, width / 2.0f, height / 2.0f);
            canvas.drawColor(1711276032);
            float f4 = (f2 * width) / 2.0f;
            this.f6334d = new RectF(-f4, 0.0f, fWidth + f4, fHeight);
            m6530a(this.f6333c);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Bitmap bitmap = this.f6335e;
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        if (this.f6333c == null) {
            m6529a();
        }
        Bitmap bitmap2 = this.f6333c;
        if (bitmap2 != null) {
            canvas.drawBitmap(bitmap2, (Rect) null, this.f6334d, this.f6331a);
        }
        canvas.drawBitmap(this.f6335e, (Rect) null, this.f6332b, this.f6331a);
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return 0;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    /* JADX INFO: renamed from: a */
    private void m6530a(Bitmap bitmap) {
        RenderScript renderScriptCreate = RenderScript.create(this.f6336f);
        Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmap);
        ScriptIntrinsicBlur scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, allocationCreateFromBitmap.getElement());
        scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
        scriptIntrinsicBlurCreate.setRadius(20.0f);
        scriptIntrinsicBlurCreate.forEach(allocationCreateFromBitmap);
        allocationCreateFromBitmap.copyTo(bitmap);
        renderScriptCreate.destroy();
    }
}
