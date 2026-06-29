package com.alibaba.sdk.android.man.crashreporter.a.a.a.a;

import android.app.Activity;
import android.app.Application;
import android.content.ComponentName;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import com.alibaba.sdk.android.man.crashreporter.MotuCrashReporter;
import com.alibaba.sdk.android.man.crashreporter.e.i;
import com.alibaba.sdk.android.man.crashreporter.global.BaseDataContent;
import com.taobao.android.tlog.protocol.Constants;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a implements com.alibaba.sdk.android.man.crashreporter.a.a.a.b {
    private ComponentName a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f243a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    com.alibaba.sdk.android.man.crashreporter.a.b f244a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    com.alibaba.sdk.android.man.crashreporter.d.c f245a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Object f246a = new Object();
    private String q;

    public a(Context context, com.alibaba.sdk.android.man.crashreporter.d.c cVar, com.alibaba.sdk.android.man.crashreporter.a.b bVar) {
        this.f245a = null;
        this.f244a = null;
        this.f243a = context;
        a();
        this.f245a = cVar;
        this.f244a = bVar;
    }

    private void a() {
        if (Build.VERSION.SDK_INT >= 14) {
            if (this.f243a.getApplicationContext() instanceof Application) {
                ((Application) this.f243a.getApplicationContext()).registerActivityLifecycleCallbacks(new C0027a());
                return;
            }
            return;
        }
        com.alibaba.sdk.android.man.crashreporter.b.a.g(String.format("build version %s not suppert registerActivityLifecycleCallbacks, registerActivityLifecycleCallbacks failed", Integer.valueOf(Build.VERSION.SDK_INT)));
    }

    /* JADX INFO: renamed from: com.alibaba.sdk.android.man.crashreporter.a.a.a.a.a$a, reason: collision with other inner class name */
    class C0027a implements Application.ActivityLifecycleCallbacks {
        C0027a() {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
            a.this.a = activity.getComponentName();
            a.this.q = Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_CREATED;
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_CREATED, Long.valueOf(System.currentTimeMillis()));
            com.alibaba.sdk.android.man.crashreporter.b.a.e(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_CREATED);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
            a.this.a = activity.getComponentName();
            a.this.q = Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_DESTROYED;
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_DESTROYED, Long.valueOf(System.currentTimeMillis()));
            com.alibaba.sdk.android.man.crashreporter.b.a.e(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_DESTROYED);
            synchronized (a.this.f246a) {
                if (a.this.f245a != null) {
                    a.this.a(2);
                }
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
            a.this.a = activity.getComponentName();
            a.this.q = Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STOPPED;
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STOPPED, Long.valueOf(System.currentTimeMillis()));
            com.alibaba.sdk.android.man.crashreporter.b.a.e(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STOPPED);
            synchronized (a.this.f246a) {
                if (a.this.f245a != null) {
                    a.this.a(2);
                }
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
            a.this.a = activity.getComponentName();
            a.this.q = Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_RESUMED;
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_RESUMED, Long.valueOf(System.currentTimeMillis()));
            com.alibaba.sdk.android.man.crashreporter.b.a.e(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_RESUMED);
            synchronized (a.this.f246a) {
                if (a.this.f245a != null) {
                    a.this.a(1);
                }
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
            a.this.a = activity.getComponentName();
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STARTED, Long.valueOf(System.currentTimeMillis()));
            com.alibaba.sdk.android.man.crashreporter.b.a.e(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STARTED);
            synchronized (a.this.f246a) {
                if (a.this.f245a != null) {
                    a.this.a(1);
                }
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
            a.this.a = activity.getComponentName();
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_PAUSED, Long.valueOf(System.currentTimeMillis()));
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
            a.this.a = activity.getComponentName();
            a.this.q = String.format("%s:%s", Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_SAVEINSTANCESTATE, Long.valueOf(System.currentTimeMillis()));
            com.alibaba.sdk.android.man.crashreporter.b.a.e(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_SAVEINSTANCESTATE);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i) {
        try {
            BaseDataContent baseDataContentA = this.f245a.a();
            if (baseDataContentA == null) {
                baseDataContentA = new BaseDataContent();
            }
            if (i == 2) {
                this.f244a.a(MotuCrashReporter.getInstance().getConfigure(), baseDataContentA, 2);
            } else if (i == 1) {
                this.f244a.a(MotuCrashReporter.getInstance().getConfigure(), baseDataContentA, 1);
            }
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("write app status err", e);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0034  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.lang.String c() {
        /*
            r4 = this;
            android.content.Context r0 = r4.f243a
            java.lang.String r1 = ""
            if (r0 == 0) goto L34
            android.content.pm.PackageManager r0 = r0.getPackageManager()     // Catch: java.lang.Exception -> L2e
            if (r0 == 0) goto L34
            android.content.ComponentName r2 = r4.a     // Catch: java.lang.Exception -> L2e
            if (r2 == 0) goto L34
            android.content.ComponentName r2 = r4.a     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L27 java.lang.Exception -> L2e
            r3 = 128(0x80, float:1.8E-43)
            android.content.pm.ActivityInfo r0 = r0.getActivityInfo(r2, r3)     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L27 java.lang.Exception -> L2e
            if (r0 == 0) goto L34
            android.os.Bundle r2 = r0.metaData     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L27 java.lang.Exception -> L2e
            if (r2 == 0) goto L34
            android.os.Bundle r0 = r0.metaData     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L27 java.lang.Exception -> L2e
            java.lang.String r2 = "bundleLocation"
            java.lang.String r0 = r0.getString(r2)     // Catch: android.content.pm.PackageManager.NameNotFoundException -> L27 java.lang.Exception -> L2e
            goto L35
        L27:
            r0 = move-exception
            java.lang.String r2 = "get bundle failed."
            com.alibaba.sdk.android.man.crashreporter.b.a.d(r2, r0)     // Catch: java.lang.Exception -> L2e
            goto L34
        L2e:
            r0 = move-exception
            java.lang.String r2 = "system error, getBundle failed"
            com.alibaba.sdk.android.man.crashreporter.b.a.d(r2, r0)
        L34:
            r0 = r1
        L35:
            if (r0 == 0) goto L38
            r1 = r0
        L38:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.man.crashreporter.a.a.a.a.a.c():java.lang.String");
    }

    private String d() {
        ComponentName componentName = this.a;
        return componentName != null ? componentName.getClassName() : "";
    }

    public String b() {
        return !i.a((CharSequence) this.q) ? this.q : "";
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.a.a.c
    public void a(Map<com.alibaba.sdk.android.man.crashreporter.global.a, String> map) {
        map.put(com.alibaba.sdk.android.man.crashreporter.global.a.ACTIVITY, d());
        map.put(com.alibaba.sdk.android.man.crashreporter.global.a.ACTIVITY_STATUS, b());
        map.put(com.alibaba.sdk.android.man.crashreporter.global.a.BUNDLE, c());
    }
}
