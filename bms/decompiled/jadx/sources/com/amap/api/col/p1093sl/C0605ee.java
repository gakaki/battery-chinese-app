package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.View;
import org.mozilla.universalchardet.prober.HebrewProber;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ee */
/* JADX INFO: compiled from: BlankView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0605ee extends View {

    /* JADX INFO: renamed from: a */
    public static final int f759a = Color.argb(255, HebrewProber.NORMAL_KAF, HebrewProber.NORMAL_KAF, HebrewProber.NORMAL_KAF);

    /* JADX INFO: renamed from: b */
    public static final int f760b = Color.argb(255, 21, 21, 21);

    /* JADX INFO: renamed from: c */
    private Paint f761c;

    public C0605ee(Context context) {
        super(context);
        Paint paint = new Paint();
        this.f761c = paint;
        paint.setAntiAlias(true);
        this.f761c.setColor(f759a);
    }

    /* JADX INFO: renamed from: a */
    public final void m1626a(int i) {
        Paint paint = this.f761c;
        if (paint != null) {
            paint.setColor(i);
            try {
                postInvalidate();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    @Override // android.view.View
    protected final void onDraw(Canvas canvas) {
        canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.f761c);
    }

    /* JADX INFO: renamed from: a */
    public final void m1625a() {
        setVisibility(8);
    }
}
