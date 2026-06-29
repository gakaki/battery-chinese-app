package com.amap.api.col.p1093sl;

import android.content.Context;
import android.opengl.GLSurfaceView;
import android.view.MotionEvent;
import com.amap.api.maps.MapsInitializer;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.api.mapcore.IGLSurfaceView;
import com.autonavi.base.p001ae.gmap.GLMapRender;

/* JADX INFO: renamed from: com.amap.api.col.3sl.o */
/* JADX INFO: compiled from: AMapGLSurfaceView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0870o extends GLSurfaceView implements IGLSurfaceView {

    /* JADX INFO: renamed from: a */
    protected boolean f2658a;

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f2659b;

    /* JADX INFO: renamed from: c */
    private GLMapRender f2660c;

    /* JADX INFO: renamed from: a */
    public final IAMapDelegate m3600a() {
        return this.f2659b;
    }

    public C0870o(Context context, boolean z) {
        this(context, z, (byte) 0);
    }

    private C0870o(Context context, boolean z, byte b) {
        super(context, null);
        this.f2659b = null;
        this.f2660c = null;
        this.f2658a = false;
        C0584dk.m1428a(this, 5, 6, 5);
        this.f2659b = new C0816m(this, context, z);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        try {
            return this.f2659b.onTouchEvent(motionEvent);
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    @Override // android.opengl.GLSurfaceView, com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setRenderer(GLSurfaceView.Renderer renderer) {
        this.f2660c = (GLMapRender) renderer;
        super.setRenderer(renderer);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setEGLConfigChooser(C0582di c0582di) {
        super.setEGLConfigChooser((GLSurfaceView.EGLConfigChooser) c0582di);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setEGLContextFactory(C0583dj c0583dj) {
        super.setEGLContextFactory((GLSurfaceView.EGLContextFactory) c0583dj);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void onDetachedGLThread() {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLSurfaceView onDetachedGLThread MapsInitializer.isSupportRecycleView() " + MapsInitializer.isSupportRecycleView());
        if (MapsInitializer.isSupportRecycleView()) {
            onPause();
            try {
                GLMapRender gLMapRender = this.f2660c;
                if (gLMapRender != null) {
                    gLMapRender.onDetachedFromWindow();
                }
            } catch (Throwable th) {
                th.printStackTrace();
                C0598dy.m1540a(th);
            }
            super.onDetachedFromWindow();
        }
    }

    @Override // android.opengl.GLSurfaceView
    public final void onPause() {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLSurfaceView onPause mMapRender.mSurfacedestoryed " + this.f2660c.mSurfacedestoryed);
        if (!this.f2660c.mSurfacedestoryed) {
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.o.1
                @Override // java.lang.Runnable
                public final void run() {
                    if (C0870o.this.f2660c != null) {
                        try {
                            C0870o.this.f2660c.onSurfaceDestory();
                        } catch (Throwable th) {
                            th.printStackTrace();
                            C0598dy.m1540a(th);
                        }
                    }
                }
            });
            int i = 0;
            while (!this.f2660c.mSurfacedestoryed) {
                int i2 = i + 1;
                if (i >= 50) {
                    break;
                }
                try {
                    Thread.sleep(20L);
                } catch (InterruptedException unused) {
                }
                i = i2;
            }
        }
        super.onPause();
    }

    @Override // android.opengl.GLSurfaceView
    public final void onResume() {
        super.onResume();
        C0601ea.m1609a(C0599dz.f717c, "AMapGLSurfaceView onPause");
    }

    @Override // android.view.SurfaceView, android.view.View
    protected final void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        C0601ea.m1609a(C0599dz.f717c, "AMapGLSurfaceView onWindowVisibilityChanged visibility ".concat(String.valueOf(i)));
        try {
            if (i == 8 || i == 4) {
                GLMapRender gLMapRender = this.f2660c;
                if (gLMapRender != null) {
                    gLMapRender.renderPause();
                    this.f2658a = false;
                }
            } else {
                if (i != 0) {
                    return;
                }
                GLMapRender gLMapRender2 = this.f2660c;
                if (gLMapRender2 != null) {
                    gLMapRender2.renderResume();
                }
            }
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected final void onAttachedToWindow() {
        super.onAttachedToWindow();
        C0601ea.m1609a(C0599dz.f717c, "AMapGLSurfaceView onAttachedToWindow");
        try {
            GLMapRender gLMapRender = this.f2660c;
            if (gLMapRender != null) {
                gLMapRender.onAttachedToWindow();
            }
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
        onResume();
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected final void onDetachedFromWindow() {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLSurfaceView onDetachedFromWindow MapsInitializer.isSupportRecycleView() " + MapsInitializer.isSupportRecycleView());
        if (MapsInitializer.isSupportRecycleView()) {
            return;
        }
        onPause();
        try {
            GLMapRender gLMapRender = this.f2660c;
            if (gLMapRender != null) {
                gLMapRender.onDetachedFromWindow();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        super.onDetachedFromWindow();
    }
}
