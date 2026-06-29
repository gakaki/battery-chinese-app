package com.xiaomi.push;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;

/* JADX INFO: loaded from: classes2.dex */
final class p implements Runnable {
    final /* synthetic */ ComponentName a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ Context f1281a;

    p(Context context, ComponentName componentName) {
        this.f1281a = context;
        this.a = componentName;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            PackageManager packageManager = this.f1281a.getPackageManager();
            if (packageManager.getComponentEnabledSetting(this.a) != 2) {
                packageManager.setComponentEnabledSetting(this.a, 2, 1);
            }
        } catch (Throwable th) {
            com.xiaomi.channel.commonutils.logger.b.m235a("close static register of network status receiver failed:" + th);
        }
    }
}
