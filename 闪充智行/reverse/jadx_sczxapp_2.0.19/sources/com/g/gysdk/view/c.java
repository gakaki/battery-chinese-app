package com.g.gysdk.view;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import com.g.gysdk.a.ap;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class c implements Application.ActivityLifecycleCallbacks {
    private final Map<Activity, b> a = new HashMap();
    private final Map<Activity, Boolean> b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicBoolean f468c = new AtomicBoolean(false);

    private static class a {
        private static final c a = new c();
    }

    public static c a() {
        return a.a;
    }

    public void a(Activity activity, b bVar) {
        b bVar2;
        if (activity == null || bVar == null) {
            ap.e(new IllegalStateException("hasNewActivity, but activity or helper null"));
            return;
        }
        synchronized (this.a) {
            bVar2 = this.a.get(activity);
            if (bVar2 != bVar) {
                this.a.put(activity, bVar);
            }
        }
        if (bVar2 != null) {
            bVar2.a();
        }
        ap.a("after call hasNewActivity, GyEloginUIHelper count = " + this.a.size());
    }

    public void a(Activity activity, boolean z) {
        b bVarRemove;
        if (activity == null) {
            ap.e(new IllegalStateException("hasDestoryActivity, but activity null"));
            return;
        }
        synchronized (this.a) {
            bVarRemove = this.a.remove(activity);
        }
        if (z && bVarRemove != null) {
            bVarRemove.a();
        }
        ap.a("after call hasDestoryActivity, GyEloginUIHelper count = " + this.a.size());
    }

    public void a(Context context) {
        try {
            if (this.f468c.get()) {
                return;
            }
            if (!(context instanceof Application)) {
                context = context.getApplicationContext();
            }
            Application application = (Application) context;
            if (this.f468c.compareAndSet(false, true)) {
                application.registerActivityLifecycleCallbacks(this);
            }
        } catch (Throwable th) {
            ap.e("GyLifeManager init failed", th);
        }
    }

    public boolean a(Activity activity) {
        Boolean bool;
        return (activity == null || (bool = this.b.get(activity)) == null || !bool.booleanValue()) ? false : true;
    }

    public void b() {
        try {
            synchronized (this.a) {
                for (b bVar : (b[]) this.a.values().toArray(new b[0])) {
                    bVar.a();
                }
                this.a.clear();
            }
            ap.a("after call releaseAll, GyEloginUIHelper count = 0");
        } catch (Throwable th) {
            ap.e("releaseAll exception", th);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        ap.a("onActivityCreated:" + activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        ap.a("onActivityDestroyed:" + activity);
        this.b.remove(activity);
        a(activity, true);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        ap.a("onActivityPaused:" + activity);
        this.b.put(activity, false);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        ap.a("onActivityResumed:" + activity);
        this.b.put(activity, true);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        ap.a("onActivitySaveInstanceState:" + activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
        ap.a("onActivityStarted:" + activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
        ap.a("onActivityStopped:" + activity);
    }
}
