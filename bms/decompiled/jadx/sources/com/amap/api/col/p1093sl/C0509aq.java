package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;

/* JADX INFO: renamed from: com.amap.api.col.3sl.aq */
/* JADX INFO: compiled from: HoverGestureDetectorAbstract.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0509aq extends AbstractC0507ao {

    /* JADX INFO: renamed from: n */
    private static final PointF f248n = new PointF();

    /* JADX INFO: renamed from: o */
    private final a f249o;

    /* JADX INFO: renamed from: p */
    private boolean f250p;

    /* JADX INFO: renamed from: q */
    private PointF f251q;

    /* JADX INFO: renamed from: r */
    private PointF f252r;

    /* JADX INFO: renamed from: s */
    private PointF f253s;

    /* JADX INFO: renamed from: t */
    private PointF f254t;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.aq$a */
    /* JADX INFO: compiled from: HoverGestureDetectorAbstract.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        boolean mo801a(C0509aq c0509aq);

        /* JADX INFO: renamed from: b */
        boolean mo802b(C0509aq c0509aq);

        /* JADX INFO: renamed from: c */
        void mo803c(C0509aq c0509aq);
    }

    /* JADX INFO: renamed from: d */
    public final PointF m888d() {
        return this.f254t;
    }

    public C0509aq(Context context, a aVar) {
        super(context);
        this.f253s = new PointF();
        this.f254t = new PointF();
        this.f249o = aVar;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo884a(int i, MotionEvent motionEvent, int i2, int i3) {
        if (i == 2) {
            if (this.f250p) {
                boolean zA = m879a(motionEvent, i2, i3);
                this.f250p = zA;
                if (zA) {
                    return;
                }
                this.f240f = this.f249o.mo802b(this);
                return;
            }
            return;
        }
        if (i != 5) {
            return;
        }
        mo881a();
        this.f241g = MotionEvent.obtain(motionEvent);
        this.f245k = 0L;
        mo878a(motionEvent);
        boolean zA2 = m879a(motionEvent, i2, i3);
        this.f250p = zA2;
        if (zA2) {
            return;
        }
        this.f240f = this.f249o.mo802b(this);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo883a(int i, MotionEvent motionEvent) {
        if (i == 2) {
            mo878a(motionEvent);
            if (this.f243i / this.f244j <= 0.67f || !this.f249o.mo801a(this)) {
                return;
            }
            this.f241g.recycle();
            this.f241g = MotionEvent.obtain(motionEvent);
            return;
        }
        if (i == 3) {
            if (!this.f250p) {
                this.f249o.mo803c(this);
            }
            mo881a();
        } else {
            if (i != 6) {
                return;
            }
            mo878a(motionEvent);
            if (!this.f250p) {
                this.f249o.mo803c(this);
            }
            mo881a();
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo881a() {
        super.mo881a();
        this.f250p = false;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0507ao, com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo878a(MotionEvent motionEvent) {
        super.mo878a(motionEvent);
        MotionEvent motionEvent2 = this.f241g;
        this.f251q = m880b(motionEvent);
        this.f252r = m880b(motionEvent2);
        this.f254t = this.f241g.getPointerCount() != motionEvent.getPointerCount() ? f248n : new PointF(this.f251q.x - this.f252r.x, this.f251q.y - this.f252r.y);
        this.f253s.x += this.f254t.x;
        this.f253s.y += this.f254t.y;
    }
}
