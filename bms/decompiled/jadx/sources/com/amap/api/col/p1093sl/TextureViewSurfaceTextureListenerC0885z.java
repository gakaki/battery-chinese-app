package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.opengl.GLDebugHelper;
import android.opengl.GLSurfaceView;
import android.os.Build;
import android.util.Log;
import android.view.TextureView;
import com.amap.api.maps.MapsInitializer;
import java.io.Writer;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLContext;
import javax.microedition.khronos.egl.EGLDisplay;
import javax.microedition.khronos.egl.EGLSurface;
import javax.microedition.khronos.opengles.GL;
import javax.microedition.khronos.opengles.GL10;

/* JADX INFO: renamed from: com.amap.api.col.3sl.z */
/* JADX INFO: compiled from: GLTextureView.java */
/* JADX INFO: loaded from: classes.dex */
public class TextureViewSurfaceTextureListenerC0885z extends TextureView implements TextureView.SurfaceTextureListener {

    /* JADX INFO: renamed from: a */
    private static final j f2762a = new j(0);

    /* JADX INFO: renamed from: b */
    private final WeakReference<TextureViewSurfaceTextureListenerC0885z> f2763b;

    /* JADX INFO: renamed from: c */
    private i f2764c;

    /* JADX INFO: renamed from: d */
    private GLSurfaceView.Renderer f2765d;

    /* JADX INFO: renamed from: e */
    private boolean f2766e;

    /* JADX INFO: renamed from: f */
    private e f2767f;

    /* JADX INFO: renamed from: g */
    private f f2768g;

    /* JADX INFO: renamed from: h */
    private g f2769h;

    /* JADX INFO: renamed from: i */
    private k f2770i;

    /* JADX INFO: renamed from: j */
    private int f2771j;

    /* JADX INFO: renamed from: k */
    private int f2772k;

    /* JADX INFO: renamed from: l */
    private boolean f2773l;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$e */
    /* JADX INFO: compiled from: GLTextureView.java */
    public interface e {
        EGLConfig chooseConfig(EGL10 egl10, EGLDisplay eGLDisplay);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$f */
    /* JADX INFO: compiled from: GLTextureView.java */
    public interface f {
        EGLContext createContext(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig);

        void destroyContext(EGL10 egl10, EGLDisplay eGLDisplay, EGLContext eGLContext);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$g */
    /* JADX INFO: compiled from: GLTextureView.java */
    public interface g {
        /* JADX INFO: renamed from: a */
        EGLSurface mo3718a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig, Object obj);

        /* JADX INFO: renamed from: a */
        void mo3719a(EGL10 egl10, EGLDisplay eGLDisplay, EGLSurface eGLSurface);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$k */
    /* JADX INFO: compiled from: GLTextureView.java */
    public interface k {
        /* JADX INFO: renamed from: a */
        GL m3757a();
    }

