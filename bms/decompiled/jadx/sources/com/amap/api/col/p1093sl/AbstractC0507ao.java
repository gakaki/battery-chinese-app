package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.view.MotionEvent;
import android.view.ViewConfiguration;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ao */
/* JADX INFO: compiled from: AbstractTwoFingerGestureDetector.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0507ao extends AbstractC0508ap {

    /* JADX INFO: renamed from: a */
    protected float f226a;

    /* JADX INFO: renamed from: b */
    protected float f227b;

    /* JADX INFO: renamed from: c */
    protected float f228c;

    /* JADX INFO: renamed from: d */
    protected float f229d;

    /* JADX INFO: renamed from: n */
    private final float f230n;

    /* JADX INFO: renamed from: o */
    private float f231o;

    /* JADX INFO: renamed from: p */
    private float f232p;

    /* JADX INFO: renamed from: q */
    private float f233q;

    /* JADX INFO: renamed from: r */
    private float f234r;

    /* JADX INFO: renamed from: s */
    private float f235s;

    /* JADX INFO: renamed from: t */
    private float f236t;

    /* JADX INFO: renamed from: u */
    private float f237u;

    /* JADX INFO: renamed from: v */
    private float f238v;

    public AbstractC0507ao(Context context) {
        super(context);
        this.f235s = 0.0f;
        this.f236t = 0.0f;
        this.f237u = 0.0f;
        this.f238v = 0.0f;
        this.f230n = ViewConfiguration.get(context).getScaledEdgeSlop();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected void mo878a(MotionEvent motionEvent) {
        super.mo878a(motionEvent);
        MotionEvent motionEvent2 = this.f241g;
        int pointerCount = this.f241g.getPointerCount();
        int pointerCount2 = motionEvent.getPointerCount();
        if (pointerCount2 == 2 && pointerCount2 == pointerCount) {
            this.f233q = -1.0f;
            this.f234r = -1.0f;
            float x = motionEvent2.getX(0);
            float y = motionEvent2.getY(0);
            float x2 = motionEvent2.getX(1);
            float y2 = motionEvent2.getY(1);
            this.f226a = x2 - x;
            this.f227b = y2 - y;
            float x3 = motionEvent.getX(0);
            float y3 = motionEvent.getY(0);
            float x4 = motionEvent.getX(1);
            float y4 = motionEvent.getY(1);
            this.f228c = x4 - x3;
            this.f229d = y4 - y3;
            this.f235s = x3 - x;
            this.f236t = y3 - y;
            this.f237u = x4 - x2;
            this.f238v = y4 - y2;
        }
    }

    /* JADX INFO: renamed from: a */
    public final PointF m877a(int i) {
        if (i == 0) {
            return new PointF(this.f235s, this.f236t);
        }
        return new PointF(this.f237u, this.f238v);
    }

    /* JADX INFO: renamed from: a */
    private static float m875a(MotionEvent motionEvent, int i) {
        float x = (i + motionEvent.getX()) - motionEvent.getRawX();
        if (1 < motionEvent.getPointerCount()) {
            return motionEvent.getX(1) + x;
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: b */
    private static float m876b(MotionEvent motionEvent, int i) {
        float y = (i + motionEvent.getY()) - motionEvent.getRawY();
        if (1 < motionEvent.getPointerCount()) {
            return motionEvent.getY(1) + y;
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: a */
    protected final boolean m879a(MotionEvent motionEvent, int i, int i2) {
        if (this.f246l == 0 || this.f247m == 0) {
            DisplayMetrics displayMetrics = this.f239e.getResources().getDisplayMetrics();
            this.f231o = displayMetrics.widthPixels - this.f230n;
            this.f232p = displayMetrics.heightPixels - this.f230n;
        } else {
            this.f231o = this.f246l - this.f230n;
            this.f232p = this.f247m - this.f230n;
        }
        float f = this.f230n;
        float f2 = this.f231o;
        float f3 = this.f232p;
        float rawX = motionEvent.getRawX();
        float rawY = motionEvent.getRawY();
        float fM875a = m875a(motionEvent, i);
        float fM876b = m876b(motionEvent, i2);
        boolean z = rawX < f || rawY < f || rawX > f2 || rawY > f3;
        boolean z2 = fM875a < f || fM876b < f || fM875a > f2 || fM876b > f3;
        return (z && z2) || z || z2;
    }
}
