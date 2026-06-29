package com.mtxny.ibms.loading;

import android.app.Activity;
import android.app.Application;
import android.content.ComponentCallbacks2;
import android.content.res.Configuration;
import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ActivityLifecycleCallbacksHelper implements Application.ActivityLifecycleCallbacks, ComponentCallbacks2 {
    private Application mApplication;
    private boolean mBackground;

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
    }

    public void onAppBackground() {
    }

    public void onAppFront() {
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
    }

    public ActivityLifecycleCallbacksHelper() {
    }

    public ActivityLifecycleCallbacksHelper(Application application) {
        attach(application);
    }

    public void attach(Application application) {
        if (application != null) {
            this.mApplication = application;
            application.registerActivityLifecycleCallbacks(this);
            this.mApplication.registerComponentCallbacks(this);
        }
    }

    public void detach() {
        Application application = this.mApplication;
        if (application != null) {
            application.unregisterActivityLifecycleCallbacks(this);
            this.mApplication.unregisterComponentCallbacks(this);
            this.mApplication = null;
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        if (this.mBackground) {
            this.mBackground = false;
            onAppFront();
        }
    }

    @Override // android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        if (i == 20) {
            this.mBackground = true;
            onAppBackground();
        }
    }

    public boolean isAppFront() {
        return !this.mBackground;
    }
}
