package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ar */
/* JADX INFO: compiled from: MoveGestureDetector.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0510ar extends AbstractC0508ap {

    /* JADX INFO: renamed from: a */
    private static final PointF f255a = new PointF();

    /* JADX INFO: renamed from: b */
    private final a f256b;

    /* JADX INFO: renamed from: c */
    private PointF f257c;

    /* JADX INFO: renamed from: d */
    private PointF f258d;

    /* JADX INFO: renamed from: n */
    private PointF f259n;

    /* JADX INFO: renamed from: o */
    private PointF f260o;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ar$a */
    /* JADX INFO: compiled from: MoveGestureDetector.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        boolean mo804a(C0510ar c0510ar);

        /* JADX INFO: renamed from: b */
        boolean mo805b(C0510ar c0510ar);

        /* JADX INFO: renamed from: c */
        void mo806c(C0510ar c0510ar);
    }

    /* JADX INFO: renamed from: d */
    public final PointF m889d() {
        return this.f260o;
    }

    public C0510ar(Context context, a aVar) {
        super(context);
        this.f259n = new PointF();
        this.f260o = new PointF();
        this.f256b = aVar;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo884a(int i, MotionEvent motionEvent, int i2, int i3) {
        if (i == 0) {
            mo881a();
            this.f241g = MotionEvent.obtain(motionEvent);
            this.f245k = 0L;
            mo878a(motionEvent);
            return;
        }
        if (i == 2) {
            this.f240f = this.f256b.mo805b(this);
        } else {
            if (i != 5) {
                return;
            }
            if (this.f241g != null) {
                this.f241g.recycle();
            }
            this.f241g = MotionEvent.obtain(motionEvent);
            mo878a(motionEvent);
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo883a(int i, MotionEvent motionEvent) {
        if (i != 1) {
            if (i == 2) {
                mo878a(motionEvent);
                if (this.f243i / this.f244j <= 0.67f || motionEvent.getPointerCount() > 1 || !this.f256b.mo804a(this)) {
                    return;
                }
                this.f241g.recycle();
                this.f241g = MotionEvent.obtain(motionEvent);
                return;
            }
            if (i != 3) {
                return;
            }
        }
        this.f256b.mo806c(this);
        mo881a();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo878a(MotionEvent motionEvent) {
        super.mo878a(motionEvent);
        MotionEvent motionEvent2 = this.f241g;
        this.f257c = m880b(motionEvent);
        this.f258d = m880b(motionEvent2);
        boolean z = this.f241g.getPointerCount() != motionEvent.getPointerCount();
        this.f260o = z ? f255a : new PointF(this.f257c.x - this.f258d.x, this.f257c.y - this.f258d.y);
        if (z) {
            this.f241g.recycle();
            this.f241g = MotionEvent.obtain(motionEvent);
        }
        this.f259n.x += this.f260o.x;
        this.f259n.y += this.f260o.y;
    }
}
