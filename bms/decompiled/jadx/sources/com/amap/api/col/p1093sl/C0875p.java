package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.opengl.GLSurfaceView;
import android.os.Build;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import com.amap.api.maps.MapsInitializer;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.api.mapcore.IGLSurfaceView;
import com.autonavi.base.p001ae.gmap.GLMapRender;

/* JADX INFO: renamed from: com.amap.api.col.3sl.p */
/* JADX INFO: compiled from: AMapGLTextureView.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0875p extends TextureViewSurfaceTextureListenerC0885z implements IGLSurfaceView {

    /* JADX INFO: renamed from: a */
    protected boolean f2683a;

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f2684b;

    /* JADX INFO: renamed from: c */
    private GLMapRender f2685c;

    /* JADX INFO: renamed from: a */
    public final IAMapDelegate m3641a() {
        return this.f2684b;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final SurfaceHolder getHolder() {
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setZOrderOnTop(boolean z) {
    }

    public C0875p(Context context, boolean z) {
        super(context);
        this.f2684b = null;
        this.f2685c = null;
        this.f2683a = false;
        if (Build.VERSION.SDK_INT >= 34) {
            C0584dk.m1428a(this, 8, 8, 8);
        } else {
            C0584dk.m1428a(this, 5, 6, 5);
        }
        this.f2684b = new C0816m(this, context, z);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        try {
            return this.f2684b.onTouchEvent(motionEvent);
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setEGLConfigChooser(C0582di c0582di) {
        super.m3713a(c0582di);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setEGLContextFactory(C0583dj c0583dj) {
        super.m3714a(c0583dj);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void onDetachedGLThread() {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onDetachedGLThread MapsInitializer.isSupportRecycleView() " + MapsInitializer.isSupportRecycleView());
        if (MapsInitializer.isSupportRecycleView()) {
            mo3642b();
            try {
                GLMapRender gLMapRender = this.f2685c;
                if (gLMapRender != null) {
                    gLMapRender.onDetachedFromWindow();
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            super.onDetachedFromWindow();
        }
    }

    @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z, com.autonavi.base.amap.api.mapcore.IGLSurfaceView
    public final void setRenderer(GLSurfaceView.Renderer renderer) {
        this.f2685c = (GLMapRender) renderer;
        super.setRenderer(renderer);
    }

    @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z
    /* JADX INFO: renamed from: b */
    public final void mo3642b() {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onPause mMapRender.mSurfacedestoryed " + this.f2685c.mSurfacedestoryed);
        if (!this.f2685c.mSurfacedestoryed) {
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.p.1
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        if (C0875p.this.f2685c != null) {
                            C0875p.this.f2685c.onSurfaceDestory();
                        }
                    } catch (Throwable th) {
                        th.printStackTrace();
                        C0598dy.m1540a(th);
                    }
                }
            });
            int i = 0;
            while (!this.f2685c.mSurfacedestoryed) {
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
        super.mo3642b();
    }

    @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z
    /* JADX INFO: renamed from: c */
    public final void mo3643c() {
        super.mo3643c();
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onResume");
    }

    @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z, android.view.TextureView.SurfaceTextureListener
    public final boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onSurfaceTextureDestroyed");
        requestRender();
        try {
            if (MapsInitializer.getTextureDestroyRender()) {
                Thread.sleep(100L);
            }
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
        return super.onSurfaceTextureDestroyed(surfaceTexture);
    }

    @Override // android.view.View
    protected final void onWindowVisibilityChanged(int i) {
        GLMapRender gLMapRender;
        super.onWindowVisibilityChanged(i);
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onWindowVisibilityChanged visibility ".concat(String.valueOf(i)));
        try {
            if (i != 8 && i != 4) {
                if (i != 0 || (gLMapRender = this.f2685c) == null) {
                    return;
                }
                gLMapRender.renderResume();
                return;
            }
            GLMapRender gLMapRender2 = this.f2685c;
            if (gLMapRender2 != null) {
                gLMapRender2.renderPause();
                this.f2683a = false;
            }
            requestRender();
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z, android.view.TextureView, android.view.View
    protected final void onAttachedToWindow() {
        super.onAttachedToWindow();
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onAttachedToWindow");
        try {
            GLMapRender gLMapRender = this.f2685c;
            if (gLMapRender != null) {
                gLMapRender.onAttachedToWindow();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        mo3643c();
    }

    @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z, android.view.View
    protected final void onDetachedFromWindow() {
        C0601ea.m1609a(C0599dz.f717c, "AMapGLTextureView onDetachedFromWindow MapsInitializer.isSupportRecycleView() " + MapsInitializer.isSupportRecycleView());
        if (MapsInitializer.isSupportRecycleView()) {
            return;
        }
        mo3642b();
        try {
            GLMapRender gLMapRender = this.f2685c;
            if (gLMapRender != null) {
                gLMapRender.onDetachedFromWindow();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        super.onDetachedFromWindow();
    }
}
