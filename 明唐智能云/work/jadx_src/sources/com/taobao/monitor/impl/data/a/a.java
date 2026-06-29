package com.taobao.monitor.impl.data.a;

import android.app.Activity;
import android.os.Build;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import com.taobao.monitor.impl.data.a.b;
import com.taobao.monitor.impl.data.a.d;
import com.taobao.monitor.impl.processor.launcher.PageList;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.g;
import com.taobao.monitor.impl.util.TimeUtils;
import java.lang.reflect.Proxy;

/* JADX INFO: compiled from: ActivityDataCollector.java */
/* JADX INFO: loaded from: classes2.dex */
class a extends com.taobao.monitor.impl.data.a<Activity> implements b.a, d.a {
    private com.taobao.monitor.impl.data.d a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.taobao.monitor.impl.trace.b f359a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.taobao.monitor.impl.trace.c f360a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f361a;
    private final Activity c;

    a(Activity activity) {
        super(activity);
        this.f360a = null;
        this.f359a = null;
        this.f361a = false;
        this.c = activity;
        if (Build.VERSION.SDK_INT >= 16) {
            this.a = new com.taobao.monitor.impl.data.d();
        }
        initDispatcher();
    }

    @Override // com.taobao.monitor.impl.data.a
    protected void initDispatcher() {
        super.initDispatcher();
        IDispatcher iDispatcherA = com.taobao.monitor.impl.common.a.a("ACTIVITY_LIFECYCLE_DISPATCHER");
        if (iDispatcherA instanceof com.taobao.monitor.impl.trace.c) {
            this.f360a = (com.taobao.monitor.impl.trace.c) iDispatcherA;
        }
        IDispatcher iDispatcherA2 = com.taobao.monitor.impl.common.a.a("ACTIVITY_EVENT_DISPATCHER");
        if (iDispatcherA2 instanceof com.taobao.monitor.impl.trace.b) {
            this.f359a = (com.taobao.monitor.impl.trace.b) iDispatcherA2;
        }
    }

    @Override // com.taobao.monitor.impl.data.a.b.a
    public void onActivityCreated(Activity activity, Bundle bundle) {
        initDispatcher();
        if (g.a(this.f360a)) {
            return;
        }
        this.f360a.a(activity, bundle, TimeUtils.currentTimeMillis());
    }

    @Override // com.taobao.monitor.impl.data.a.b.a
    public void onActivityStarted(Activity activity) {
        if (g.a(this.f360a)) {
            return;
        }
        this.f360a.a(activity, TimeUtils.currentTimeMillis());
    }

    @Override // com.taobao.monitor.impl.data.a.b.a
    public void onActivityResumed(Activity activity) {
        View decorView;
        if (!g.a(this.f360a)) {
            this.f360a.b(activity, TimeUtils.currentTimeMillis());
        }
        Window window = activity.getWindow();
        if (window == null || (decorView = window.getDecorView()) == null) {
            return;
        }
        if (!PageList.inBlackList(com.taobao.monitor.impl.util.a.a(activity))) {
            a(decorView);
        }
        if (!this.f361a) {
            Window.Callback callback = window.getCallback();
            if (callback != null) {
                try {
                    window.setCallback((Window.Callback) Proxy.newProxyInstance(getClass().getClassLoader(), new Class[]{Window.Callback.class}, new d(callback, this)));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            this.f361a = true;
        }
        if (Build.VERSION.SDK_INT >= 16) {
            decorView.getViewTreeObserver().addOnDrawListener(this.a);
        }
    }

    @Override // com.taobao.monitor.impl.data.a.b.a
    public void onActivityPaused(Activity activity) {
        if (!g.a(this.f360a)) {
            this.f360a.c(activity, TimeUtils.currentTimeMillis());
        }
        if (Build.VERSION.SDK_INT >= 16) {
            activity.getWindow().getDecorView().getViewTreeObserver().removeOnDrawListener(this.a);
        }
    }

    @Override // com.taobao.monitor.impl.data.a.b.a
    public void onActivityStopped(Activity activity) {
        if (!g.a(this.f360a)) {
            if (!PageList.inBlackList(com.taobao.monitor.impl.util.a.a(activity))) {
                e();
            }
            this.f360a.d(activity, TimeUtils.currentTimeMillis());
        }
        if (PageList.inBlackList(com.taobao.monitor.impl.util.a.a(activity))) {
            return;
        }
        b();
    }

    @Override // com.taobao.monitor.impl.data.a.b.a
    public void onActivityDestroyed(Activity activity) {
        if (g.a(this.f360a)) {
            return;
        }
        this.f360a.e(activity, TimeUtils.currentTimeMillis());
    }

    @Override // com.taobao.monitor.impl.data.a.d.a
    public void a(MotionEvent motionEvent) {
        if (!g.a(this.f359a)) {
            this.f359a.a(this.c, motionEvent, TimeUtils.currentTimeMillis());
        }
        a(3, TimeUtils.currentTimeMillis());
        if (motionEvent.getAction() != 2 || Build.VERSION.SDK_INT < 16) {
            return;
        }
        this.a.f();
    }

    @Override // com.taobao.monitor.impl.data.a.d.a
    public void a(KeyEvent keyEvent) {
        if (g.a(this.f359a)) {
            return;
        }
        this.f359a.a(this.c, keyEvent, TimeUtils.currentTimeMillis());
    }
}
