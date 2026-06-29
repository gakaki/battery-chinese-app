package com.ali.telescope.internal.plugins.a.a;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.ContextWrapper;
import android.os.Bundle;
import java.lang.reflect.Field;

/* JADX INFO: compiled from: SPHook.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public void a(Application application) {
        if ("com.tmall.wireless".equals(application.getPackageName())) {
            try {
                Field declaredField = ContextWrapper.class.getDeclaredField("mBase");
                Context context = (Context) com.ali.telescope.internal.plugins.a.b.a(application, declaredField);
                com.ali.telescope.internal.plugins.a.b.a(application, declaredField, context, b.a(context));
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.ali.telescope.internal.plugins.a.a.c.1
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
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStopped(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityCreated(Activity activity, Bundle bundle) {
                try {
                    Field declaredField2 = ContextWrapper.class.getDeclaredField("mBase");
                    Context context2 = (Context) com.ali.telescope.internal.plugins.a.b.a(activity, declaredField2);
                    com.ali.telescope.internal.plugins.a.b.a(activity, declaredField2, context2, b.a(context2));
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        });
    }
}
