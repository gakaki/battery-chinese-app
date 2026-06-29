package com.amap.api.col.s;

import android.content.Context;

/* JADX INFO: compiled from: AdiuManager.java */
/* JADX INFO: loaded from: classes.dex */
public class cs {
    private static cs a;
    private final Context b;
    private final String c = cz.a(ci.c("RYW1hcF9kZXZpY2VfYWRpdQ"));

    private cs(Context context) {
        this.b = context.getApplicationContext();
    }

    public static cs a(Context context) {
        if (a == null) {
            synchronized (cs.class) {
                if (a == null) {
                    a = new cs(context);
                }
            }
        }
        return a;
    }

    public final synchronized void a() {
        try {
            if (ca.c() == null) {
                ca.a(cw.a());
            }
        } catch (Throwable unused) {
        }
    }

    public final void a(String str) {
        ct.a(this.b).a(this.c);
        ct.a(this.b).b(str);
    }
}
