package io.dcloud.p058h.p059a.p060c;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.ViewGroup;
import io.dcloud.p058h.p059a.p061d.p063c.ViewOnClickListenerC2472b;
import io.dcloud.sdk.base.entry.AdData;

/* JADX INFO: renamed from: io.dcloud.h.a.c.a */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2459a {

    /* JADX INFO: renamed from: a */
    protected c f6274a;

    /* JADX INFO: renamed from: b */
    private Context f6275b;

    /* JADX INFO: renamed from: c */
    protected String f6276c;

    /* JADX INFO: renamed from: d */
    protected AdData f6277d;

    /* JADX INFO: renamed from: io.dcloud.h.a.c.a$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ int f6278a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6279b;

        a(int i, String str) {
            this.f6278a = i;
            this.f6279b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            AbstractC2459a.this.f6274a.onError(this.f6278a, this.f6279b);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.a.c.a$b */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            AbstractC2459a.this.f6274a.mo6431o();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.a.c.a$c */
    public interface c {
        /* JADX INFO: renamed from: a */
        void mo6426a();

        /* JADX INFO: renamed from: a */
        void mo6427a(int i, String str);

        /* JADX INFO: renamed from: b */
        void mo6428b();

        /* JADX INFO: renamed from: i */
        void mo6429i();

        /* JADX INFO: renamed from: m */
        void mo6430m();

        /* JADX INFO: renamed from: o */
        void mo6431o();

        void onError(int i, String str);
    }

    public AbstractC2459a(c cVar, Context context, String str) {
        this.f6274a = cVar;
        this.f6275b = context;
        this.f6276c = str;
    }

    /* JADX INFO: renamed from: a */
    public void m6424a(ViewGroup viewGroup) {
        if (viewGroup == null) {
            m6423a(60010, "广告容器不可见");
        } else if (this.f6277d == null) {
            m6423a(60005, "数据解析失败");
        } else {
            new ViewOnClickListenerC2472b(viewGroup.getContext(), this.f6274a, this.f6277d).m6534a(viewGroup);
        }
    }

    /* JADX INFO: renamed from: b */
    public Context m6425b() {
        return this.f6275b;
    }

    /* JADX INFO: renamed from: a */
    protected void m6423a(int i, String str) {
        if (this.f6274a != null) {
            new Handler(Looper.getMainLooper()).post(new a(i, str));
        }
    }

    /* JADX INFO: renamed from: a */
    protected void m6422a() {
        if (this.f6274a != null) {
            new Handler(Looper.getMainLooper()).post(new b());
        }
    }
}
