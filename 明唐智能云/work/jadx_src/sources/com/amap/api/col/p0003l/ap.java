package com.amap.api.col.p0003l;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;

/* JADX INFO: compiled from: HoverGestureDetectorAbstract.java */
/* JADX INFO: loaded from: classes.dex */
public final class ap extends an {
    private static final PointF n = new PointF();
    private final a o;
    private boolean p;
    private PointF q;
    private PointF r;
    private PointF s;
    private PointF t;

    /* JADX INFO: compiled from: HoverGestureDetectorAbstract.java */
    public interface a {
        boolean a(ap apVar);

        boolean b(ap apVar);

        void c(ap apVar);
    }

    public ap(Context context, a aVar) {
        super(context);
        this.s = new PointF();
        this.t = new PointF();
        this.o = aVar;
    }

    @Override // com.amap.api.col.p0003l.ao
    protected final void a(int i, MotionEvent motionEvent, int i2, int i3) {
        if (i == 2) {
            if (this.p) {
                boolean zA = a(motionEvent, i2, i3);
                this.p = zA;
                if (zA) {
                    return;
                }
                this.f = this.o.b(this);
                return;
            }
            return;
        }
        if (i != 5) {
            return;
        }
        a();
        this.g = MotionEvent.obtain(motionEvent);
        this.k = 0L;
        a(motionEvent);
        boolean zA2 = a(motionEvent, i2, i3);
        this.p = zA2;
        if (zA2) {
            return;
        }
        this.f = this.o.b(this);
    }

    @Override // com.amap.api.col.p0003l.ao
    protected final void a(int i, MotionEvent motionEvent) {
        if (i == 2) {
            a(motionEvent);
            if (this.i / this.j <= 0.67f || !this.o.a(this)) {
                return;
            }
            this.g.recycle();
            this.g = MotionEvent.obtain(motionEvent);
            return;
        }
        if (i == 3) {
            if (!this.p) {
                this.o.c(this);
            }
            a();
        } else {
            if (i != 6) {
                return;
            }
            a(motionEvent);
            if (!this.p) {
                this.o.c(this);
            }
            a();
        }
    }

    @Override // com.amap.api.col.p0003l.ao
    protected final void a() {
        super.a();
        this.p = false;
    }

    @Override // com.amap.api.col.p0003l.an, com.amap.api.col.p0003l.ao
    protected final void a(MotionEvent motionEvent) {
        PointF pointF;
        super.a(motionEvent);
        MotionEvent motionEvent2 = this.g;
        this.q = b(motionEvent);
        this.r = b(motionEvent2);
        if (this.g.getPointerCount() != motionEvent.getPointerCount()) {
            pointF = n;
        } else {
            pointF = new PointF(this.q.x - this.r.x, this.q.y - this.r.y);
        }
        this.t = pointF;
        this.s.x += this.t.x;
        this.s.y += this.t.y;
    }

    public final PointF d() {
        return this.t;
    }
}
