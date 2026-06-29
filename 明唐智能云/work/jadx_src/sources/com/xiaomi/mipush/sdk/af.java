package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class af {
    private static volatile af a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f508a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private List<x> f509a = new ArrayList();

    private af(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f508a = applicationContext;
        if (applicationContext == null) {
            this.f508a = context;
        }
    }

    public static af a(Context context) {
        if (a == null) {
            synchronized (af.class) {
                if (a == null) {
                    a = new af(context);
                }
            }
        }
        return a;
    }

    public int a(String str) {
        synchronized (this.f509a) {
            x xVar = new x();
            xVar.f549a = str;
            if (this.f509a.contains(xVar)) {
                for (x xVar2 : this.f509a) {
                    if (xVar2.equals(xVar)) {
                        return xVar2.a;
                    }
                }
            }
            return 0;
        }
    }

    public synchronized String a(au auVar) {
        return this.f508a.getSharedPreferences("mipush_extra", 0).getString(auVar.name(), "");
    }

    public synchronized void a(au auVar, String str) {
        SharedPreferences sharedPreferences = this.f508a.getSharedPreferences("mipush_extra", 0);
        sharedPreferences.edit().putString(auVar.name(), str).commit();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m256a(String str) {
        synchronized (this.f509a) {
            x xVar = new x();
            xVar.a = 0;
            xVar.f549a = str;
            if (this.f509a.contains(xVar)) {
                this.f509a.remove(xVar);
            }
            this.f509a.add(xVar);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m257a(String str) {
        synchronized (this.f509a) {
            x xVar = new x();
            xVar.f549a = str;
            return this.f509a.contains(xVar);
        }
    }

    public void b(String str) {
        synchronized (this.f509a) {
            x xVar = new x();
            xVar.f549a = str;
            if (this.f509a.contains(xVar)) {
                Iterator<x> it = this.f509a.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    x next = it.next();
                    if (xVar.equals(next)) {
                        xVar = next;
                        break;
                    }
                }
            }
            xVar.a++;
            this.f509a.remove(xVar);
            this.f509a.add(xVar);
        }
    }

    public void c(String str) {
        synchronized (this.f509a) {
            x xVar = new x();
            xVar.f549a = str;
            if (this.f509a.contains(xVar)) {
                this.f509a.remove(xVar);
            }
        }
    }
}
