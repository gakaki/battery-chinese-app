package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ap */
/* JADX INFO: compiled from: BaseGestureDetector.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0508ap {

    /* JADX INFO: renamed from: e */
    protected final Context f239e;

    /* JADX INFO: renamed from: f */
    protected boolean f240f;

    /* JADX INFO: renamed from: g */
    protected MotionEvent f241g;

    /* JADX INFO: renamed from: h */
    protected MotionEvent f242h;

    /* JADX INFO: renamed from: i */
    protected float f243i;

    /* JADX INFO: renamed from: j */
    protected float f244j;

    /* JADX INFO: renamed from: k */
    protected long f245k;

    /* JADX INFO: renamed from: l */
    protected int f246l = 0;

    /* JADX INFO: renamed from: m */
    protected int f247m = 0;

    /* JADX INFO: renamed from: a */
    public final void m882a(int i, int i2) {
        this.f246l = i;
        this.f247m = i2;
    }

    /* JADX INFO: renamed from: a */
    protected abstract void mo883a(int i, MotionEvent motionEvent);

    /* JADX INFO: renamed from: a */
    protected abstract void mo884a(int i, MotionEvent motionEvent, int i2, int i3);

    /* JADX INFO: renamed from: b */
    public final long m885b() {
        return this.f245k;
    }

    /* JADX INFO: renamed from: c */
    public final MotionEvent m887c() {
        return this.f242h;
    }

    public AbstractC0508ap(Context context) {
        this.f239e = context;
    }

    /* JADX INFO: renamed from: b */
    public final boolean m886b(MotionEvent motionEvent, int i, int i2) {
        int action = motionEvent.getAction() & 255;
        if (!this.f240f) {
            mo884a(action, motionEvent, i, i2);
            return true;
        }
        mo883a(action, motionEvent);
        return true;
    }

    /* JADX INFO: renamed from: a */
    protected void mo878a(MotionEvent motionEvent) {
        MotionEvent motionEvent2 = this.f241g;
        MotionEvent motionEvent3 = this.f242h;
        if (motionEvent3 != null) {
            motionEvent3.recycle();
            this.f242h = null;
        }
        this.f242h = MotionEvent.obtain(motionEvent);
        this.f245k = motionEvent.getEventTime() - motionEvent2.getEventTime();
        this.f243i = motionEvent.getPressure(motionEvent.getActionIndex());
        this.f244j = motionEvent2.getPressure(motionEvent2.getActionIndex());
    }

    /* JADX INFO: renamed from: a */
    protected void mo881a() {
        MotionEvent motionEvent = this.f241g;
        if (motionEvent != null) {
            motionEvent.recycle();
            this.f241g = null;
        }
        MotionEvent motionEvent2 = this.f242h;
        if (motionEvent2 != null) {
            motionEvent2.recycle();
            this.f242h = null;
        }
        this.f240f = false;
    }

    /* JADX INFO: renamed from: b */
    public static PointF m880b(MotionEvent motionEvent) {
        int pointerCount = motionEvent.getPointerCount();
        float x = 0.0f;
        float y = 0.0f;
        for (int i = 0; i < pointerCount; i++) {
            x += motionEvent.getX(i);
            y += motionEvent.getY(i);
        }
        float f = pointerCount;
        return new PointF(x / f, y / f);
    }
}
