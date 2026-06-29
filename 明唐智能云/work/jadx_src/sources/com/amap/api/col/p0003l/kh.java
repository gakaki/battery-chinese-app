package com.amap.api.col.p0003l;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: RssiManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class kh {
    public static long a(int i, int i2) {
        return (((long) i2) & 4294967295L) | ((((long) i) & 4294967295L) << 32);
    }

    public static synchronized void a(List<kl> list) {
        if (list != null) {
            if (!list.isEmpty()) {
                ArrayList arrayList = new ArrayList(list.size());
                for (kl klVar : list) {
                    if (klVar instanceof kn) {
                        kn knVar = (kn) klVar;
                        arrayList.add(new a(knVar.j, knVar.k, knVar.c));
                    } else if (klVar instanceof ko) {
                        ko koVar = (ko) klVar;
                        arrayList.add(new a(koVar.j, koVar.k, koVar.c));
                    } else if (klVar instanceof kp) {
                        kp kpVar = (kp) klVar;
                        arrayList.add(new a(kpVar.j, kpVar.k, kpVar.c));
                    } else if (klVar instanceof km) {
                        km kmVar = (km) klVar;
                        arrayList.add(new a(kmVar.k, kmVar.l, kmVar.c));
                    }
                }
                kg.a().a(arrayList);
            }
        }
    }

    public static synchronized void b(List<ks> list) {
        if (list != null) {
            if (!list.isEmpty()) {
                ArrayList arrayList = new ArrayList(list.size());
                for (ks ksVar : list) {
                    arrayList.add(new b(ksVar.a, ksVar.c));
                }
                kg.a().b(arrayList);
            }
        }
    }

    public static synchronized short a(long j) {
        return kg.a().a(j);
    }

    public static synchronized short b(long j) {
        return kg.a().b(j);
    }

    /* JADX INFO: compiled from: RssiManager.java */
    public static class a implements kf {
        private int a;
        private int b;
        private int c;

        a(int i, int i2, int i3) {
            this.a = i;
            this.b = i2;
            this.c = i3;
        }

        @Override // com.amap.api.col.p0003l.kf
        public final long a() {
            return kh.a(this.a, this.b);
        }

        @Override // com.amap.api.col.p0003l.kf
        public final int b() {
            return this.c;
        }
    }

    /* JADX INFO: compiled from: RssiManager.java */
    public static class b implements kf {
        private long a;
        private int b;

        b(long j, int i) {
            this.a = j;
            this.b = i;
        }

        @Override // com.amap.api.col.p0003l.kf
        public final long a() {
            return this.a;
        }

        @Override // com.amap.api.col.p0003l.kf
        public final int b() {
            return this.b;
        }
    }
}
