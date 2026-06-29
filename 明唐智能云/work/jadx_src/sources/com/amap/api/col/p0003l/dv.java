package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: ThreadUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class dv {
    private static volatile dv b;
    private jd a;

    public static dv a() {
        if (b == null) {
            synchronized (dv.class) {
                if (b == null) {
                    b = new dv();
                }
            }
        }
        return b;
    }

    public static void b() {
        if (b != null) {
            try {
                if (b.a != null) {
                    b.a.e();
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            b.a = null;
            b = null;
        }
    }

    private dv() {
        this.a = null;
        this.a = dw.a("AMapThreadUtil");
    }

    public final void a(je jeVar) {
        try {
            this.a.a(jeVar);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void b(je jeVar) {
        if (jeVar != null) {
            try {
                jeVar.cancelTask();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }
}
