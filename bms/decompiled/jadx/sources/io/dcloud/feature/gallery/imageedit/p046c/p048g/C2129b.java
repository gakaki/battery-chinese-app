package io.dcloud.feature.gallery.imageedit.p046c.p048g;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import io.dcloud.feature.gallery.imageedit.p046c.p048g.InterfaceC2128a;
import io.dcloud.feature.gallery.imageedit.p046c.p052k.C2141b;
import java.lang.reflect.Array;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.g.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2129b implements InterfaceC2128a {

    /* JADX INFO: renamed from: e */
    RectF f5707e = new RectF();

    /* JADX INFO: renamed from: f */
    RectF f5708f = new RectF();

    /* JADX INFO: renamed from: g */
    RectF f5709g = new RectF();

    /* JADX INFO: renamed from: h */
    RectF f5710h = new RectF();

    /* JADX INFO: renamed from: i */
    RectF f5711i = new RectF();

    /* JADX INFO: renamed from: j */
    float[] f5712j = new float[16];

    /* JADX INFO: renamed from: k */
    float[] f5713k = new float[32];

    /* JADX INFO: renamed from: l */
    float[][] f5714l = (float[][]) Array.newInstance((Class<?>) Float.TYPE, 2, 4);

    /* JADX INFO: renamed from: m */
    private boolean f5715m = false;

    /* JADX INFO: renamed from: n */
    private boolean f5716n = true;

    /* JADX INFO: renamed from: o */
    boolean f5717o = false;

    /* JADX INFO: renamed from: p */
    private boolean f5718p = false;

    /* JADX INFO: renamed from: q */
    Matrix f5719q = new Matrix();

    /* JADX INFO: renamed from: r */
    Path f5720r = new Path();

    /* JADX INFO: renamed from: s */
    Paint f5721s;

    /* JADX INFO: renamed from: t */
    public int f5722t;

    /* JADX INFO: renamed from: u */
    private float[] f5723u;

    /* JADX INFO: renamed from: v */
    private boolean f5724v;

    public C2129b() {
        Paint paint = new Paint(1);
        this.f5721s = paint;
        paint.setStyle(Paint.Style.STROKE);
        this.f5721s.setStrokeCap(Paint.Cap.SQUARE);
        this.f5722t = 0;
        this.f5723u = new float[]{1.0f, 1.0f};
        this.f5724v = false;
    }

    /* JADX INFO: renamed from: a */
    public RectF m6011a() {
        return this.f5709g;
    }

    /* JADX INFO: renamed from: a */
    public void m6014a(int i) {
        this.f5722t = i;
    }

    /* JADX INFO: renamed from: a */
    public void m6016a(RectF rectF, float f) {
        RectF rectF2 = new RectF();
        this.f5719q.setRotate(f, rectF.centerX(), rectF.centerY());
        this.f5719q.mapRect(rectF2, rectF);
        m6022c(rectF2.width(), rectF2.height());
    }

    /* JADX INFO: renamed from: a */
    public void m6018a(boolean z) {
        this.f5715m = z;
    }

    /* JADX INFO: renamed from: b */
    public void m6020b(boolean z) {
        this.f5718p = z;
    }

    /* JADX INFO: renamed from: b */
    public boolean m6021b() {
        this.f5708f.set(this.f5707e);
        this.f5709g.set(this.f5707e);
        C2141b.m6059a(this.f5710h, this.f5709g, 60.0f);
        boolean z = !this.f5709g.equals(this.f5708f);
        this.f5718p = z;
        return z;
    }

    /* JADX INFO: renamed from: c */
    void m6022c(float f, float f2) {
        m6023c(true);
        if (this.f5724v) {
            float[] fArr = this.f5723u;
            float f3 = fArr[0];
            float f4 = fArr[1];
            if ((f / f3) * f4 > f2) {
                f = (f2 / f4) * f3;
            } else {
                f2 = (f / f3) * f4;
            }
        }
        this.f5707e.set(0.0f, 0.0f, f, f2);
        C2141b.m6059a(this.f5710h, this.f5707e, 60.0f);
        this.f5709g.set(this.f5707e);
    }

    /* JADX INFO: renamed from: c */
    public void m6023c(boolean z) {
        this.f5716n = z;
    }

    /* JADX INFO: renamed from: c */
    public boolean m6024c() {
        return this.f5715m;
    }

    /* JADX INFO: renamed from: d */
    public void m6025d(float f, float f2) {
        this.f5711i.set(0.0f, 0.0f, f, f2);
        this.f5710h.set(0.0f, this.f5722t, f, f2 * 0.85f);
        if (this.f5707e.isEmpty()) {
            return;
        }
        C2141b.m6058a(this.f5710h, this.f5707e);
        this.f5709g.set(this.f5707e);
    }

    /* JADX INFO: renamed from: d */
    public void m6026d(boolean z) {
        this.f5717o = z;
    }

    /* JADX INFO: renamed from: d */
    public boolean m6027d() {
        return this.f5718p;
    }

    /* JADX INFO: renamed from: e */
    public void m6028e(float f, float f2) {
        if (f <= 0.0f || f2 <= 0.0f) {
            return;
        }
        this.f5723u = new float[]{f, f2};
        this.f5724v = true;
    }

    /* JADX INFO: renamed from: e */
    public boolean m6029e() {
        return this.f5724v;
    }

    /* JADX INFO: renamed from: f */
    public boolean m6030f() {
        return this.f5716n;
    }

    /* JADX INFO: renamed from: a */
    public void m6013a(float f) {
        if (this.f5718p) {
            RectF rectF = this.f5707e;
            RectF rectF2 = this.f5708f;
            float f2 = rectF2.left;
            RectF rectF3 = this.f5709g;
            float f3 = f2 + ((rectF3.left - f2) * f);
            float f4 = rectF2.top;
            float f5 = f4 + ((rectF3.top - f4) * f);
            float f6 = rectF2.right;
            float f7 = f6 + ((rectF3.right - f6) * f);
            float f8 = rectF2.bottom;
            rectF.set(f3, f5, f7, f8 + ((rectF3.bottom - f8) * f));
        }
    }

    /* JADX INFO: renamed from: b */
    public RectF m6019b(float f, float f2) {
        RectF rectF = new RectF(this.f5707e);
        rectF.offset(f, f2);
        return rectF;
    }

    /* JADX INFO: renamed from: a */
    public void m6015a(Canvas canvas) {
        if (this.f5716n) {
            return;
        }
        int i = 0;
        float[] fArr = {this.f5707e.width(), this.f5707e.height()};
        for (int i2 = 0; i2 < this.f5714l.length; i2++) {
            int i3 = 0;
            while (true) {
                float[] fArr2 = this.f5714l[i2];
                if (i3 < fArr2.length) {
                    fArr2[i3] = fArr[i2] * InterfaceC2128a.f5692a[i3];
                    i3++;
                }
            }
        }
        int i4 = 0;
        while (true) {
            float[] fArr3 = this.f5712j;
            if (i4 >= fArr3.length) {
                break;
            }
            fArr3[i4] = this.f5714l[i4 & 1][(1935858840 >>> (i4 << 1)) & 3];
            i4++;
        }
        while (true) {
            float[] fArr4 = this.f5713k;
            if (i < fArr4.length) {
                float f = this.f5714l[i & 1][(179303760 >>> i) & 1];
                float[] fArr5 = InterfaceC2128a.f5694c;
                byte[] bArr = InterfaceC2128a.f5695d;
                fArr4[i] = f + fArr5[bArr[i] & 3] + InterfaceC2128a.f5693b[bArr[i] >> 2];
                i++;
            } else {
                RectF rectF = this.f5707e;
                canvas.translate(rectF.left, rectF.top);
                this.f5721s.setStyle(Paint.Style.STROKE);
                this.f5721s.setColor(-2130706433);
                this.f5721s.setStrokeWidth(3.0f);
                canvas.drawLines(this.f5712j, this.f5721s);
                RectF rectF2 = this.f5707e;
                canvas.translate(-rectF2.left, -rectF2.top);
                this.f5721s.setColor(-1);
                this.f5721s.setStrokeWidth(4.0f);
                canvas.drawRect(this.f5707e, this.f5721s);
                RectF rectF3 = this.f5707e;
                canvas.translate(rectF3.left, rectF3.top);
                this.f5721s.setColor(-1);
                this.f5721s.setStrokeWidth(10.0f);
                canvas.drawLines(this.f5713k, this.f5721s);
                return;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public InterfaceC2128a.a m6012a(float f, float f2) {
        if (!InterfaceC2128a.a.m6007a(this.f5707e, -48.0f, f, f2) || InterfaceC2128a.a.m6007a(this.f5707e, 48.0f, f, f2)) {
            return null;
        }
        float[] fArrM6008a = InterfaceC2128a.a.m6008a(this.f5707e, 0.0f, 0.0f);
        float[] fArr = {f, f2};
        int i = 0;
        for (int i2 = 0; i2 < fArrM6008a.length; i2++) {
            if (Math.abs(fArrM6008a[i2] - fArr[i2 >> 1]) < 48.0f) {
                i |= 1 << i2;
            }
        }
        InterfaceC2128a.a aVarM6006a = InterfaceC2128a.a.m6006a(i);
        if (aVarM6006a != null) {
            this.f5718p = false;
        }
        return aVarM6006a;
    }

    /* JADX INFO: renamed from: a */
    public void m6017a(InterfaceC2128a.a aVar, float f, float f2) {
        boolean z = this.f5724v;
        aVar.m6010a(z ? this.f5709g : this.f5710h, this.f5707e, f, f2, this.f5723u, z);
    }
}
