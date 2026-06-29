package com.amap.api.col.p1093sl;

import com.autonavi.base.amap.api.mapcore.IGLSurfaceView;
import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLContext;
import javax.microedition.khronos.egl.EGLDisplay;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dk */
/* JADX INFO: compiled from: GlesUtility.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0584dk {
    /* JADX INFO: renamed from: a */
    public static void m1428a(IGLSurfaceView iGLSurfaceView, int i, int i2, int i3) {
        iGLSurfaceView.setEGLContextFactory(new b());
        iGLSurfaceView.setEGLConfigChooser(new a(i, i2, i3));
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.dk$b */
    /* JADX INFO: compiled from: GlesUtility.java */
    public static class b extends C0583dj {
        @Override // com.amap.api.col.p1093sl.C0583dj, android.opengl.GLSurfaceView.EGLContextFactory, com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.f
        public final EGLContext createContext(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig) {
            try {
                return egl10.eglCreateContext(eGLDisplay, eGLConfig, EGL10.EGL_NO_CONTEXT, new int[]{12440, 2, 12344});
            } catch (Throwable th) {
                th.printStackTrace();
                return null;
            }
        }

        @Override // com.amap.api.col.p1093sl.C0583dj, android.opengl.GLSurfaceView.EGLContextFactory, com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.f
        public final void destroyContext(EGL10 egl10, EGLDisplay eGLDisplay, EGLContext eGLContext) {
            egl10.eglDestroyContext(eGLDisplay, eGLContext);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.dk$c */
    /* JADX INFO: compiled from: GlesUtility.java */
    private static class c {

        /* JADX INFO: renamed from: a */
        public int[] f672a;

        /* JADX INFO: renamed from: b */
        public int[] f673b;

        private c() {
            this.f672a = null;
            this.f673b = new int[1];
        }

        /* synthetic */ c(byte b) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.dk$a */
    /* JADX INFO: compiled from: GlesUtility.java */
    public static class a extends C0582di {

        /* JADX INFO: renamed from: g */
        private static int f664g = 4;

        /* JADX INFO: renamed from: a */
        protected int f665a;

        /* JADX INFO: renamed from: b */
        protected int f666b;

        /* JADX INFO: renamed from: c */
        protected int f667c;

        /* JADX INFO: renamed from: h */
        private int[] f671h = new int[1];

        /* JADX INFO: renamed from: d */
        protected int f668d = 0;

        /* JADX INFO: renamed from: e */
        protected int f669e = 16;

        /* JADX INFO: renamed from: f */
        protected int f670f = 8;

        /* JADX INFO: renamed from: a */
        private int[] m1432a(boolean z) {
            return new int[]{12324, this.f665a, 12323, this.f666b, 12322, this.f667c, 12321, this.f668d, 12325, this.f669e, 12326, this.f670f, 12338, z ? 1 : 0, 12352, f664g, 12344};
        }

        public a(int i, int i2, int i3) {
            this.f665a = i;
            this.f666b = i2;
            this.f667c = i3;
        }

        /* JADX INFO: renamed from: a */
        private c m1430a(EGL10 egl10, EGLDisplay eGLDisplay) {
            c cVar = new c((byte) 0);
            cVar.f672a = m1432a(true);
            egl10.eglChooseConfig(eGLDisplay, cVar.f672a, null, 0, cVar.f673b);
            if (cVar.f673b[0] <= 0) {
                cVar.f672a = m1432a(false);
                egl10.eglChooseConfig(eGLDisplay, cVar.f672a, null, 0, cVar.f673b);
                if (cVar.f673b[0] <= 0) {
                    return null;
                }
            }
            return cVar;
        }

        @Override // com.amap.api.col.p1093sl.C0582di, android.opengl.GLSurfaceView.EGLConfigChooser, com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.e
        public final EGLConfig chooseConfig(EGL10 egl10, EGLDisplay eGLDisplay) {
            c cVarM1430a = m1430a(egl10, eGLDisplay);
            if (cVarM1430a == null || cVarM1430a.f672a == null) {
                return null;
            }
            EGLConfig[] eGLConfigArr = new EGLConfig[cVarM1430a.f673b[0]];
            egl10.eglChooseConfig(eGLDisplay, cVarM1430a.f672a, eGLConfigArr, cVarM1430a.f673b[0], cVarM1430a.f673b);
            EGLConfig eGLConfigM1431a = m1431a(egl10, eGLDisplay, eGLConfigArr);
            if (eGLConfigM1431a != null) {
                return eGLConfigM1431a;
            }
            this.f665a = 8;
            this.f666b = 8;
            this.f667c = 8;
            c cVarM1430a2 = m1430a(egl10, eGLDisplay);
            if (cVarM1430a2 == null || cVarM1430a2.f672a == null) {
                return eGLConfigM1431a;
            }
            EGLConfig[] eGLConfigArr2 = new EGLConfig[cVarM1430a2.f673b[0]];
            egl10.eglChooseConfig(eGLDisplay, cVarM1430a2.f672a, eGLConfigArr2, cVarM1430a2.f673b[0], cVarM1430a2.f673b);
            return m1431a(egl10, eGLDisplay, eGLConfigArr2);
        }

        /* JADX INFO: renamed from: a */
        private EGLConfig m1431a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig[] eGLConfigArr) {
            for (EGLConfig eGLConfig : eGLConfigArr) {
                int iM1429a = m1429a(egl10, eGLDisplay, eGLConfig, 12325);
                int iM1429a2 = m1429a(egl10, eGLDisplay, eGLConfig, 12326);
                if (iM1429a >= this.f669e && iM1429a2 >= this.f670f) {
                    int iM1429a3 = m1429a(egl10, eGLDisplay, eGLConfig, 12324);
                    int iM1429a4 = m1429a(egl10, eGLDisplay, eGLConfig, 12323);
                    int iM1429a5 = m1429a(egl10, eGLDisplay, eGLConfig, 12322);
                    int iM1429a6 = m1429a(egl10, eGLDisplay, eGLConfig, 12321);
                    if (iM1429a3 == this.f665a && iM1429a4 == this.f666b && iM1429a5 == this.f667c && iM1429a6 == this.f668d) {
                        return eGLConfig;
                    }
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: a */
        private int m1429a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig, int i) {
            if (egl10.eglGetConfigAttrib(eGLDisplay, eGLConfig, i, this.f671h)) {
                return this.f671h[0];
            }
            return 0;
        }
    }
}
