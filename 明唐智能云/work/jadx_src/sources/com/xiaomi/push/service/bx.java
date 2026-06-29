package com.xiaomi.push.service;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class bx implements ar {
    private static volatile bx a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f1416a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    Context f1417a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private SharedPreferences f1418a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile boolean f1420a = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ConcurrentHashMap<String, a> f1419a = new ConcurrentHashMap<>();

    public static abstract class a implements Runnable {
        long a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        String f1421a;

        a(String str, long j) {
            this.f1421a = str;
            this.a = j;
        }

        abstract void a(bx bxVar);

        @Override // java.lang.Runnable
        public void run() {
            if (bx.a != null) {
                Context context = bx.a.f1417a;
                if (com.xiaomi.push.bj.d(context)) {
                    if (System.currentTimeMillis() - bx.a.f1418a.getLong(":ts-" + this.f1421a, 0L) > this.a || com.xiaomi.push.ai.a(context)) {
                        com.xiaomi.push.t.a(bx.a.f1418a.edit().putLong(":ts-" + this.f1421a, System.currentTimeMillis()));
                        a(bx.a);
                    }
                }
            }
        }
    }

    private bx(Context context) {
        this.f1417a = context.getApplicationContext();
        this.f1418a = context.getSharedPreferences("sync", 0);
    }

    public static bx a(Context context) {
        if (a == null) {
            synchronized (bx.class) {
                if (a == null) {
                    a = new bx(context);
                }
            }
        }
        return a;
    }

    public String a(String str, String str2) {
        return this.f1418a.getString(str + ":" + str2, "");
    }

    @Override // com.xiaomi.push.service.ar
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void mo862a() {
        if (this.f1420a) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f1416a < com.heytap.mcssdk.constant.a.e) {
            return;
        }
        this.f1416a = jCurrentTimeMillis;
        this.f1420a = true;
        com.xiaomi.push.al.a(this.f1417a).a(new by(this), (int) (Math.random() * 10.0d));
    }

    public void a(a aVar) {
        if (this.f1419a.putIfAbsent(aVar.f1421a, aVar) == null) {
            com.xiaomi.push.al.a(this.f1417a).a(aVar, ((int) (Math.random() * 30.0d)) + 10);
        }
    }

    public void a(String str, String str2, String str3) {
        com.xiaomi.push.t.a(a.f1418a.edit().putString(str + ":" + str2, str3));
    }
}
