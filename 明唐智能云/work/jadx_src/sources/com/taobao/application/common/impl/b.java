package com.taobao.application.common.impl;

import android.app.Activity;
import android.app.Application;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import com.taobao.application.common.Apm;
import com.taobao.application.common.IApmEventListener;
import com.taobao.application.common.IAppLaunchListener;
import com.taobao.application.common.IAppPreferences;
import com.taobao.application.common.IApplicationMonitor;
import com.taobao.application.common.IPageListener;
import com.taobao.monitor.impl.logger.Logger;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: ApmImpl.java */
/* JADX INFO: loaded from: classes2.dex */
public class b implements Apm, IApplicationMonitor {
    private volatile Activity a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Handler f321a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final e<Application.ActivityLifecycleCallbacks> f322a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final f<IPageListener> f323a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ConcurrentHashMap<Application.ActivityLifecycleCallbacks, Boolean> f324a;
    private final e<Application.ActivityLifecycleCallbacks> b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private final f<IAppLaunchListener> f325b;
    private final f<IApmEventListener> c;

    /* JADX INFO: compiled from: ApmImpl.java */
    private static class a {
        static final b a = new b();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private <T> T a(Object obj) {
        return obj;
    }

    private b() {
        this.f322a = new g();
        this.b = new d();
        this.f323a = new h();
        this.f325b = new c();
        this.c = new com.taobao.application.common.impl.a();
        this.f324a = new ConcurrentHashMap<>();
        HandlerThread handlerThread = new HandlerThread("Apm-Sec");
        handlerThread.start();
        this.f321a = new Handler(handlerThread.getLooper());
        Logger.e("ApmImpl", "init");
    }

    public static b a() {
        return a.a;
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void addActivityLifecycle(Application.ActivityLifecycleCallbacks activityLifecycleCallbacks, boolean z) {
        if (activityLifecycleCallbacks == null) {
            throw new IllegalArgumentException();
        }
        if (this.f324a.put(activityLifecycleCallbacks, Boolean.valueOf(z)) != null) {
            throw new IllegalArgumentException();
        }
        if (z) {
            this.f322a.b(activityLifecycleCallbacks);
        } else {
            this.b.b(activityLifecycleCallbacks);
        }
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void removeActivityLifecycle(Application.ActivityLifecycleCallbacks activityLifecycleCallbacks) {
        if (activityLifecycleCallbacks == null) {
            throw new IllegalArgumentException();
        }
        Boolean bool = this.f324a.get(activityLifecycleCallbacks);
        if (bool != null) {
            boolean zBooleanValue = bool.booleanValue();
            this.f324a.remove(activityLifecycleCallbacks);
            if (zBooleanValue) {
                this.f322a.a(activityLifecycleCallbacks);
                return;
            } else {
                this.b.a(activityLifecycleCallbacks);
                return;
            }
        }
        throw new IllegalArgumentException();
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void addPageListener(IPageListener iPageListener) {
        this.f323a.addListener(iPageListener);
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void removePageListener(IPageListener iPageListener) {
        this.f323a.removeListener(iPageListener);
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void addAppLaunchListener(IAppLaunchListener iAppLaunchListener) {
        this.f325b.addListener(iAppLaunchListener);
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void removeAppLaunchListener(IAppLaunchListener iAppLaunchListener) {
        this.f325b.removeListener(iAppLaunchListener);
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void addApmEventListener(IApmEventListener iApmEventListener) {
        this.c.addListener(iApmEventListener);
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public void removeApmEventListener(IApmEventListener iApmEventListener) {
        this.c.removeListener(iApmEventListener);
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public IAppPreferences getAppPreferences() {
        return AppPreferencesImpl.instance();
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public Activity getTopActivity() {
        return this.a;
    }

    @Override // com.taobao.application.common.IApplicationMonitor
    public Looper getAsyncLooper() {
        return this.f321a.getLooper();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Handler m207a() {
        return this.f321a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Application.ActivityLifecycleCallbacks m206a() {
        return (Application.ActivityLifecycleCallbacks) a(this.f322a);
    }

    public Application.ActivityLifecycleCallbacks b() {
        return (Application.ActivityLifecycleCallbacks) a(this.b);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public IPageListener m210a() {
        return (IPageListener) a(this.f323a);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public IAppLaunchListener m209a() {
        return (IAppLaunchListener) a(this.f325b);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public IApmEventListener m208a() {
        return (IApmEventListener) a(this.c);
    }

    public void a(Activity activity) {
        this.a = activity;
    }

    public void b(Runnable runnable) {
        this.f321a.post(runnable);
    }
}
