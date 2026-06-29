package com.ali.telescope.internal.plugins.e;

import android.app.Activity;
import android.app.Application;
import android.os.Handler;
import android.os.Message;
import android.view.ViewTreeObserver;
import com.ali.telescope.data.PageGetter;
import com.ali.telescope.util.TelescopeLog;

/* JADX INFO: compiled from: PageLoadMonitor.java */
/* JADX INFO: loaded from: classes.dex */
public class e {
    ViewTreeObserver.OnGlobalLayoutListener a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    b f63a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    f f64a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    i f65a;
    com.ali.telescope.internal.plugins.e.a b;
    short n;
    volatile boolean E = true;
    int Q = 1000;
    Handler d = new Handler() { // from class: com.ali.telescope.internal.plugins.e.e.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                if (message.what == 16 && e.this.f63a != null) {
                    e.this.f63a.b(false);
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    };

    public e(Application application, f fVar) {
        this.f64a = fVar;
        this.b = new com.ali.telescope.internal.plugins.e.a(application);
        b bVar = new b();
        this.f63a = bVar;
        bVar.f43a = this;
        this.b.f30a = this;
        this.b.f29a = this.f63a;
    }

    void onActivityCreate(Activity activity) {
        if (this.f65a == null) {
            this.f65a = new i();
        }
        this.f65a.F = true;
        a(this.b.e, activity);
    }

    void b(Activity activity) {
        if (this.f65a == null) {
            this.f65a = new i();
        }
        if (this.f65a.F) {
            return;
        }
        a(this.b.g, activity);
        this.f63a.b(false);
    }

    void a(long j, Activity activity) {
        if (this.f65a == null) {
            this.f65a = new i();
        }
        this.f65a.A = this.b.e;
        this.f65a.e = a(activity);
        this.f65a.f = getPageHashCode(activity);
        this.f65a.x = j;
        this.f65a.y = 0L;
        this.f65a.t = (short) 0;
        this.f65a.z = 0L;
        this.f65a.v = (short) 0;
        this.f65a.s = (short) 0;
        this.f65a.o = (short) 0;
        this.f65a.q = (short) 0;
        this.f65a.T = 0;
        this.f65a.u = (short) 0;
        this.f65a.r = (short) 0;
        this.f65a.W = 0;
        this.f65a.X = 0;
        this.f65a.p = (short) 0;
        this.f65a.Y = 0;
        this.f64a.f66b.getBeanReport().send(new h(activity, System.currentTimeMillis(), this.f65a.e, this.f65a.f));
    }

    ViewTreeObserver.OnGlobalLayoutListener a(int i) {
        return new a(i);
    }

    void c(Activity activity) {
        if (this.f65a == null) {
            this.f65a = new i();
        }
        i iVar = this.f65a;
        if (iVar != null) {
            if (iVar.T == 0) {
                this.f63a.b(true);
                if (this.f65a.T <= 0) {
                    this.f65a.T = 0;
                }
                this.f63a.a(this.f65a);
            }
            if (this.f65a.U <= 0) {
                this.f65a.U = 0;
            }
            this.f65a.V = (int) ((System.nanoTime() / 1000000) - this.f65a.x);
            final g gVar = new g();
            gVar.e = this.f65a.e;
            gVar.w = this.f65a.x;
            gVar.R = this.f65a.T;
            gVar.S = this.f65a.V;
            TelescopeLog.w("pageload@PageLoadMonitor", "time cost", "pageName=" + this.f65a.e, "pageStartTime=" + this.f65a.x, "stayTime=" + this.f65a.V);
            com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.plugins.e.e.2
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (e.this.f64a.d) {
                        e.this.f64a.d.add(gVar);
                    }
                }
            });
        }
        this.f65a.F = false;
        this.f65a.T = 0;
    }

    String a(Activity activity) {
        return PageGetter.getPageName(activity, this.f64a.b);
    }

    String getPageHashCode(Activity activity) {
        return PageGetter.getPageHashCode(activity);
    }

    /* JADX INFO: compiled from: PageLoadMonitor.java */
    class a implements ViewTreeObserver.OnGlobalLayoutListener {
        int t;

        public a(int i) {
            this.t = i;
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if (e.this.b == null || this.t == e.this.b.s) {
                e eVar = e.this;
                eVar.n = (short) (eVar.n + 1);
                if (e.this.f65a != null) {
                    i iVar = e.this.f65a;
                    iVar.p = (short) (iVar.p + 1);
                }
            }
        }
    }
}
