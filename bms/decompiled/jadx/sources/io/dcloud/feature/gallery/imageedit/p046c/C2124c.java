package io.dcloud.feature.gallery.imageedit.p046c;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2124c {

    /* JADX INFO: renamed from: a */
    protected Path f5683a;

    /* JADX INFO: renamed from: b */
    private int f5684b;

    /* JADX INFO: renamed from: c */
    private float f5685c;

    /* JADX INFO: renamed from: d */
    private EnumC2123b f5686d;

    public C2124c() {
        this(new Path());
    }

    /* JADX INFO: renamed from: a */
    public int m5988a() {
        return this.f5684b;
    }

    /* JADX INFO: renamed from: a */
    public void m5989a(float f) {
        this.f5685c = f;
    }

    /* JADX INFO: renamed from: a */
    public void m5990a(int i) {
        this.f5684b = i;
    }

    /* JADX INFO: renamed from: a */
    public void m5993a(EnumC2123b enumC2123b) {
        this.f5686d = enumC2123b;
    }

    /* JADX INFO: renamed from: b */
    public EnumC2123b m5994b() {
        return this.f5686d;
    }

    /* JADX INFO: renamed from: c */
    public Path m5996c() {
        return this.f5683a;
    }

    /* JADX INFO: renamed from: d */
    public float m5997d() {
        return this.f5685c;
    }

    public C2124c(Path path) {
        this(path, EnumC2123b.DOODLE);
    }

    /* JADX INFO: renamed from: b */
    public void m5995b(Canvas canvas, Paint paint) {
        if (this.f5686d == EnumC2123b.MOSAIC) {
            paint.setStrokeWidth(this.f5685c);
            canvas.drawPath(this.f5683a, paint);
        }
    }

    public C2124c(Path path, EnumC2123b enumC2123b) {
        this(path, enumC2123b, -65536);
    }

    public C2124c(Path path, EnumC2123b enumC2123b, int i) {
        this(path, enumC2123b, i, 72.0f);
    }

    public C2124c(Path path, EnumC2123b enumC2123b, int i, float f) {
        this.f5684b = -65536;
        this.f5685c = 72.0f;
        EnumC2123b enumC2123b2 = EnumC2123b.DOODLE;
        this.f5683a = path;
        this.f5686d = enumC2123b;
        this.f5684b = i;
        this.f5685c = f;
        if (enumC2123b == EnumC2123b.MOSAIC) {
            path.setFillType(Path.FillType.EVEN_ODD);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5991a(Canvas canvas, Paint paint) {
        if (this.f5686d == EnumC2123b.DOODLE) {
            paint.setColor(this.f5684b);
            paint.setStrokeWidth(this.f5685c);
            canvas.drawPath(this.f5683a, paint);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5992a(Matrix matrix) {
        this.f5683a.transform(matrix);
    }
}
