package com.alibaba.mtl.appmonitor;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import com.alibaba.mtl.appmonitor.a.f;
import com.alibaba.mtl.appmonitor.d.j;
import com.alibaba.mtl.log.d.i;
import com.alibaba.mtl.log.d.s;

/* JADX INFO: compiled from: BackgroundTrigger.java */
/* JADX INFO: loaded from: classes.dex */
class a implements Runnable {
    private static boolean j = false;
    private static boolean l = false;
    private Application b;
    private boolean k = true;

    public static void init(Application application) {
        if (j) {
            return;
        }
        i.a("BackgroundTrigger", "init BackgroundTrigger");
        l = a(application.getApplicationContext());
        a aVar = new a(application);
        if (l) {
            s.a().a(4, aVar, com.heytap.mcssdk.constant.a.d);
        } else if (Build.VERSION.SDK_INT >= 14) {
            aVar.getClass();
            application.registerActivityLifecycleCallbacks(aVar.new C0017a(aVar));
        }
        j = true;
    }

    public a(Application application) {
        this.b = application;
    }

    @Override // java.lang.Runnable
    public void run() {
        int i = 0;
        i.a("BackgroundTrigger", "[bg check]");
        boolean zB = com.alibaba.mtl.log.d.b.b(this.b.getApplicationContext());
        if (this.k != zB) {
            this.k = zB;
            if (zB) {
                j.a().j();
                f[] fVarArrValues = f.values();
                int length = fVarArrValues.length;
                while (i < length) {
                    f fVar = fVarArrValues[i];
                    AppMonitorDelegate.setStatisticsInterval(fVar, fVar.c());
                    i++;
                }
                com.alibaba.mtl.log.a.l();
            } else {
                f[] fVarArrValues2 = f.values();
                int length2 = fVarArrValues2.length;
                while (i < length2) {
                    f fVar2 = fVarArrValues2[i];
                    AppMonitorDelegate.setStatisticsInterval(fVar2, fVar2.d());
                    i++;
                }
                AppMonitorDelegate.triggerUpload();
                com.alibaba.mtl.log.a.k();
            }
        }
        if (l) {
            s.a().a(4, this, com.heytap.mcssdk.constant.a.d);
        }
    }

    /* JADX INFO: renamed from: com.alibaba.mtl.appmonitor.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: BackgroundTrigger.java */
    class C0017a implements Application.ActivityLifecycleCallbacks {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private Runnable f142a;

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

        C0017a(Runnable runnable) {
            this.f142a = runnable;
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
            s.a().f(4);
            s.a().a(4, this.f142a, com.heytap.mcssdk.constant.a.d);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
            s.a().f(4);
            s.a().a(4, this.f142a, com.heytap.mcssdk.constant.a.d);
        }
    }

    private static boolean a(Context context) {
        String strA = com.alibaba.mtl.log.d.b.a(context);
        i.a("BackgroundTrigger", "[checkRuningProcess]:", strA);
        return (TextUtils.isEmpty(strA) || strA.indexOf(":") == -1) ? false : true;
    }
}
