package com.amap.api.col.p1093sl;

import android.content.Context;
import java.lang.ref.WeakReference;

/* JADX INFO: renamed from: com.amap.api.col.3sl.li */
/* JADX INFO: compiled from: MarkInfoManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0798li {

    /* JADX INFO: renamed from: a */
    static WeakReference<C0796lg> f2208a;

    /* JADX INFO: renamed from: a */
    public static void m3189a(final String str, final Context context) {
        C0759jx.m2896d().submit(new Runnable() { // from class: com.amap.api.col.3sl.li.1
            @Override // java.lang.Runnable
            public final void run() {
                synchronized (C0798li.class) {
                    try {
                        String strM2589a = C0724ip.m2589a(C0729iu.m2664a(str));
                        C0796lg c0796lgM3211a = C0803ln.m3211a(C0798li.f2208a);
                        C0803ln.m3216a(context, c0796lgM3211a, C0757jv.f1889j, 50, 102400, "10");
                        if (c0796lgM3211a.f2203e == null) {
                            c0796lgM3211a.f2203e = new C0776kn(new C0779kq(new C0778kp()));
                        }
                        C0797lh.m3186a(strM2589a, C0729iu.m2664a(" \"timestamp\":\"" + C0729iu.m2653a(System.currentTimeMillis(), "yyyyMMdd HH:mm:ss") + "\",\"details\":" + str), c0796lgM3211a);
                    } finally {
                    }
                }
            }
        });
    }
}