    /* JADX INFO: renamed from: f */
    private static boolean m3710f() {
        return Build.VERSION.SDK_INT < 23;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    public TextureViewSurfaceTextureListenerC0885z(Context context) {
        super(context, null);
        this.f2763b = new WeakReference<>(this);
        m3702a();
    }

    protected void finalize() throws Throwable {
        try {
            i iVar = this.f2764c;
            if (iVar != null) {
                iVar.m3746g();
            }
        } finally {
            super.finalize();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3702a() {
        setSurfaceTextureListener(this);
    }

    public void setRenderer(GLSurfaceView.Renderer renderer) {
        m3708e();
        if (this.f2767f == null) {
            this.f2767f = new m();
        }
        byte b2 = 0;
        if (this.f2768g == null) {
            this.f2768g = new c(this, b2);
        }
        if (this.f2769h == null) {
            this.f2769h = new d(b2);
        }
        this.f2765d = renderer;
        i iVar = new i(this.f2763b);
        this.f2764c = iVar;
        iVar.start();
    }

    /* JADX INFO: renamed from: a */
    public final void m3714a(f fVar) {
        m3708e();
        this.f2768g = fVar;
    }

    /* JADX INFO: renamed from: a */
    public final void m3713a(e eVar) {
        m3708e();
        this.f2767f = eVar;
    }

    public void setRenderMode(int i2) {
        this.f2764c.m3738a(i2);
    }

    public void requestRender() {
        this.f2764c.m3741b();
    }

    public int getRenderMode() {
        return this.f2764c.m3737a();
    }

    /* JADX INFO: renamed from: b */
    public void mo3642b() {
        this.f2764c.m3744e();
    }

    /* JADX INFO: renamed from: c */
    public void mo3643c() {
        this.f2764c.m3745f();
    }

    public void queueEvent(Runnable runnable) {
        this.f2764c.m3740a(runnable);
    }

    @Override // android.view.TextureView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f2766e && this.f2765d != null) {
            i iVar = this.f2764c;
            int iM3737a = iVar != null ? iVar.m3737a() : 1;
            i iVar2 = new i(this.f2763b);
            this.f2764c = iVar2;
            if (iM3737a != 1) {
                iVar2.m3738a(iM3737a);
            }
            this.f2764c.start();
        }
        this.f2766e = false;
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        i iVar = this.f2764c;
        if (iVar != null) {
            iVar.m3746g();
        }
        this.f2766e = true;
        super.onDetachedFromWindow();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$c */
    /* JADX INFO: compiled from: GLTextureView.java */
    private class c implements f {
        private c() {
        }

        /* synthetic */ c(TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z, byte b) {
            this();
        }

        @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.f
        public final EGLContext createContext(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig) {
            int[] iArr = {12440, TextureViewSurfaceTextureListenerC0885z.this.f2772k, 12344};
            EGLContext eGLContext = EGL10.EGL_NO_CONTEXT;
            if (TextureViewSurfaceTextureListenerC0885z.this.f2772k == 0) {
                iArr = null;
            }
            return egl10.eglCreateContext(eGLDisplay, eGLConfig, eGLContext, iArr);
        }

        @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.f
        public final void destroyContext(EGL10 egl10, EGLDisplay eGLDisplay, EGLContext eGLContext) {
            if (egl10.eglDestroyContext(eGLDisplay, eGLContext)) {
                return;
            }
            Log.e("DefaultContextFactory", "display:" + eGLDisplay + " context: " + eGLContext);
            h.m3721a("eglDestroyContex", egl10.eglGetError());
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$d */
    /* JADX INFO: compiled from: GLTextureView.java */
    private static class d implements g {
        private d() {
        }

        /* synthetic */ d(byte b) {
            this();
        }

        @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.g
        /* JADX INFO: renamed from: a */
        public final EGLSurface mo3718a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig, Object obj) {
            try {
                return egl10.eglCreateWindowSurface(eGLDisplay, eGLConfig, obj, null);
            } catch (IllegalArgumentException e) {
                Log.e("GLSurfaceView", "eglCreateWindowSurface", e);
                return null;
            }
        }

        @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.g
        /* JADX INFO: renamed from: a */
        public final void mo3719a(EGL10 egl10, EGLDisplay eGLDisplay, EGLSurface eGLSurface) {
            egl10.eglDestroySurface(eGLDisplay, eGLSurface);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$a */
    /* JADX INFO: compiled from: GLTextureView.java */
    private abstract class a implements e {

        /* JADX INFO: renamed from: a */
        protected int[] f2774a;

        /* JADX INFO: renamed from: a */
        abstract EGLConfig mo3716a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig[] eGLConfigArr);

        public a(int[] iArr) {
            this.f2774a = m3715a(iArr);
        }

        @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.e
        public EGLConfig chooseConfig(EGL10 egl10, EGLDisplay eGLDisplay) {
            int[] iArr = new int[1];
            if (!egl10.eglChooseConfig(eGLDisplay, this.f2774a, null, 0, iArr)) {
                throw new IllegalArgumentException("eglChooseConfig failed");
            }
            int i = iArr[0];
            if (i <= 0) {
                throw new IllegalArgumentException("No configs match configSpec");
            }
            EGLConfig[] eGLConfigArr = new EGLConfig[i];
            if (!egl10.eglChooseConfig(eGLDisplay, this.f2774a, eGLConfigArr, i, iArr)) {
                throw new IllegalArgumentException("eglChooseConfig#2 failed");
            }
            EGLConfig eGLConfigMo3716a = mo3716a(egl10, eGLDisplay, eGLConfigArr);
            if (eGLConfigMo3716a != null) {
                return eGLConfigMo3716a;
            }
            throw new IllegalArgumentException("No config chosen");
        }

        /* JADX INFO: renamed from: a */
        private int[] m3715a(int[] iArr) {
            if (TextureViewSurfaceTextureListenerC0885z.this.f2772k != 2 && TextureViewSurfaceTextureListenerC0885z.this.f2772k != 3) {
                return iArr;
            }
            int length = iArr.length;
            int[] iArr2 = new int[length + 2];
            int i = length - 1;
            System.arraycopy(iArr, 0, iArr2, 0, i);
            iArr2[i] = 12352;
            if (TextureViewSurfaceTextureListenerC0885z.this.f2772k == 2) {
                iArr2[length] = 4;
            } else {
                iArr2[length] = 64;
            }
            iArr2[length + 1] = 12344;
            return iArr2;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$b */
    /* JADX INFO: compiled from: GLTextureView.java */
    private class b extends a {

        /* JADX INFO: renamed from: c */
        protected int f2776c;

        /* JADX INFO: renamed from: d */
        protected int f2777d;

        /* JADX INFO: renamed from: e */
        protected int f2778e;

        /* JADX INFO: renamed from: f */
        protected int f2779f;

        /* JADX INFO: renamed from: g */
        protected int f2780g;

        /* JADX INFO: renamed from: h */
        protected int f2781h;

        /* JADX INFO: renamed from: j */
        private int[] f2783j;

        public b() {
            super(new int[]{12324, 8, 12323, 8, 12322, 8, 12321, 0, 12325, 16, 12326, 0, 12344});
            this.f2783j = new int[1];
            this.f2776c = 8;
            this.f2777d = 8;
            this.f2778e = 8;
            this.f2779f = 0;
            this.f2780g = 16;
            this.f2781h = 0;
        }

        @Override // com.amap.api.col.p1093sl.TextureViewSurfaceTextureListenerC0885z.a
        /* JADX INFO: renamed from: a */
        public final EGLConfig mo3716a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig[] eGLConfigArr) {
            for (EGLConfig eGLConfig : eGLConfigArr) {
                int iM3717a = m3717a(egl10, eGLDisplay, eGLConfig, 12325);
                int iM3717a2 = m3717a(egl10, eGLDisplay, eGLConfig, 12326);
                if (iM3717a >= this.f2780g && iM3717a2 >= this.f2781h) {
                    int iM3717a3 = m3717a(egl10, eGLDisplay, eGLConfig, 12324);
                    int iM3717a4 = m3717a(egl10, eGLDisplay, eGLConfig, 12323);
                    int iM3717a5 = m3717a(egl10, eGLDisplay, eGLConfig, 12322);
                    int iM3717a6 = m3717a(egl10, eGLDisplay, eGLConfig, 12321);
                    if (iM3717a3 == this.f2776c && iM3717a4 == this.f2777d && iM3717a5 == this.f2778e && iM3717a6 == this.f2779f) {
                        return eGLConfig;
                    }
                }
            }
            return null;
        }

        /* JADX INFO: renamed from: a */
        private int m3717a(EGL10 egl10, EGLDisplay eGLDisplay, EGLConfig eGLConfig, int i) {
            if (egl10.eglGetConfigAttrib(eGLDisplay, eGLConfig, i, this.f2783j)) {
                return this.f2783j[0];
            }
            return 0;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$m */
    /* JADX INFO: compiled from: GLTextureView.java */
    private class m extends b {
        public m() {
            super();
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$h */
    /* JADX INFO: compiled from: GLTextureView.java */
    private static class h {

        /* JADX INFO: renamed from: a */
        EGL10 f2785a;

        /* JADX INFO: renamed from: b */
        EGLDisplay f2786b;

        /* JADX INFO: renamed from: c */
        EGLSurface f2787c;

        /* JADX INFO: renamed from: d */
        EGLConfig f2788d;

        /* JADX INFO: renamed from: e */
        EGLContext f2789e;

        /* JADX INFO: renamed from: f */
        private WeakReference<TextureViewSurfaceTextureListenerC0885z> f2790f;

        public h(WeakReference<TextureViewSurfaceTextureListenerC0885z> weakReference) {
            this.f2790f = weakReference;
        }

        /* JADX INFO: renamed from: a */
        public final void m3725a() {
            EGL10 egl10 = (EGL10) EGLContext.getEGL();
            this.f2785a = egl10;
            EGLDisplay eGLDisplayEglGetDisplay = egl10.eglGetDisplay(EGL10.EGL_DEFAULT_DISPLAY);
            this.f2786b = eGLDisplayEglGetDisplay;
            if (eGLDisplayEglGetDisplay == EGL10.EGL_NO_DISPLAY) {
                throw new RuntimeException("eglGetDisplay failed");
            }
            if (!this.f2785a.eglInitialize(this.f2786b, new int[2])) {
                throw new RuntimeException("eglInitialize failed");
            }
            TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z = this.f2790f.get();
            if (textureViewSurfaceTextureListenerC0885z == null) {
                this.f2788d = null;
                this.f2789e = null;
            } else {
                this.f2788d = textureViewSurfaceTextureListenerC0885z.f2767f.chooseConfig(this.f2785a, this.f2786b);
                this.f2789e = textureViewSurfaceTextureListenerC0885z.f2768g.createContext(this.f2785a, this.f2786b, this.f2788d);
            }
            EGLContext eGLContext = this.f2789e;
            if (eGLContext == null || eGLContext == EGL10.EGL_NO_CONTEXT) {
                this.f2789e = null;
                m3720a("createContext");
            }
            this.f2787c = null;
        }

        /* JADX INFO: renamed from: b */
        public final boolean m3726b() {
            if (this.f2785a == null) {
                throw new RuntimeException("egl not initialized");
            }
            if (this.f2786b == null) {
                throw new RuntimeException("eglDisplay not initialized");
            }
            if (this.f2788d == null) {
                throw new RuntimeException("mEglConfig not initialized");
            }
            m3724g();
            TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z = this.f2790f.get();
            if (textureViewSurfaceTextureListenerC0885z != null) {
                this.f2787c = textureViewSurfaceTextureListenerC0885z.f2769h.mo3718a(this.f2785a, this.f2786b, this.f2788d, textureViewSurfaceTextureListenerC0885z.getSurfaceTexture());
            } else {
                this.f2787c = null;
            }
            EGLSurface eGLSurface = this.f2787c;
            if (eGLSurface == null || eGLSurface == EGL10.EGL_NO_SURFACE) {
                if (this.f2785a.eglGetError() == 12299) {
                    Log.e("EglHelper", "createWindowSurface returned EGL_BAD_NATIVE_WINDOW.");
                }
                return false;
            }
            EGL10 egl10 = this.f2785a;
            EGLDisplay eGLDisplay = this.f2786b;
            EGLSurface eGLSurface2 = this.f2787c;
            if (egl10.eglMakeCurrent(eGLDisplay, eGLSurface2, eGLSurface2, this.f2789e)) {
                return true;
            }
            m3722a("EGLHelper", "eglMakeCurrent", this.f2785a.eglGetError());
            return false;
        }

        /* JADX INFO: renamed from: c */
        final GL m3727c() {
            GL gl = this.f2789e.getGL();
            TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z = this.f2790f.get();
            if (textureViewSurfaceTextureListenerC0885z == null) {
                return gl;
            }
            if (textureViewSurfaceTextureListenerC0885z.f2770i != null) {
                gl = textureViewSurfaceTextureListenerC0885z.f2770i.m3757a();
            }
            if ((textureViewSurfaceTextureListenerC0885z.f2771j & 3) != 0) {
                return GLDebugHelper.wrap(gl, (textureViewSurfaceTextureListenerC0885z.f2771j & 1) == 0 ? 0 : 1, (textureViewSurfaceTextureListenerC0885z.f2771j & 2) != 0 ? new l() : null);
            }
            return gl;
        }

        /* JADX INFO: renamed from: d */
        public final int m3728d() {
            if (this.f2785a.eglSwapBuffers(this.f2786b, this.f2787c)) {
                return 12288;
            }
            return this.f2785a.eglGetError();
        }

        /* JADX INFO: renamed from: e */
        public final void m3729e() {
            m3724g();
        }

        /* JADX INFO: renamed from: g */
        private void m3724g() {
            EGLSurface eGLSurface = this.f2787c;
            if (eGLSurface == null || eGLSurface == EGL10.EGL_NO_SURFACE) {
                return;
            }
            EGL10 egl10 = this.f2785a;
            EGLDisplay eGLDisplay = this.f2786b;
            EGLSurface eGLSurface2 = EGL10.EGL_NO_SURFACE;
            egl10.eglMakeCurrent(eGLDisplay, eGLSurface2, eGLSurface2, EGL10.EGL_NO_CONTEXT);
            TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z = this.f2790f.get();
            if (textureViewSurfaceTextureListenerC0885z != null) {
                textureViewSurfaceTextureListenerC0885z.f2769h.mo3719a(this.f2785a, this.f2786b, this.f2787c);
            }
            this.f2787c = null;
        }

        /* JADX INFO: renamed from: f */
        public final void m3730f() {
            if (this.f2789e != null) {
                TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z = this.f2790f.get();
                if (textureViewSurfaceTextureListenerC0885z != null) {
                    textureViewSurfaceTextureListenerC0885z.f2768g.destroyContext(this.f2785a, this.f2786b, this.f2789e);
                }
                this.f2789e = null;
            }
            EGLDisplay eGLDisplay = this.f2786b;
            if (eGLDisplay != null) {
                this.f2785a.eglTerminate(eGLDisplay);
                this.f2786b = null;
            }
        }

        /* JADX INFO: renamed from: a */
        private void m3720a(String str) {
            m3721a(str, this.f2785a.eglGetError());
        }

        /* JADX INFO: renamed from: a */
        public static void m3721a(String str, int i) {
            throw new RuntimeException(m3723b(str, i));
        }

        /* JADX INFO: renamed from: a */
        public static void m3722a(String str, String str2, int i) {
            Log.w(str, m3723b(str2, i));
        }

        /* JADX INFO: renamed from: b */
        private static String m3723b(String str, int i) {
            return str + " failed: " + i;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$i */
    /* JADX INFO: compiled from: GLTextureView.java */
    static class i extends Thread {

        /* JADX INFO: renamed from: a */
        private boolean f2791a;

        /* JADX INFO: renamed from: b */
        private boolean f2792b;

        /* JADX INFO: renamed from: c */
        private boolean f2793c;

        /* JADX INFO: renamed from: d */
        private boolean f2794d;

        /* JADX INFO: renamed from: e */
        private boolean f2795e;

        /* JADX INFO: renamed from: f */
        private boolean f2796f;

        /* JADX INFO: renamed from: g */
        private boolean f2797g;

        /* JADX INFO: renamed from: h */
        private boolean f2798h;

        /* JADX INFO: renamed from: i */
        private boolean f2799i;

        /* JADX INFO: renamed from: j */
        private boolean f2800j;

        /* JADX INFO: renamed from: k */
        private boolean f2801k;

        /* JADX INFO: renamed from: p */
        private boolean f2806p;

        /* JADX INFO: renamed from: s */
        private h f2809s;

        /* JADX INFO: renamed from: t */
        private WeakReference<TextureViewSurfaceTextureListenerC0885z> f2810t;

        /* JADX INFO: renamed from: q */
        private ArrayList<Runnable> f2807q = new ArrayList<>();

        /* JADX INFO: renamed from: r */
        private boolean f2808r = true;

        /* JADX INFO: renamed from: l */
        private int f2802l = 0;

        /* JADX INFO: renamed from: m */
        private int f2803m = 0;

        /* JADX INFO: renamed from: o */
        private boolean f2805o = true;

        /* JADX INFO: renamed from: n */
        private int f2804n = 1;

        /* JADX INFO: renamed from: o */
        private boolean m3736o() {
            if (this.f2794d || !this.f2795e || this.f2796f || this.f2802l <= 0 || this.f2803m <= 0) {
                return false;
            }
            return this.f2805o || this.f2804n == 1;
        }

        /* JADX INFO: renamed from: a */
        static /* synthetic */ boolean m3731a(i iVar) {
            iVar.f2792b = true;
            return true;
        }

        i(WeakReference<TextureViewSurfaceTextureListenerC0885z> weakReference) {
            this.f2810t = weakReference;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public final void run() {
            setName("GLThread " + getId());
            try {
                m3734m();
            } catch (InterruptedException unused) {
            } catch (Throwable th) {
                TextureViewSurfaceTextureListenerC0885z.f2762a.m3751a(this);
                throw th;
            }
            TextureViewSurfaceTextureListenerC0885z.f2762a.m3751a(this);
        }

        /* JADX INFO: renamed from: k */
        private void m3732k() {
            if (this.f2799i) {
                this.f2799i = false;
                this.f2809s.m3729e();
            }
        }

        /* JADX INFO: renamed from: l */
        private void m3733l() {
            if (this.f2798h) {
                this.f2809s.m3730f();
                this.f2798h = false;
                TextureViewSurfaceTextureListenerC0885z.f2762a.m3756c(this);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:172:0x0221 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX INFO: renamed from: m */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        private void m3734m() throws InterruptedException {
            boolean z;
            TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z;
            this.f2809s = new h(this.f2810t);
            this.f2798h = false;
            this.f2799i = false;
            boolean z2 = false;
            boolean z3 = false;
            boolean z4 = false;
            GL10 gl10 = null;
            boolean z5 = false;
            boolean z6 = false;
            boolean z7 = false;
            boolean z8 = false;
            int i = 0;
            int i2 = 0;
            boolean z9 = false;
            while (true) {
                Runnable runnableRemove = null;
                while (true) {
                    try {
                        synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                            while (!this.f2791a) {
                                if (this.f2807q.isEmpty()) {
                                    boolean z10 = this.f2794d;
                                    boolean z11 = this.f2793c;
                                    if (z10 != z11) {
                                        this.f2794d = z11;
                                        TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                                    } else {
                                        z11 = false;
                                    }
                                    if (this.f2801k) {
                                        m3732k();
                                        m3733l();
                                        this.f2801k = false;
                                        z4 = true;
                                    }
                                    if (z2) {
                                        m3732k();
                                        m3733l();
                                        z2 = false;
                                    }
                                    if (z11 && this.f2799i) {
                                        m3732k();
                                    }
                                    if (z11 && this.f2798h && ((textureViewSurfaceTextureListenerC0885z = this.f2810t.get()) == null || !textureViewSurfaceTextureListenerC0885z.f2773l || TextureViewSurfaceTextureListenerC0885z.f2762a.m3753a())) {
                                        m3733l();
                                    }
                                    if (z11 && TextureViewSurfaceTextureListenerC0885z.f2762a.m3754b()) {
                                        this.f2809s.m3730f();
                                    }
                                    if (!this.f2795e && !this.f2797g) {
                                        if (this.f2799i) {
                                            m3732k();
                                        }
                                        this.f2797g = true;
                                        this.f2796f = false;
                                        TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                                    }
                                    if (this.f2795e && this.f2797g) {
                                        this.f2797g = false;
                                        TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                                    }
                                    if (z3) {
                                        this.f2806p = true;
                                        TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                                        z3 = false;
                                        z9 = false;
                                    }
                                    if (m3736o()) {
                                        if (!this.f2798h) {
                                            if (z4) {
                                                z4 = false;
                                            } else if (TextureViewSurfaceTextureListenerC0885z.f2762a.m3755b(this)) {
                                                try {
                                                    this.f2809s.m3725a();
                                                    this.f2798h = true;
                                                    TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                                                    z5 = true;
                                                } catch (RuntimeException e) {
                                                    TextureViewSurfaceTextureListenerC0885z.f2762a.m3756c(this);
                                                    throw e;
                                                }
                                            }
                                        }
                                        if (this.f2798h && !this.f2799i) {
                                            this.f2799i = true;
                                            z6 = true;
                                            z7 = true;
                                            z8 = true;
                                        }
                                        if (this.f2799i) {
                                            if (this.f2808r) {
                                                int i3 = this.f2802l;
                                                int i4 = this.f2803m;
                                                this.f2808r = false;
                                                i = i3;
                                                i2 = i4;
                                                z = false;
                                                z6 = true;
                                                z8 = true;
                                                z9 = true;
                                            } else {
                                                z = false;
                                            }
                                            this.f2805o = z;
                                            TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                                        }
                                    }
                                    TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                                } else {
                                    runnableRemove = this.f2807q.remove(0);
                                }
                            }
                            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                                m3732k();
                                m3733l();
                            }
                            return;
                        }
                    } catch (Throwable th) {
                        synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                        }
                    }
                    if (runnableRemove != null) {
                        break;
                    }
                    if (z6) {
                        if (this.f2809s.m3726b()) {
                            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                                this.f2800j = true;
                                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                            }
                            z6 = false;
                        } else {
                            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                                this.f2800j = true;
                                this.f2796f = true;
                                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                            }
                        }
                        synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                            m3732k();
                            m3733l();
                            throw th;
                        }
                    }
                    if (z7) {
                        gl10 = (GL10) this.f2809s.m3727c();
                        TextureViewSurfaceTextureListenerC0885z.f2762a.m3752a(gl10);
                        z7 = false;
                    }
                    if (z5) {
                        TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z2 = this.f2810t.get();
                        if (textureViewSurfaceTextureListenerC0885z2 != null) {
                            textureViewSurfaceTextureListenerC0885z2.f2765d.onSurfaceCreated(gl10, this.f2809s.f2788d);
                        }
                        z5 = false;
                    }
                    if (z8) {
                        TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z3 = this.f2810t.get();
                        if (textureViewSurfaceTextureListenerC0885z3 != null) {
                            textureViewSurfaceTextureListenerC0885z3.f2765d.onSurfaceChanged(gl10, i, i2);
                        }
                        z8 = false;
                    }
                    TextureViewSurfaceTextureListenerC0885z textureViewSurfaceTextureListenerC0885z4 = this.f2810t.get();
                    if (textureViewSurfaceTextureListenerC0885z4 != null) {
                        textureViewSurfaceTextureListenerC0885z4.f2765d.onDrawFrame(gl10);
                    }
                    int iM3728d = this.f2809s.m3728d();
                    if (iM3728d != 12288) {
                        if (iM3728d != 12302) {
                            h.m3722a("GLThread", "eglSwapBuffers", iM3728d);
                            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                                this.f2796f = true;
                                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                            }
                        } else {
                            z2 = true;
                        }
                    }
                    if (z9) {
                        z3 = true;
                    }
                }
                runnableRemove.run();
            }
        }

        /* JADX INFO: renamed from: n */
        private boolean m3735n() {
            return this.f2798h && this.f2799i && m3736o();
        }

        /* JADX INFO: renamed from: a */
        public final void m3738a(int i) {
            if (i < 0 || i > 1) {
                throw new IllegalArgumentException("renderMode");
            }
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2804n = i;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
            }
        }

        /* JADX INFO: renamed from: a */
        public final int m3737a() {
            int i;
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                i = this.f2804n;
            }
            return i;
        }

        /* JADX INFO: renamed from: b */
        public final void m3741b() {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2805o = true;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
            }
        }

        /* JADX INFO: renamed from: c */
        public final void m3742c() {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2795e = true;
                this.f2800j = false;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                while (this.f2797g && !this.f2800j && !this.f2792b) {
                    try {
                        TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        }

        /* JADX INFO: renamed from: d */
        public final void m3743d() {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2795e = false;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                while (!this.f2797g && !this.f2792b) {
                    try {
                        if (MapsInitializer.getTextureViewDestorySync()) {
                            TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                        } else {
                            TextureViewSurfaceTextureListenerC0885z.f2762a.wait(2000L);
                        }
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        }

        /* JADX INFO: renamed from: e */
        public final void m3744e() {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2793c = true;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                while (!this.f2792b && !this.f2794d) {
                    try {
                        if (MapsInitializer.getTextureViewDestorySync()) {
                            TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                        } else {
                            TextureViewSurfaceTextureListenerC0885z.f2762a.wait(2000L);
                        }
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        }

        /* JADX INFO: renamed from: f */
        public final void m3745f() {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2793c = false;
                this.f2805o = true;
                this.f2806p = false;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                while (!this.f2792b && this.f2794d && !this.f2806p) {
                    try {
                        TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        }

        /* JADX INFO: renamed from: a */
        public final void m3739a(int i, int i2) {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2802l = i;
                this.f2803m = i2;
                this.f2808r = true;
                this.f2805o = true;
                this.f2806p = false;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                while (!this.f2792b && !this.f2794d && !this.f2806p && m3735n()) {
                    try {
                        TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        }

        /* JADX INFO: renamed from: g */
        public final void m3746g() {
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2791a = true;
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
                while (!this.f2792b) {
                    try {
                        TextureViewSurfaceTextureListenerC0885z.f2762a.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        }

        /* JADX INFO: renamed from: h */
        public final void m3747h() {
            this.f2801k = true;
            TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
        }

        /* JADX INFO: renamed from: a */
        public final void m3740a(Runnable runnable) {
            if (runnable == null) {
                throw new IllegalArgumentException("r must not be null");
            }
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                this.f2807q.add(runnable);
                TextureViewSurfaceTextureListenerC0885z.f2762a.notifyAll();
            }
        }

        /* JADX INFO: renamed from: i */
        public final int m3748i() {
            int i;
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                i = this.f2802l;
            }
            return i;
        }

        /* JADX INFO: renamed from: j */
        public final int m3749j() {
            int i;
            synchronized (TextureViewSurfaceTextureListenerC0885z.f2762a) {
                i = this.f2803m;
            }
            return i;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$l */
    /* JADX INFO: compiled from: GLTextureView.java */
    static class l extends Writer {

        /* JADX INFO: renamed from: a */
        private StringBuilder f2818a = new StringBuilder();

        l() {
        }

        @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            m3758a();
        }

        @Override // java.io.Writer, java.io.Flushable
        public final void flush() {
            m3758a();
        }

        @Override // java.io.Writer
        public final void write(char[] cArr, int i, int i2) {
            for (int i3 = 0; i3 < i2; i3++) {
                char c = cArr[i + i3];
                if (c == '\n') {
                    m3758a();
                } else {
                    this.f2818a.append(c);
                }
            }
        }

        /* JADX INFO: renamed from: a */
        private void m3758a() {
            if (this.f2818a.length() > 0) {
                Log.v("GLSurfaceView", this.f2818a.toString());
                StringBuilder sb = this.f2818a;
                sb.delete(0, sb.length());
            }
        }
    }

    /* JADX INFO: renamed from: e */
    private void m3708e() {
        if (this.f2764c != null) {
            throw new IllegalStateException("setRenderer has already been called for this instance.");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.z$j */
    /* JADX INFO: compiled from: GLTextureView.java */
    private static class j {

        /* JADX INFO: renamed from: a */
        private static String f2811a = "GLThreadManager";

        /* JADX INFO: renamed from: b */
        private boolean f2812b;

        /* JADX INFO: renamed from: c */
        private int f2813c;

        /* JADX INFO: renamed from: d */
        private boolean f2814d;

        /* JADX INFO: renamed from: e */
        private boolean f2815e;

        /* JADX INFO: renamed from: f */
        private boolean f2816f;

        /* JADX INFO: renamed from: g */
        private i f2817g;

        /* JADX INFO: renamed from: c */
        private void m3750c() {
            if (this.f2812b) {
                return;
            }
            this.f2813c = 131072;
            this.f2815e = true;
            this.f2812b = true;
        }

        private j() {
        }

        /* synthetic */ j(byte b) {
            this();
        }

        /* JADX INFO: renamed from: a */
        public final synchronized void m3751a(i iVar) {
            i.m3731a(iVar);
            if (this.f2817g == iVar) {
                this.f2817g = null;
            }
            notifyAll();
        }

        /* JADX INFO: renamed from: b */
        public final boolean m3755b(i iVar) {
            i iVar2 = this.f2817g;
            if (iVar2 == iVar || iVar2 == null) {
                this.f2817g = iVar;
                notifyAll();
                return true;
            }
            m3750c();
            if (this.f2815e) {
                return true;
            }
            i iVar3 = this.f2817g;
            if (iVar3 == null) {
                return false;
            }
            iVar3.m3747h();
            return false;
        }

        /* JADX INFO: renamed from: c */
        public final void m3756c(i iVar) {
            if (this.f2817g == iVar) {
                this.f2817g = null;
            }
            notifyAll();
        }

        /* JADX INFO: renamed from: a */
        public final synchronized boolean m3753a() {
            return this.f2816f;
        }

        /* JADX INFO: renamed from: b */
        public final synchronized boolean m3754b() {
            m3750c();
            return !this.f2815e;
        }

        /* JADX INFO: renamed from: a */
        public final synchronized void m3752a(GL10 gl10) {
            if (!this.f2814d && gl10 != null) {
                m3750c();
                String strGlGetString = gl10.glGetString(7937);
                if (this.f2813c < 131072) {
                    this.f2815e = !strGlGetString.startsWith("Q3Dimension MSM7500 ");
                    notifyAll();
                }
                this.f2816f = !this.f2815e;
                this.f2814d = true;
            }
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i2, int i3) {
        this.f2764c.m3742c();
        if (m3710f() || MapsInitializer.getTextureSizeChangedInvoked()) {
            onSurfaceTextureSizeChanged(surfaceTexture, i2, i3);
        } else {
            if (this.f2764c.m3748i() == i2 && this.f2764c.m3749j() == i3) {
                return;
            }
            onSurfaceTextureSizeChanged(surfaceTexture, i2, i3);
        }
    }

    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        this.f2764c.m3743d();
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i2, int i3) {
        this.f2764c.m3739a(i2, i3);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        onSurfaceTextureSizeChanged(getSurfaceTexture(), i4 - i2, i5 - i3);
        super.onLayout(z, i2, i3, i4, i5);
    }
}
