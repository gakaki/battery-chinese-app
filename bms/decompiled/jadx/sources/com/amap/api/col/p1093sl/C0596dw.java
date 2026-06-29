package com.amap.api.col.p1093sl;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dw */
/* JADX INFO: compiled from: ThreadUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class C0596dw {

    /* JADX INFO: renamed from: b */
    private static volatile C0596dw f709b;

    /* JADX INFO: renamed from: a */
    private C0820md f710a;

    /* JADX INFO: renamed from: a */
    public static C0596dw m1505a() {
        if (f709b == null) {
            synchronized (C0596dw.class) {
                if (f709b == null) {
                    f709b = new C0596dw();
                }
            }
        }
        return f709b;
    }

    /* JADX INFO: renamed from: b */
    public static void m1506b() {
        if (f709b != null) {
            try {
                if (f709b.f710a != null) {
                    f709b.f710a.m3344e();
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            f709b.f710a = null;
            f709b = null;
        }
    }

    private C0596dw() {
        this.f710a = null;
        this.f710a = C0597dx.m1510a("AMapThreadUtil");
    }

    /* JADX INFO: renamed from: a */
    public final void m1508a(AbstractRunnableC0821me abstractRunnableC0821me) {
        try {
            this.f710a.m3341a(abstractRunnableC0821me);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m1507b(AbstractRunnableC0821me abstractRunnableC0821me) {
        if (abstractRunnableC0821me != null) {
            try {
                abstractRunnableC0821me.cancelTask();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }
}
