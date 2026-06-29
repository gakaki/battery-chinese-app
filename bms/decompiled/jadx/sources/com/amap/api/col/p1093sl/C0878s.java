package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.amap.api.col.p1093sl.C0879t;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.mapcore.MapConfig;
import java.lang.ref.WeakReference;

/* JADX INFO: renamed from: com.amap.api.col.3sl.s */
/* JADX INFO: compiled from: AuthProTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0878s extends Thread {

    /* JADX INFO: renamed from: c */
    private static int f2693c = 0;

    /* JADX INFO: renamed from: d */
    private static int f2694d = 3;

    /* JADX INFO: renamed from: e */
    private static long f2695e = 30000;

    /* JADX INFO: renamed from: g */
    private static boolean f2696g = false;

    /* JADX INFO: renamed from: a */
    private WeakReference<Context> f2697a;

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f2698b;

    /* JADX INFO: renamed from: f */
    private a f2699f = null;

    /* JADX INFO: renamed from: h */
    private Handler f2700h = new Handler(Looper.getMainLooper()) { // from class: com.amap.api.col.3sl.s.1
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            super.handleMessage(message);
            if (C0878s.f2696g) {
                return;
            }
            if (C0878s.this.f2699f == null) {
                C0878s c0878s = C0878s.this;
                c0878s.f2699f = new a(c0878s.f2698b, C0878s.this.f2697a == null ? null : (Context) C0878s.this.f2697a.get());
            }
            C0596dw.m1505a().m1508a(C0878s.this.f2699f);
        }
    };

    /* JADX INFO: renamed from: b */
    static /* synthetic */ int m3653b() {
        int i = f2693c;
        f2693c = i + 1;
        return i;
    }

    /* JADX INFO: renamed from: e */
    static /* synthetic */ boolean m3658e() {
        f2696g = true;
        return true;
    }

    /* JADX INFO: renamed from: f */
    private static void m3659f() {
        f2693c = 0;
        f2696g = false;
    }

    public C0878s(Context context, IAMapDelegate iAMapDelegate) {
        this.f2697a = null;
        if (context != null) {
            this.f2697a = new WeakReference<>(context);
        }
        this.f2698b = iAMapDelegate;
        m3659f();
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        try {
            m3660g();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImpGLSurfaceView", "mVerfy");
            th.printStackTrace();
            C0601ea.m1616b(C0599dz.f719e, "auth pro exception " + th.getMessage());
        }
    }

    /* JADX INFO: renamed from: g */
    private void m3660g() {
        if (f2696g) {
            return;
        }
        int i = 0;
        while (i <= f2694d) {
            i++;
            this.f2700h.sendEmptyMessageDelayed(0, ((long) i) * f2695e);
        }
    }

    @Override // java.lang.Thread
    public final void interrupt() {
        this.f2698b = null;
        this.f2697a = null;
        Handler handler = this.f2700h;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
        }
        this.f2700h = null;
        this.f2699f = null;
        m3659f();
        super.interrupt();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.s$a */
    /* JADX INFO: compiled from: AuthProTask.java */
    static class a extends AbstractRunnableC0821me {

        /* JADX INFO: renamed from: a */
        private WeakReference<IAMapDelegate> f2702a;

        /* JADX INFO: renamed from: b */
        private WeakReference<Context> f2703b;

        /* JADX INFO: renamed from: c */
        private C0879t f2704c;

        public a(IAMapDelegate iAMapDelegate, Context context) {
            this.f2702a = null;
            this.f2703b = null;
            this.f2702a = new WeakReference<>(iAMapDelegate);
            if (context != null) {
                this.f2703b = new WeakReference<>(context);
            }
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
        public final void runTask() {
            C0879t.a aVarD;
            WeakReference<Context> weakReference;
            try {
                if (C0878s.f2696g) {
                    return;
                }
                if (this.f2704c == null && (weakReference = this.f2703b) != null && weakReference.get() != null) {
                    this.f2704c = new C0879t(this.f2703b.get(), "");
                }
                C0878s.m3653b();
                if (C0878s.f2693c > C0878s.f2694d) {
                    C0878s.m3658e();
                    m3662a();
                    return;
                }
                C0879t c0879t = this.f2704c;
                if (c0879t == null || (aVarD = c0879t.m2343d()) == null) {
                    return;
                }
                if (!aVarD.f2712d) {
                    m3662a();
                }
                C0878s.m3658e();
            } catch (Throwable th) {
                C0759jx.m2895c(th, "authForPro", "loadConfigData_uploadException");
                C0601ea.m1616b(C0599dz.f719e, "auth exception get data " + th.getMessage());
            }
        }

        /* JADX INFO: renamed from: a */
        private void m3662a() {
            final IAMapDelegate iAMapDelegate;
            WeakReference<IAMapDelegate> weakReference = this.f2702a;
            if (weakReference == null || weakReference.get() == null || (iAMapDelegate = this.f2702a.get()) == null || iAMapDelegate.getMapConfig() == null) {
                return;
            }
            iAMapDelegate.queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.s.a.1
                @Override // java.lang.Runnable
                public final void run() {
                    IAMapDelegate iAMapDelegate2 = iAMapDelegate;
                    if (iAMapDelegate2 == null || iAMapDelegate2.getMapConfig() == null) {
                        return;
                    }
                    MapConfig mapConfig = iAMapDelegate.getMapConfig();
                    mapConfig.setProFunctionAuthEnable(false);
                    if (mapConfig.isUseProFunction()) {
                        iAMapDelegate.setMapCustomEnable(mapConfig.isCustomStyleEnable(), true);
                        iAMapDelegate.reloadMapCustomStyle();
                        C0578de.m1415a(a.this.f2703b == null ? null : (Context) a.this.f2703b.get(), "鉴权失败，当前key没有自定义纹理的使用权限，自定义纹理相关内容，将不会呈现！");
                    }
                }
            });
        }
    }
}
