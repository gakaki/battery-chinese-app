package com.amap.api.col.p1093sl;

import java.util.ArrayList;
import java.util.List;
import net.lingala.zip4j.util.InternalZipConstants;

/* JADX INFO: renamed from: com.amap.api.col.3sl.nh */
/* JADX INFO: compiled from: RssiManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0851nh {
    /* JADX INFO: renamed from: a */
    public static long m3504a(int i, int i2) {
        return (((long) i2) & InternalZipConstants.ZIP_64_SIZE_LIMIT) | ((((long) i) & InternalZipConstants.ZIP_64_SIZE_LIMIT) << 32);
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m3506a(List<AbstractC0855nl> list) {
        if (list != null) {
            if (!list.isEmpty()) {
                ArrayList arrayList = new ArrayList(list.size());
                for (AbstractC0855nl abstractC0855nl : list) {
                    if (abstractC0855nl instanceof C0857nn) {
                        C0857nn c0857nn = (C0857nn) abstractC0855nl;
                        arrayList.add(new a(c0857nn.f2586j, c0857nn.f2587k, c0857nn.f2574c));
                    } else if (abstractC0855nl instanceof C0858no) {
                        C0858no c0858no = (C0858no) abstractC0855nl;
                        arrayList.add(new a(c0858no.f2592j, c0858no.f2593k, c0858no.f2574c));
                    } else if (abstractC0855nl instanceof C0859np) {
                        C0859np c0859np = (C0859np) abstractC0855nl;
                        arrayList.add(new a(c0859np.f2597j, c0859np.f2598k, c0859np.f2574c));
                    } else if (abstractC0855nl instanceof C0856nm) {
                        C0856nm c0856nm = (C0856nm) abstractC0855nl;
                        arrayList.add(new a(c0856nm.f2582k, c0856nm.f2583l, c0856nm.f2574c));
                    }
                }
                C0850ng.m3496a().m3501a(arrayList);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static synchronized void m3508b(List<C0862ns> list) {
        if (list != null) {
            if (!list.isEmpty()) {
                ArrayList arrayList = new ArrayList(list.size());
                for (C0862ns c0862ns : list) {
                    arrayList.add(new b(c0862ns.f2613a, c0862ns.f2615c));
                }
                C0850ng.m3496a().m3503b(arrayList);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized short m3505a(long j) {
        return C0850ng.m3496a().m3500a(j);
    }

    /* JADX INFO: renamed from: b */
    public static synchronized short m3507b(long j) {
        return C0850ng.m3496a().m3502b(j);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.nh$a */
    /* JADX INFO: compiled from: RssiManager.java */
    public static class a implements InterfaceC0849nf {

        /* JADX INFO: renamed from: a */
        private int f2565a;

        /* JADX INFO: renamed from: b */
        private int f2566b;

        /* JADX INFO: renamed from: c */
        private int f2567c;

        @Override // com.amap.api.col.p1093sl.InterfaceC0849nf
        /* JADX INFO: renamed from: b */
        public final int mo3495b() {
            return this.f2567c;
        }

        a(int i, int i2, int i3) {
            this.f2565a = i;
            this.f2566b = i2;
            this.f2567c = i3;
        }

        @Override // com.amap.api.col.p1093sl.InterfaceC0849nf
        /* JADX INFO: renamed from: a */
        public final long mo3494a() {
            return C0851nh.m3504a(this.f2565a, this.f2566b);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.nh$b */
    /* JADX INFO: compiled from: RssiManager.java */
    public static class b implements InterfaceC0849nf {

        /* JADX INFO: renamed from: a */
        private long f2568a;

        /* JADX INFO: renamed from: b */
        private int f2569b;

        @Override // com.amap.api.col.p1093sl.InterfaceC0849nf
        /* JADX INFO: renamed from: a */
        public final long mo3494a() {
            return this.f2568a;
        }

        @Override // com.amap.api.col.p1093sl.InterfaceC0849nf
        /* JADX INFO: renamed from: b */
        public final int mo3495b() {
            return this.f2569b;
        }

        b(long j, int i) {
            this.f2568a = j;
            this.f2569b = i;
        }
    }
}
