package com.amap.api.col.p0003l;

import android.content.Context;

/* JADX INFO: compiled from: AdiuManager.java */
/* JADX INFO: loaded from: classes.dex */
public class gk {
    private static gk a;
    private final Context b;
    private final String c = gr.a(fv.c("RYW1hcF9kZXZpY2VfYWRpdQ"));

    private gk(Context context) {
        this.b = context.getApplicationContext();
    }

    public static gk a(Context context) {
        if (a == null) {
            synchronized (gk.class) {
                if (a == null) {
                    a = new gk(context);
                }
            }
        }
        return a;
    }

    public final synchronized void a() {
        try {
            if (fm.c() == null) {
                fm.a(go.a());
            }
        } catch (Throwable unused) {
        }
    }

    public final void a(String str) {
        gl.a(this.b).a(this.c);
        gl.a(this.b).b(str);
    }
}
