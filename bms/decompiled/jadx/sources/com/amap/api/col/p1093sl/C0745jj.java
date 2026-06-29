package com.amap.api.col.p1093sl;

import android.content.Context;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jj */
/* JADX INFO: compiled from: AdiuManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0745jj {

    /* JADX INFO: renamed from: a */
    private static C0745jj f1819a;

    /* JADX INFO: renamed from: b */
    private final Context f1820b;

    /* JADX INFO: renamed from: c */
    private final String f1821c = C0752jq.m2841a(C0729iu.m2670c("RYW1hcF9kZXZpY2VfYWRpdQ"));

    private C0745jj(Context context) {
        this.f1820b = context.getApplicationContext();
    }

    /* JADX INFO: renamed from: a */
    public static C0745jj m2809a(Context context) {
        if (f1819a == null) {
            synchronized (C0745jj.class) {
                if (f1819a == null) {
                    f1819a = new C0745jj(context);
                }
            }
        }
        return f1819a;
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m2810a() {
        try {
            if (C0720il.m2518c() == null) {
                C0720il.m2509a(C0749jn.m2828a());
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2811a(String str) {
        C0746jk.m2813a(this.f1820b).m2817a(this.f1821c);
        C0746jk.m2813a(this.f1820b).m2818b(str);
    }
}
