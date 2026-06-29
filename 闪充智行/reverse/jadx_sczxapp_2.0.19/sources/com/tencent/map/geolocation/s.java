package com.tencent.map.geolocation;

import android.app.Notification;
import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import c.t.m.g.f8;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes2.dex */
public class s extends Service {
    public static boolean removeNotification = true;
    public volatile boolean isStartForeground = false;
    public MyBinder mBinder = new MyBinder();

    /* JADX INFO: compiled from: TML */
    public class MyBinder extends Binder {
        public MyBinder() {
        }

        public s getService() {
            return s.this;
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        try {
            Notification notification = (Notification) intent.getExtras().get("LocNotification");
            int iIntValue = ((Integer) intent.getExtras().get("LocNotificationId")).intValue();
            if (iIntValue <= 0 || notification == null || this.isStartForeground) {
                return null;
            }
            startForeground(iIntValue, notification);
            if (f8.e()) {
                f8.d("LOC", "startForeground");
            }
            this.isStartForeground = true;
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        if (this.isStartForeground) {
            this.isStartForeground = false;
            try {
                stopForeground(removeNotification);
            } catch (Throwable unused) {
            }
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        return super.onStartCommand(intent, i, i2);
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        if (this.isStartForeground) {
            this.isStartForeground = false;
            try {
                stopForeground(removeNotification);
                if (f8.e()) {
                    f8.d("LOC", "stopForeground");
                }
            } catch (Throwable unused) {
            }
        }
        return super.onUnbind(intent);
    }
}
