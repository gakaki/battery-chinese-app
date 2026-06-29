package com.taobao.monitor.impl.data;

import android.view.ViewTreeObserver;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.util.TimeUtils;

/* JADX INFO: compiled from: DrawTimeCollector.java */
/* JADX INFO: loaded from: classes2.dex */
public class d implements ViewTreeObserver.OnDrawListener {
    private com.taobao.monitor.impl.trace.i a;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private long f365d;
    private long b = TimeUtils.currentTimeMillis();

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private long f364c = 0;
    private int c = 0;
    private int d = 0;

    public d() {
        IDispatcher iDispatcherA = com.taobao.monitor.impl.trace.g.a("ACTIVITY_FPS_DISPATCHER");
        if (iDispatcherA instanceof com.taobao.monitor.impl.trace.i) {
            this.a = (com.taobao.monitor.impl.trace.i) iDispatcherA;
        }
    }

    public void f() {
        this.f365d = TimeUtils.currentTimeMillis();
    }

    @Override // android.view.ViewTreeObserver.OnDrawListener
    public void onDraw() {
        long jCurrentTimeMillis = TimeUtils.currentTimeMillis();
        if (jCurrentTimeMillis - this.f365d > 2000) {
            return;
        }
        long j = jCurrentTimeMillis - this.b;
        if (j < 200) {
            this.f364c += j;
            this.d++;
            if (j > 32) {
                this.c++;
            }
            if (this.f364c > 1000) {
                if (this.d > 60) {
                    this.d = 60;
                }
                if (!com.taobao.monitor.impl.trace.g.a(this.a)) {
                    this.a.b(this.d);
                    this.a.c(this.c);
                }
                this.f364c = 0L;
                this.d = 0;
                this.c = 0;
            }
        }
        this.b = jCurrentTimeMillis;
    }
}
