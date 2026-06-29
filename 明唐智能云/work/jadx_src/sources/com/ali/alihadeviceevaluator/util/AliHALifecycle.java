package com.ali.alihadeviceevaluator.util;

import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import com.ali.alihadeviceevaluator.AliHAHardware;

/* JADX INFO: loaded from: classes.dex */
public class AliHALifecycle implements Application.ActivityLifecycleCallbacks {
    private int mActivityCount = 0;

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
    public void onActivityResumed(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
        int i = this.mActivityCount + 1;
        this.mActivityCount = i;
        if (1 == i) {
            AliHAHardware.getInstance().onAppForeGround();
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
        int i = this.mActivityCount - 1;
        this.mActivityCount = i;
        if (i == 0) {
            AliHAHardware.getInstance().onAppBackGround();
        }
    }
}
