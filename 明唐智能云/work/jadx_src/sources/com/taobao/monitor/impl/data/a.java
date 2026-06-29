package com.taobao.monitor.impl.data;

import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import androidx.core.app.NotificationCompat;
import androidx.fragment.app.Fragment;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.taobao.application.common.IPageListener;
import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.data.i;
import com.taobao.monitor.impl.data.j;
import com.taobao.monitor.impl.logger.DataLoggerUtils;
import com.taobao.monitor.impl.logger.Logger;
import com.taobao.monitor.impl.processor.launcher.PageList;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.o;
import com.taobao.monitor.impl.util.TimeUtils;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: AbstractDataCollector.java */
/* JADX INFO: loaded from: classes2.dex */
public class a<T> implements i.a, j.a, Runnable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private f f352a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private f f356b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private final T f357b;
    private final boolean e;
    private final String pageName;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private o f353a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile boolean f355a = false;
    private int count = 0;
    private float a = 0.0f;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private boolean f358b = false;
    private boolean c = false;
    private boolean d = false;
    private final IPageListener b = com.taobao.application.common.impl.b.a().m210a();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Runnable f354a = new Runnable() { // from class: com.taobao.monitor.impl.data.a.1
        @Override // java.lang.Runnable
        public void run() {
            a.this.c();
        }
    };

    protected a(T t) {
        boolean z = t instanceof Activity;
        if (!z && !(t instanceof Fragment)) {
            throw new IllegalArgumentException();
        }
        this.f357b = t;
        this.e = z;
        String name = t.getClass().getName();
        this.pageName = name;
        this.b.onPageChanged(name, 0, TimeUtils.currentTimeMillis());
        Logger.i("AbstractDataCollector", "visibleStart", this.pageName);
    }

    @Override // java.lang.Runnable
    public void run() {
        int i = this.count + 1;
        this.count = i;
        if (i > 2) {
            a(1, TimeUtils.currentTimeMillis());
            return;
        }
        Handler handler = new Handler(Looper.getMainLooper());
        handler.removeCallbacks(this);
        handler.postDelayed(this, 16L);
    }

    protected void initDispatcher() {
        IDispatcher iDispatcherA;
        if (this.f357b instanceof Activity) {
            iDispatcherA = com.taobao.monitor.impl.common.a.a("ACTIVITY_USABLE_VISIBLE_DISPATCHER");
        } else {
            iDispatcherA = com.taobao.monitor.impl.common.a.a("FRAGMENT_USABLE_VISIBLE_DISPATCHER");
        }
        if (iDispatcherA instanceof o) {
            this.f353a = (o) iDispatcherA;
        }
    }

    protected void a(View view) {
        this.d = false;
        if (this.f355a) {
            return;
        }
        if (!com.taobao.monitor.impl.trace.g.a(this.f353a)) {
            this.f353a.a(this.f357b, TimeUtils.currentTimeMillis());
        }
        i iVar = new i(view);
        this.f352a = iVar;
        iVar.a(this);
        this.f352a.execute();
        if (!PageList.inComplexPage(this.f357b.getClass().getName()) && Build.VERSION.SDK_INT >= 16) {
            j jVar = new j(view, this);
            this.f356b = jVar;
            jVar.execute();
        }
        Global.instance().handler().postDelayed(this.f354a, 20000L);
        this.b.onPageChanged(this.pageName, 1, TimeUtils.currentTimeMillis());
        this.f355a = true;
    }

    protected void b() {
        c();
        this.d = !this.e;
    }

    protected void a(int i, long j) {
        if (this.f358b || this.d) {
            return;
        }
        DataLoggerUtils.log("AbstractDataCollector", "usable", this.pageName);
        Logger.i("AbstractDataCollector", this.pageName, " usable", Long.valueOf(j));
        if (!com.taobao.monitor.impl.trace.g.a(this.f353a)) {
            this.f353a.a(this.f357b, 2, i, j);
        }
        c();
        this.b.onPageChanged(this.pageName, 3, j);
        this.f358b = true;
    }

    @Override // com.taobao.monitor.impl.data.i.a
    public void a(float f) {
        Logger.i("AbstractDataCollector", "visiblePercent", Float.valueOf(f), this.pageName);
        if (Math.abs(f - this.a) > 0.05f || f > 0.8f) {
            if (!com.taobao.monitor.impl.trace.g.a(this.f353a)) {
                this.f353a.a(this.f357b, f, TimeUtils.currentTimeMillis());
            }
            DataLoggerUtils.log("AbstractDataCollector", "visiblePercent", Float.valueOf(f), this.pageName);
            if (f > 0.8f) {
                h(TimeUtils.currentTimeMillis());
                run();
            }
            this.a = f;
        }
    }

    @Override // com.taobao.monitor.impl.data.j.a
    public void g(long j) {
        h(j);
    }

    private void h(long j) {
        if (this.c || this.d) {
            return;
        }
        if (!com.taobao.monitor.impl.trace.g.a(this.f353a)) {
            Logger.i("AbstractDataCollector", this.pageName, " visible", Long.valueOf(j));
            this.f353a.a((Object) this.f357b, 2, j);
        }
        this.b.onPageChanged(this.pageName, 2, j);
        c();
        this.c = true;
    }

    @Override // com.taobao.monitor.impl.data.j.a
    public void b(int i, long j) {
        a(i, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        if (this.f352a != null) {
            synchronized (this) {
                if (this.f352a != null || this.f356b != null) {
                    Global.instance().handler().removeCallbacks(this.f354a);
                    if (this.f352a != null) {
                        this.f352a.stop();
                    }
                    if (this.f356b != null) {
                        this.f356b.stop();
                    }
                    d();
                    this.f352a = null;
                    this.f356b = null;
                }
            }
        }
    }

    private void d() {
        LocalBroadcastManager localBroadcastManager = LocalBroadcastManager.getInstance(Global.instance().context());
        Intent intent = new Intent("ACTIVITY_FRAGMENT_VISIBLE_ACTION");
        intent.putExtra(com.umeng.analytics.pro.d.v, this.pageName);
        T t = this.f357b;
        if (t instanceof Activity) {
            intent.putExtra("type", AgooConstants.OPEN_ACTIIVTY_NAME);
        } else if (t instanceof Fragment) {
            intent.putExtra("type", "fragment");
        } else {
            intent.putExtra("type", "unknown");
        }
        intent.putExtra(NotificationCompat.CATEGORY_STATUS, 1);
        localBroadcastManager.sendBroadcastSync(intent);
        Logger.i("AbstractDataCollector", "doSendPageFinishedEvent:" + this.pageName);
    }

    protected void e() {
        f fVar = this.f356b;
        if (fVar instanceof j) {
            ((j) fVar).e();
        }
    }
}
