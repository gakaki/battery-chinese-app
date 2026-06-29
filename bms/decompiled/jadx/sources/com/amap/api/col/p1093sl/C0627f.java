package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.Intent;
import android.os.IBinder;
import android.os.Messenger;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;

/* JADX INFO: renamed from: com.amap.api.col.3sl.f */
/* JADX INFO: compiled from: ApsServiceCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0627f {

    /* JADX INFO: renamed from: a */
    C0600e f966a;

    /* JADX INFO: renamed from: b */
    Context f967b;

    /* JADX INFO: renamed from: c */
    Messenger f968c = null;

    public C0627f(Context context) {
        this.f966a = null;
        this.f967b = null;
        this.f967b = context.getApplicationContext();
        this.f966a = new C0600e(this.f967b);
    }

    /* JADX INFO: renamed from: a */
    public final IBinder m1785a(Intent intent) {
        this.f966a.m1602b(intent);
        this.f966a.m1598a(intent);
        Messenger messenger = new Messenger(this.f966a.m1601b());
        this.f968c = messenger;
        return messenger.getBinder();
    }

    /* JADX INFO: renamed from: a */
    public final void m1786a() {
        try {
            C0600e.m1594e();
            this.f966a.f732j = C1087j.m4727b();
            this.f966a.f733k = C1087j.m4706a();
            this.f966a.m1597a();
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "onCreate");
        }
    }

    /* JADX INFO: renamed from: b */
    public final int m1787b() {
        C0600e c0600e = this.f966a;
        return (c0600e == null || c0600e.f736n.isSelfStartServiceEnable()) ? 3 : 2;
    }

    /* JADX INFO: renamed from: c */
    public final void m1788c() {
        try {
            C0600e c0600e = this.f966a;
            if (c0600e != null) {
                c0600e.m1601b().sendEmptyMessage(11);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "onDestroy");
        }
    }
}
