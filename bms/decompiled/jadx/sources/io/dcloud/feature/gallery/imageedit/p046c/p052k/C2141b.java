package io.dcloud.feature.gallery.imageedit.p046c.p052k;

import android.graphics.Matrix;
import android.graphics.RectF;
import io.dcloud.feature.gallery.imageedit.p046c.p050i.C2133a;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.k.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2141b {

    /* JADX INFO: renamed from: a */
    private static final Matrix f5747a = new Matrix();

    /* JADX INFO: renamed from: a */
    public static int m6055a(int i) {
        int i2 = 1;
        for (int i3 = i; i3 > 1; i3 >>= 1) {
            i2 <<= 1;
        }
        return i2 != i ? i2 << 1 : i2;
    }

    /* JADX INFO: renamed from: a */
    public static void m6058a(RectF rectF, RectF rectF2) {
        rectF2.offset(rectF.centerX() - rectF2.centerX(), rectF.centerY() - rectF2.centerY());
    }

    /* JADX INFO: renamed from: b */
    public static C2133a m6062b(RectF rectF, RectF rectF2, float f, float f2) {
        C2133a c2133a = new C2133a(0.0f, 0.0f, 1.0f, 0.0f);
        if (rectF2.contains(rectF)) {
            return c2133a;
        }
        if (rectF2.width() < rectF.width() && rectF2.height() < rectF.height()) {
            c2133a.f5729c = Math.min(rectF.width() / rectF2.width(), rectF.height() / rectF2.height());
        }
        RectF rectF3 = new RectF();
        Matrix matrix = f5747a;
        float f3 = c2133a.f5729c;
        matrix.setScale(f3, f3, f, f2);
        matrix.mapRect(rectF3, rectF2);
        if (rectF3.width() < rectF.width()) {
            c2133a.f5727a += rectF.centerX() - rectF3.centerX();
        } else {
            float f4 = rectF3.left;
            float f5 = rectF.left;
            if (f4 > f5) {
                c2133a.f5727a += f5 - f4;
            } else {
                float f6 = rectF3.right;
                float f7 = rectF.right;
                if (f6 < f7) {
                    c2133a.f5727a += f7 - f6;
                }
            }
        }
        if (rectF3.height() < rectF.height()) {
            c2133a.f5728b += rectF.centerY() - rectF3.centerY();
        } else {
            float f8 = rectF3.top;
            float f9 = rectF.top;
            if (f8 > f9) {
                c2133a.f5728b += f9 - f8;
            } else {
                float f10 = rectF3.bottom;
                float f11 = rectF.bottom;
                if (f10 < f11) {
                    c2133a.f5728b += f11 - f10;
                }
            }
        }
        return c2133a;
    }

    /* JADX INFO: renamed from: a */
    public static void m6059a(RectF rectF, RectF rectF2, float f) {
        m6060a(rectF, rectF2, f, f, f, f);
    }

    /* JADX INFO: renamed from: a */
    public static void m6060a(RectF rectF, RectF rectF2, float f, float f2, float f3, float f4) {
        if (rectF.isEmpty() || rectF2.isEmpty()) {
            return;
        }
        if (rectF.width() < f + f3) {
            f = 0.0f;
            f3 = 0.0f;
        }
        if (rectF.height() < f2 + f4) {
            f2 = 0.0f;
            f4 = 0.0f;
        }
        float fMin = Math.min(((rectF.width() - f) - f3) / rectF2.width(), ((rectF.height() - f2) - f4) / rectF2.height());
        rectF2.set(0.0f, 0.0f, rectF2.width() * fMin, rectF2.height() * fMin);
        rectF2.offset((rectF.centerX() + ((f - f3) / 2.0f)) - rectF2.centerX(), (rectF.centerY() + ((f2 - f4) / 2.0f)) - rectF2.centerY());
    }

    /* JADX INFO: renamed from: a */
    public static C2133a m6057a(RectF rectF, RectF rectF2, boolean z) {
        C2133a c2133a = new C2133a(0.0f, 0.0f, 1.0f, 0.0f);
        if (rectF2.contains(rectF) && !z) {
            return c2133a;
        }
        if (z || (rectF2.width() < rectF.width() && rectF2.height() < rectF.height())) {
            c2133a.f5729c = Math.min(rectF.width() / rectF2.width(), rectF.height() / rectF2.height());
        }
        RectF rectF3 = new RectF();
        Matrix matrix = f5747a;
        float f = c2133a.f5729c;
        matrix.setScale(f, f, rectF2.centerX(), rectF2.centerY());
        matrix.mapRect(rectF3, rectF2);
        if (rectF3.width() < rectF.width()) {
            c2133a.f5727a += rectF.centerX() - rectF3.centerX();
        } else {
            float f2 = rectF3.left;
            float f3 = rectF.left;
            if (f2 > f3) {
                c2133a.f5727a += f3 - f2;
            } else {
                float f4 = rectF3.right;
                float f5 = rectF.right;
                if (f4 < f5) {
                    c2133a.f5727a += f5 - f4;
                }
            }
        }
        if (rectF3.height() < rectF.height()) {
            c2133a.f5728b += rectF.centerY() - rectF3.centerY();
        } else {
            float f6 = rectF3.top;
            float f7 = rectF.top;
            if (f6 > f7) {
                c2133a.f5728b += f7 - f6;
            } else {
                float f8 = rectF3.bottom;
                float f9 = rectF.bottom;
                if (f8 < f9) {
                    c2133a.f5728b += f9 - f8;
                }
            }
        }
        return c2133a;
    }

    /* JADX INFO: renamed from: b */
    public static C2133a m6061b(RectF rectF, RectF rectF2) {
        C2133a c2133a = new C2133a(0.0f, 0.0f, 1.0f, 0.0f);
        if (rectF.equals(rectF2)) {
            return c2133a;
        }
        c2133a.f5729c = Math.max(rectF.width() / rectF2.width(), rectF.height() / rectF2.height());
        RectF rectF3 = new RectF();
        Matrix matrix = f5747a;
        float f = c2133a.f5729c;
        matrix.setScale(f, f, rectF2.centerX(), rectF2.centerY());
        matrix.mapRect(rectF3, rectF2);
        c2133a.f5727a += rectF.centerX() - rectF3.centerX();
        c2133a.f5728b += rectF.centerY() - rectF3.centerY();
        return c2133a;
    }

    /* JADX INFO: renamed from: a */
    public static C2133a m6056a(RectF rectF, RectF rectF2, float f, float f2) {
        C2133a c2133a = new C2133a(0.0f, 0.0f, 1.0f, 0.0f);
        if (rectF2.contains(rectF)) {
            return c2133a;
        }
        if (rectF2.width() < rectF.width() || rectF2.height() < rectF.height()) {
            c2133a.f5729c = Math.max(rectF.width() / rectF2.width(), rectF.height() / rectF2.height());
        }
        RectF rectF3 = new RectF();
        Matrix matrix = f5747a;
        float f3 = c2133a.f5729c;
        matrix.setScale(f3, f3, f, f2);
        matrix.mapRect(rectF3, rectF2);
        float f4 = rectF3.left;
        float f5 = rectF.left;
        if (f4 > f5) {
            c2133a.f5727a += f5 - f4;
        } else {
            float f6 = rectF3.right;
            float f7 = rectF.right;
            if (f6 < f7) {
                c2133a.f5727a += f7 - f6;
            }
        }
        float f8 = rectF3.top;
        float f9 = rectF.top;
        if (f8 > f9) {
            c2133a.f5728b += f9 - f8;
        } else {
            float f10 = rectF3.bottom;
            float f11 = rectF.bottom;
            if (f10 < f11) {
                c2133a.f5728b += f11 - f10;
            }
        }
        return c2133a;
    }
}
