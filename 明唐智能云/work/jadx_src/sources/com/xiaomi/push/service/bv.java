package com.xiaomi.push.service;

import android.content.SharedPreferences;
import com.xiaomi.push.ao;
import com.xiaomi.push.dw;
import com.xiaomi.push.dx;
import com.xiaomi.push.gz;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class bv {
    private static bv a = new bv();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static String f1411a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ao.b f1412a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private dw.a f1413a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private List<a> f1414a = new ArrayList();

    public static abstract class a {
        public void a(dw.a aVar) {
        }

        public void a(dx.b bVar) {
        }
    }

    private bv() {
    }

    public static bv a() {
        return a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static synchronized String m855a() {
        if (f1411a == null) {
            SharedPreferences sharedPreferences = com.xiaomi.push.v.m894a().getSharedPreferences("XMPushServiceConfig", 0);
            String string = sharedPreferences.getString("DeviceUUID", null);
            f1411a = string;
            if (string == null) {
                String strA = com.xiaomi.push.j.a(com.xiaomi.push.v.m894a(), false);
                f1411a = strA;
                if (strA != null) {
                    sharedPreferences.edit().putString("DeviceUUID", f1411a).commit();
                }
            }
        }
        return f1411a;
    }

    private void b() throws Throwable {
        if (this.f1413a == null) {
            d();
        }
    }

    private void c() {
        if (this.f1412a != null) {
            return;
        }
        bw bwVar = new bw(this);
        this.f1412a = bwVar;
        gz.a(bwVar);
    }

    private void d() throws Throwable {
        BufferedInputStream bufferedInputStream;
        Throwable th;
        Exception e;
        try {
            try {
                bufferedInputStream = new BufferedInputStream(com.xiaomi.push.v.m894a().openFileInput("XMCloudCfg"));
                try {
                    this.f1413a = dw.a.b(com.xiaomi.push.b.a(bufferedInputStream));
                    bufferedInputStream.close();
                } catch (Exception e2) {
                    e = e2;
                    com.xiaomi.channel.commonutils.logger.b.m235a("load config failure: " + e.getMessage());
                }
            } catch (Throwable th2) {
                th = th2;
                com.xiaomi.push.ab.a(bufferedInputStream);
                throw th;
            }
        } catch (Exception e3) {
            bufferedInputStream = null;
            e = e3;
        } catch (Throwable th3) {
            bufferedInputStream = null;
            th = th3;
            com.xiaomi.push.ab.a(bufferedInputStream);
            throw th;
        }
        com.xiaomi.push.ab.a(bufferedInputStream);
        if (this.f1413a == null) {
            this.f1413a = new dw.a();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        try {
            if (this.f1413a != null) {
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(com.xiaomi.push.v.m894a().openFileOutput("XMCloudCfg", 0));
                com.xiaomi.push.c cVarA = com.xiaomi.push.c.a(bufferedOutputStream);
                this.f1413a.a(cVarA);
                cVarA.m364a();
                bufferedOutputStream.close();
            }
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("save config failure: " + e.getMessage());
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    int m858a() throws Throwable {
        b();
        dw.a aVar = this.f1413a;
        if (aVar != null) {
            return aVar.c();
        }
        return 0;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public dw.a m859a() throws Throwable {
        b();
        return this.f1413a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    synchronized void m860a() {
        this.f1414a.clear();
    }

    void a(dx.b bVar) {
        a[] aVarArr;
        if (bVar.m447d() && bVar.d() > m858a()) {
            c();
        }
        synchronized (this) {
            aVarArr = (a[]) this.f1414a.toArray(new a[this.f1414a.size()]);
        }
        for (a aVar : aVarArr) {
            aVar.a(bVar);
        }
    }

    public synchronized void a(a aVar) {
        this.f1414a.add(aVar);
    }
}
