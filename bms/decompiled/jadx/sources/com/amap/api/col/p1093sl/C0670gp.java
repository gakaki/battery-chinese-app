package com.amap.api.col.p1093sl;

import java.util.HashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gp */
/* JADX INFO: compiled from: RequestCacheControl.java */
/* JADX INFO: loaded from: classes.dex */
public class C0670gp {

    /* JADX INFO: renamed from: a */
    private static volatile C0670gp f1133a;

    /* JADX INFO: renamed from: b */
    private HashMap<String, C0671gq> f1134b = new HashMap<>();

    /* JADX INFO: renamed from: a */
    public static C0670gp m2114a() {
        if (f1133a == null) {
            synchronized (C0670gp.class) {
                if (f1133a == null) {
                    f1133a = new C0670gp();
                }
            }
        }
        return f1133a;
    }

    /* JADX INFO: renamed from: a */
    public final synchronized C0671gq m2116a(String str) {
        return this.f1134b.get(str);
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m2120a(String str, C0671gq c0671gq) {
        this.f1134b.put(str, c0671gq);
    }

    /* JADX INFO: renamed from: a */
    public final c m2115a(b bVar) {
        c cVarM2134a;
        if (bVar == null) {
            return null;
        }
        for (C0671gq c0671gq : this.f1134b.values()) {
            if (c0671gq != null && (cVarM2134a = c0671gq.m2134a(bVar)) != null) {
                return cVarM2134a;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public final void m2118a(b bVar, Object obj) {
        for (C0671gq c0671gq : this.f1134b.values()) {
            if (c0671gq != null) {
                c0671gq.m2136a(bVar, obj);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2121b(b bVar) {
        if (bVar == null) {
            return false;
        }
        for (C0671gq c0671gq : this.f1134b.values()) {
            if (c0671gq != null && c0671gq.m2139b(bVar)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public final void m2117a(a aVar) {
        if (aVar == null) {
            return;
        }
        for (C0671gq c0671gq : this.f1134b.values()) {
            if (c0671gq != null) {
                c0671gq.mo2135a(aVar);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2119a(String str, a aVar) {
        C0671gq c0671gq;
        if (str == null || aVar == null || (c0671gq = this.f1134b.get(str)) == null) {
            return;
        }
        c0671gq.mo2135a(aVar);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gp$c */
    /* JADX INFO: compiled from: RequestCacheControl.java */
    static class c {

        /* JADX INFO: renamed from: a */
        Object f1141a;

        /* JADX INFO: renamed from: b */
        boolean f1142b;

        public c(Object obj, boolean z) {
            this.f1141a = obj;
            this.f1142b = z;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gp$b */
    /* JADX INFO: compiled from: RequestCacheControl.java */
    static class b {

        /* JADX INFO: renamed from: a */
        String f1139a;

        /* JADX INFO: renamed from: b */
        Object f1140b;

        b() {
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && getClass() == obj.getClass()) {
                b bVar = (b) obj;
                String str = this.f1139a;
                if (str == null) {
                    return bVar.f1139a == null && this.f1140b == bVar.f1140b;
                }
                if (str.equals(bVar.f1139a) && this.f1140b == bVar.f1140b) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            String str = this.f1139a;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            Object obj = this.f1140b;
            return iHashCode + (obj != null ? obj.hashCode() : 0);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gp$a */
    /* JADX INFO: compiled from: RequestCacheControl.java */
    static class a {

        /* JADX INFO: renamed from: a */
        private boolean f1135a = true;

        /* JADX INFO: renamed from: b */
        private long f1136b = 86400;

        /* JADX INFO: renamed from: c */
        private int f1137c = 10;

        /* JADX INFO: renamed from: d */
        private double f1138d = 0.0d;

        /* JADX INFO: renamed from: a */
        public final void m2122a(double d) {
            this.f1138d = d;
        }

        /* JADX INFO: renamed from: a */
        public final void m2123a(int i) {
            this.f1137c = i;
        }

        /* JADX INFO: renamed from: a */
        public final void m2124a(long j) {
            this.f1136b = j;
        }

        /* JADX INFO: renamed from: a */
        public final void m2125a(boolean z) {
            this.f1135a = z;
        }

        /* JADX INFO: renamed from: a */
        public final boolean m2126a() {
            return this.f1135a;
        }

        /* JADX INFO: renamed from: b */
        public final long m2127b() {
            return this.f1136b;
        }

        /* JADX INFO: renamed from: c */
        public final int m2128c() {
            return this.f1137c;
        }

        /* JADX INFO: renamed from: d */
        public final double m2129d() {
            return this.f1138d;
        }

        a() {
        }
    }
}
