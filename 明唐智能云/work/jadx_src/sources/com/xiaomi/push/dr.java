package com.xiaomi.push;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
public class dr {
    private static volatile dr a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f691a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private a f692a;

    public interface a {
        void a();
    }

    private dr(Context context) {
        this.f691a = context;
    }

    public static int a(int i) {
        return Math.max(60, i);
    }

    public static dr a(Context context) {
        if (a == null) {
            synchronized (dr.class) {
                if (a == null) {
                    a = new dr(context);
                }
            }
        }
        return a;
    }

    private void a(com.xiaomi.push.service.ba baVar, al alVar, boolean z) {
        if (baVar.a(ho.UploadSwitch.a(), true)) {
            dv dvVar = new dv(this.f691a);
            if (z) {
                alVar.a((al.a) dvVar, a(baVar.a(ho.UploadFrequency.a(), RemoteMessageConst.DEFAULT_TTL)));
            } else {
                alVar.m313a((al.a) dvVar);
            }
        }
    }

    private boolean a() {
        try {
            ((Application) (this.f691a instanceof Application ? this.f691a : this.f691a.getApplicationContext())).registerActivityLifecycleCallbacks(new dl(this.f691a, String.valueOf(System.currentTimeMillis() / 1000)));
            return true;
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        a aVar;
        al alVarA = al.a(this.f691a);
        com.xiaomi.push.service.ba baVarA = com.xiaomi.push.service.ba.a(this.f691a);
        SharedPreferences sharedPreferences = this.f691a.getSharedPreferences("mipush_extra", 0);
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = sharedPreferences.getLong("first_try_ts", jCurrentTimeMillis);
        if (j == jCurrentTimeMillis) {
            sharedPreferences.edit().putLong("first_try_ts", jCurrentTimeMillis).commit();
        }
        if (Math.abs(jCurrentTimeMillis - j) < 172800000) {
            return;
        }
        a(baVarA, alVarA, false);
        if (baVarA.a(ho.StorageCollectionSwitch.a(), true)) {
            int iA = a(baVarA.a(ho.StorageCollectionFrequency.a(), RemoteMessageConst.DEFAULT_TTL));
            alVarA.a(new du(this.f691a, iA), iA, 0);
        }
        if (m.m768a(this.f691a) && (aVar = this.f692a) != null) {
            aVar.a();
        }
        if (baVarA.a(ho.ActivityTSSwitch.a(), false)) {
            a();
        }
        a(baVarA, alVarA, true);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m419a() {
        al.a(this.f691a).a(new ds(this));
    }
}
