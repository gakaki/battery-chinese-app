package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;

/* JADX INFO: renamed from: com.amap.api.col.3sl.au */
/* JADX INFO: compiled from: ZoomOutGestureDetectorAbstract.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0513au extends AbstractC0507ao {

    /* JADX INFO: renamed from: p */
    private static final PointF f288p = new PointF();

    /* JADX INFO: renamed from: n */
    private final a f289n;

    /* JADX INFO: renamed from: o */
    private boolean f290o;

    /* JADX INFO: renamed from: q */
    private PointF f291q;

    /* JADX INFO: renamed from: r */
    private PointF f292r;

    /* JADX INFO: renamed from: s */
    private PointF f293s;

    /* JADX INFO: renamed from: t */
    private PointF f294t;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.au$a */
    /* JADX INFO: compiled from: ZoomOutGestureDetectorAbstract.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo810a(C0513au c0513au);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.au$b */
    /* JADX INFO: compiled from: ZoomOutGestureDetectorAbstract.java */
    public static class b implements a {
        @Override // com.amap.api.col.p1093sl.C0513au.a
        /* JADX INFO: renamed from: a */
        public void mo810a(C0513au c0513au) {
        }
    }

    public C0513au(Context context, a aVar) {
        super(context);
        this.f293s = new PointF();
        this.f294t = new PointF();
        this.f289n = aVar;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo884a(int i, MotionEvent motionEvent, int i2, int i3) {
        if (i != 5) {
            return;
        }
        mo881a();
        this.f241g = MotionEvent.obtain(motionEvent);
        this.f245k = 0L;
        mo878a(motionEvent);
        boolean zA = m879a(motionEvent, i2, i3);
        this.f290o = zA;
        if (zA) {
            return;
        }
        this.f240f = true;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo883a(int i, MotionEvent motionEvent) {
        if (i == 3) {
            mo881a();
        } else {
            if (i != 6) {
                return;
            }
            mo878a(motionEvent);
            if (!this.f290o) {
                this.f289n.mo810a(this);
            }
            mo881a();
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo881a() {
        super.mo881a();
        this.f290o = false;
        this.f293s.x = 0.0f;
        this.f294t.x = 0.0f;
        this.f293s.y = 0.0f;
        this.f294t.y = 0.0f;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0507ao, com.amap.api.col.p1093sl.AbstractC0508ap
    /* JADX INFO: renamed from: a */
    protected final void mo878a(MotionEvent motionEvent) {
        super.mo878a(motionEvent);
        MotionEvent motionEvent2 = this.f241g;
        this.f291q = m880b(motionEvent);
        this.f292r = m880b(motionEvent2);
        this.f294t = this.f241g.getPointerCount() != motionEvent.getPointerCount() ? f288p : new PointF(this.f291q.x - this.f292r.x, this.f291q.y - this.f292r.y);
        this.f293s.x += this.f294t.x;
        this.f293s.y += this.f294t.y;
    }

    /* JADX INFO: renamed from: d */
    public final float m912d() {
        return this.f293s.x;
    }

    /* JADX INFO: renamed from: e */
    public final float m913e() {
        return this.f293s.y;
    }
}
