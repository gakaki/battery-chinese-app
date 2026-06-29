package com.xiaomi.push;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.SystemClock;
import androidx.core.app.NotificationCompat;
import com.xiaomi.push.eu;

/* JADX INFO: loaded from: classes2.dex */
class ev implements eu.a {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected Context f790a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private PendingIntent f789a = null;
    private volatile long a = 0;

    public ev(Context context) {
        this.f790a = null;
        this.f790a = context;
    }

    private void a(AlarmManager alarmManager, long j, PendingIntent pendingIntent) {
        try {
            AlarmManager.class.getMethod("setExact", Integer.TYPE, Long.TYPE, PendingIntent.class).invoke(alarmManager, 2, Long.valueOf(j), pendingIntent);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.d("[Alarm] invoke setExact method meet error. " + e);
        }
    }

    @Override // com.xiaomi.push.eu.a
    public void a() {
        if (this.f789a != null) {
            try {
                ((AlarmManager) this.f790a.getSystemService(NotificationCompat.CATEGORY_ALARM)).cancel(this.f789a);
            } catch (Exception unused) {
            } catch (Throwable th) {
                this.f789a = null;
                com.xiaomi.channel.commonutils.logger.b.c("[Alarm] unregister timer");
                this.a = 0L;
                throw th;
            }
            this.f789a = null;
            com.xiaomi.channel.commonutils.logger.b.c("[Alarm] unregister timer");
            this.a = 0L;
        }
        this.a = 0L;
    }

    public void a(Intent intent, long j) {
        AlarmManager alarmManager = (AlarmManager) this.f790a.getSystemService(NotificationCompat.CATEGORY_ALARM);
        this.f789a = Build.VERSION.SDK_INT >= 31 ? PendingIntent.getBroadcast(this.f790a, 0, intent, 33554432) : PendingIntent.getBroadcast(this.f790a, 0, intent, 0);
        if (Build.VERSION.SDK_INT >= 23) {
            bk.a((Object) alarmManager, "setExactAndAllowWhileIdle", 2, Long.valueOf(j), this.f789a);
        } else {
            a(alarmManager, j, this.f789a);
        }
        com.xiaomi.channel.commonutils.logger.b.c("[Alarm] register timer " + j);
    }

    @Override // com.xiaomi.push.eu.a
    public void a(boolean z) {
        long jM870a = com.xiaomi.push.service.o.a(this.f790a).m870a();
        if (z || this.a != 0) {
            if (z) {
                a();
            }
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (!z && this.a != 0) {
                if (this.a <= jElapsedRealtime) {
                    this.a += jM870a;
                    if (this.a < jElapsedRealtime) {
                    }
                }
                Intent intent = new Intent(com.xiaomi.push.service.bk.p);
                intent.setPackage(this.f790a.getPackageName());
                a(intent, this.a);
            }
            jM870a -= jElapsedRealtime % jM870a;
            this.a = jElapsedRealtime + jM870a;
            Intent intent2 = new Intent(com.xiaomi.push.service.bk.p);
            intent2.setPackage(this.f790a.getPackageName());
            a(intent2, this.a);
        }
    }

    @Override // com.xiaomi.push.eu.a
    /* JADX INFO: renamed from: a */
    public boolean mo522a() {
        return this.a != 0;
    }
}
