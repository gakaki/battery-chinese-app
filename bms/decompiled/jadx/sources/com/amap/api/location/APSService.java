package com.amap.api.location;

import android.app.Notification;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.IBinder;
import com.amap.api.col.p1093sl.C0627f;
import com.amap.api.col.p1093sl.C0757jv;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.facebook.common.callercontext.ContextChain;

/* JADX INFO: loaded from: classes.dex */
public class APSService extends Service {

    /* JADX INFO: renamed from: a */
    C0627f f2942a;

    /* JADX INFO: renamed from: b */
    int f2943b = 0;

    /* JADX INFO: renamed from: c */
    boolean f2944c = false;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        try {
            return this.f2942a.m1785a(intent);
        } catch (Throwable th) {
            C1079b.m4607a(th, "APSService", "onBind");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3799a(Context context) {
        try {
            if (this.f2942a == null) {
                this.f2942a = new C0627f(context);
            }
            this.f2942a.m1786a();
        } catch (Throwable th) {
            C1079b.m4607a(th, "APSService", "onCreate");
        }
        super.onCreate();
    }

    @Override // android.app.Service
    public void onCreate() {
        m3799a(this);
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        int i3;
        if (intent != null) {
            try {
                int intExtra = intent.getIntExtra(C0757jv.f1885f, 0);
                if (intExtra == 1) {
                    int intExtra2 = intent.getIntExtra(ContextChain.TAG_INFRA, 0);
                    Notification notification = (Notification) intent.getParcelableExtra(C0757jv.f1886g);
                    if (intExtra2 != 0 && notification != null) {
                        startForeground(intExtra2, notification);
                        this.f2944c = true;
                        this.f2943b++;
                    }
                } else if (intExtra == 2) {
                    if (intent.getBooleanExtra("j", true) && (i3 = this.f2943b) > 0) {
                        this.f2943b = i3 - 1;
                    }
                    if (this.f2943b <= 0) {
                        stopForeground(true);
                        this.f2944c = false;
                    } else {
                        stopForeground(false);
                    }
                }
            } catch (Throwable unused) {
            }
        }
        try {
            return this.f2942a.m1787b();
        } catch (Throwable th) {
            C1079b.m4607a(th, "APSService", "onStartCommand");
            return super.onStartCommand(intent, i, i2);
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        try {
            this.f2942a.m1788c();
            if (this.f2944c) {
                stopForeground(true);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "APSService", "onDestroy");
        }
        super.onDestroy();
    }
}
