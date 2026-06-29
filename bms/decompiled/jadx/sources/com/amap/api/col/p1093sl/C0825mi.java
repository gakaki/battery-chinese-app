package com.amap.api.col.p1093sl;

import android.os.SystemClock;
import com.amap.api.col.p1093sl.C0828ml;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mi */
/* JADX INFO: compiled from: FpsBufferBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0825mi extends AbstractC0824mh {
    public C0825mi() {
        super(2048);
    }

    /* JADX INFO: renamed from: a */
    public final byte[] m3351a(C0861nr c0861nr, C0828ml.a aVar, long j, List<C0862ns> list) {
        super.m3345a();
        try {
            int iM3348a = m3348a(c0861nr);
            int iM3346a = -1;
            int iM3347a = (aVar == null || aVar.f2526f == null || aVar.f2526f.size() <= 0) ? -1 : m3347a(aVar);
            if (list != null && list.size() > 0) {
                iM3346a = m3346a(j, list);
            }
            C0833mq.m3378a(this.f2513a);
            C0833mq.m3379a(this.f2513a, iM3348a);
            if (iM3347a > 0) {
                C0833mq.m3382c(this.f2513a, iM3347a);
            }
            if (iM3346a > 0) {
                C0833mq.m3381b(this.f2513a, iM3346a);
            }
            this.f2513a.m3636c(C0833mq.m3380b(this.f2513a));
            return this.f2513a.m3637c();
        } catch (Throwable th) {
            C0865nv.m3591a(th);
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private int m3348a(C0861nr c0861nr) {
        return C0840mx.m3426a(this.f2513a, c0861nr.f2603c, c0861nr.f2611k, (int) (c0861nr.f2605e * 1000000.0d), (int) (c0861nr.f2604d * 1000000.0d), (int) c0861nr.f2606f, (int) c0861nr.f2609i, (int) c0861nr.f2607g, (short) c0861nr.f2608h, c0861nr.f2612l);
    }

    /* JADX INFO: renamed from: a */
    private int m3347a(C0828ml.a aVar) {
        int iM3466a;
        int i;
        int i2;
        byte b;
        int iM3473a;
        int iM3393a;
        int iM3438a;
        m3349a(aVar.f2526f);
        int size = aVar.f2526f.size();
        int[] iArr = new int[size];
        for (int i3 = 0; i3 < size; i3++) {
            AbstractC0855nl abstractC0855nl = aVar.f2526f.get(i3);
            if (abstractC0855nl instanceof C0857nn) {
                C0857nn c0857nn = (C0857nn) abstractC0855nl;
                if (!c0857nn.f2580i) {
                    iM3438a = C0841my.m3437a(this.f2513a, c0857nn.f2586j, c0857nn.f2587k, c0857nn.f2574c, c0857nn.f2588l);
                } else {
                    iM3438a = C0841my.m3438a(this.f2513a, c0857nn.m3536b(), c0857nn.m3537c(), c0857nn.f2586j, c0857nn.f2587k, c0857nn.f2574c, c0857nn.f2589m, c0857nn.f2590n, c0857nn.f2575d, c0857nn.f2588l);
                }
                iM3473a = iM3438a;
                i2 = -1;
                b = 1;
            } else if (abstractC0855nl instanceof C0858no) {
                C0858no c0858no = (C0858no) abstractC0855nl;
                iM3473a = C0842mz.m3449a(this.f2513a, c0858no.m3536b(), c0858no.m3537c(), c0858no.f2592j, c0858no.f2593k, c0858no.f2594l, c0858no.f2574c, c0858no.f2595m, c0858no.f2575d);
                i2 = -1;
                b = 3;
            } else if (abstractC0855nl instanceof C0856nm) {
                C0856nm c0856nm = (C0856nm) abstractC0855nl;
                if (!c0856nm.f2580i) {
                    iM3393a = C0835ms.m3392a(this.f2513a, c0856nm.f2581j, c0856nm.f2582k, c0856nm.f2583l, c0856nm.f2584m, c0856nm.f2585n, c0856nm.f2574c);
                } else {
                    iM3393a = C0835ms.m3393a(this.f2513a, c0856nm.f2581j, c0856nm.f2582k, c0856nm.f2583l, c0856nm.f2584m, c0856nm.f2585n, c0856nm.f2574c, c0856nm.f2575d);
                }
                iM3473a = iM3393a;
                i2 = -1;
                b = 2;
            } else if (abstractC0855nl instanceof C0859np) {
                C0859np c0859np = (C0859np) abstractC0855nl;
                iM3473a = C0846nc.m3473a(this.f2513a, c0859np.m3536b(), c0859np.m3537c(), c0859np.f2597j, c0859np.f2598k, c0859np.f2599l, c0859np.f2574c, c0859np.f2600m, c0859np.f2575d);
                i2 = -1;
                b = 4;
            } else {
                i2 = -1;
                b = 0;
                iM3473a = -1;
            }
            if (iM3473a == i2) {
                return i2;
            }
            iArr[i3] = C0838mv.m3414a(this.f2513a, abstractC0855nl.f2579h ? (byte) 1 : (byte) 0, abstractC0855nl.f2580i ? (byte) 1 : (byte) 0, (short) abstractC0855nl.f2578g, b, iM3473a);
        }
        int iMo3352a = this.f2513a.mo3352a(aVar.f2522b);
        int iM3403a = C0836mt.m3403a(this.f2513a, iArr);
        int size2 = aVar.f2527g.size();
        int[] iArr2 = new int[size2];
        for (int i4 = 0; i4 < size2; i4++) {
            AbstractC0855nl abstractC0855nl2 = aVar.f2527g.get(i4);
            long jElapsedRealtime = (SystemClock.elapsedRealtime() - abstractC0855nl2.f2576e) / 1000;
            if (jElapsedRealtime > 32767 || jElapsedRealtime < 0) {
                jElapsedRealtime = 32767;
            }
            if (abstractC0855nl2 instanceof C0857nn) {
                C0857nn c0857nn2 = (C0857nn) abstractC0855nl2;
                iM3466a = C0845nb.m3466a(this.f2513a, c0857nn2.f2586j, c0857nn2.f2587k, (short) jElapsedRealtime);
            } else if (abstractC0855nl2 instanceof C0858no) {
                C0858no c0858no2 = (C0858no) abstractC0855nl2;
                iM3466a = C0845nb.m3466a(this.f2513a, c0858no2.f2592j, c0858no2.f2593k, (short) jElapsedRealtime);
            } else {
                if (abstractC0855nl2 instanceof C0856nm) {
                    C0856nm c0856nm2 = (C0856nm) abstractC0855nl2;
                    iM3466a = C0844na.m3459a(this.f2513a, c0856nm2.f2581j, c0856nm2.f2582k, c0856nm2.f2583l, (short) jElapsedRealtime);
                    i = 2;
                } else if (abstractC0855nl2 instanceof C0859np) {
                    C0859np c0859np2 = (C0859np) abstractC0855nl2;
                    iM3466a = C0845nb.m3466a(this.f2513a, c0859np2.f2597j, c0859np2.f2598k, (short) jElapsedRealtime);
                } else {
                    iM3466a = 0;
                    i = 0;
                }
                iArr2[i4] = C0837mu.m3410a(this.f2513a, (byte) i, iM3466a);
            }
            i = 1;
            iArr2[i4] = C0837mu.m3410a(this.f2513a, (byte) i, iM3466a);
        }
        return C0836mt.m3402a(this.f2513a, iMo3352a, aVar.f2521a, iM3403a, C0836mt.m3406b(this.f2513a, iArr2));
    }

    /* JADX INFO: renamed from: a */
    private int m3346a(long j, List<C0862ns> list) {
        m3350b(list);
        int size = list.size();
        if (size <= 0) {
            return -1;
        }
        int[] iArr = new int[size];
        for (int i = 0; i < size; i++) {
            C0862ns c0862ns = list.get(i);
            iArr[i] = C0848ne.m3487a(this.f2513a, c0862ns.f2613a == j && c0862ns.f2613a != -1, c0862ns.f2613a, (short) c0862ns.f2615c, this.f2513a.mo3352a(c0862ns.f2614b), c0862ns.f2619g, (short) c0862ns.f2616d);
        }
        return C0847nd.m3483a(this.f2513a, C0847nd.m3484a(this.f2513a, iArr));
    }

    /* JADX INFO: renamed from: a */
    private static void m3349a(List<AbstractC0855nl> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        for (AbstractC0855nl abstractC0855nl : list) {
            if (abstractC0855nl instanceof C0857nn) {
                C0857nn c0857nn = (C0857nn) abstractC0855nl;
                abstractC0855nl.f2578g = C0851nh.m3505a(C0851nh.m3504a(c0857nn.f2586j, c0857nn.f2587k));
            } else if (abstractC0855nl instanceof C0858no) {
                C0858no c0858no = (C0858no) abstractC0855nl;
                abstractC0855nl.f2578g = C0851nh.m3505a(C0851nh.m3504a(c0858no.f2592j, c0858no.f2593k));
            } else if (abstractC0855nl instanceof C0859np) {
                C0859np c0859np = (C0859np) abstractC0855nl;
                abstractC0855nl.f2578g = C0851nh.m3505a(C0851nh.m3504a(c0859np.f2597j, c0859np.f2598k));
            } else if (abstractC0855nl instanceof C0856nm) {
                C0856nm c0856nm = (C0856nm) abstractC0855nl;
                abstractC0855nl.f2578g = C0851nh.m3505a(C0851nh.m3504a(c0856nm.f2582k, c0856nm.f2583l));
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m3350b(List<C0862ns> list) {
        for (C0862ns c0862ns : list) {
            c0862ns.f2619g = C0851nh.m3507b(c0862ns.f2613a);
        }
    }
}
