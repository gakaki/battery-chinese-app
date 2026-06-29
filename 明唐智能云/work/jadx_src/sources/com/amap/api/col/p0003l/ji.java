package com.amap.api.col.p0003l;

import android.os.SystemClock;
import com.amap.api.col.p0003l.jl;
import java.util.List;

/* JADX INFO: compiled from: FpsBufferBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public final class ji extends jh {
    public ji() {
        super(2048);
    }

    public final byte[] a(kr krVar, jl.a aVar, long j, List<ks> list) {
        super.a();
        try {
            int iA = a(krVar);
            int iA2 = -1;
            int iA3 = (aVar == null || aVar.f == null || aVar.f.size() <= 0) ? -1 : a(aVar);
            if (list != null && list.size() > 0) {
                iA2 = a(j, list);
            }
            jq.a(this.a);
            jq.a(this.a, iA);
            if (iA3 > 0) {
                jq.c(this.a, iA3);
            }
            if (iA2 > 0) {
                jq.b(this.a, iA2);
            }
            this.a.c(jq.b(this.a));
            return this.a.c();
        } catch (Throwable th) {
            kv.a(th);
            return null;
        }
    }

    private int a(kr krVar) {
        return jx.a(this.a, krVar.c, krVar.k, (int) (krVar.e * 1000000.0d), (int) (krVar.d * 1000000.0d), (int) krVar.f, (int) krVar.i, (int) krVar.g, (short) krVar.h, krVar.l);
    }

    private int a(jl.a aVar) {
        int iA;
        int i;
        int i2;
        byte b;
        int iA2;
        int iA3;
        int iA4;
        a(aVar.f);
        int size = aVar.f.size();
        int[] iArr = new int[size];
        for (int i3 = 0; i3 < size; i3++) {
            kl klVar = aVar.f.get(i3);
            if (klVar instanceof kn) {
                kn knVar = (kn) klVar;
                if (!knVar.i) {
                    iA4 = jy.a(this.a, knVar.j, knVar.k, knVar.c, knVar.l);
                } else {
                    iA4 = jy.a(this.a, knVar.b(), knVar.c(), knVar.j, knVar.k, knVar.c, knVar.m, knVar.n, knVar.d, knVar.l);
                }
                iA2 = iA4;
                i2 = -1;
                b = 1;
            } else if (klVar instanceof ko) {
                ko koVar = (ko) klVar;
                iA2 = jz.a(this.a, koVar.b(), koVar.c(), koVar.j, koVar.k, koVar.l, koVar.c, koVar.m, koVar.d);
                i2 = -1;
                b = 3;
            } else if (klVar instanceof km) {
                km kmVar = (km) klVar;
                if (!kmVar.i) {
                    iA3 = js.a(this.a, kmVar.j, kmVar.k, kmVar.l, kmVar.m, kmVar.n, kmVar.c);
                } else {
                    iA3 = js.a(this.a, kmVar.j, kmVar.k, kmVar.l, kmVar.m, kmVar.n, kmVar.c, kmVar.d);
                }
                iA2 = iA3;
                i2 = -1;
                b = 2;
            } else if (klVar instanceof kp) {
                kp kpVar = (kp) klVar;
                iA2 = kc.a(this.a, kpVar.b(), kpVar.c(), kpVar.j, kpVar.k, kpVar.l, kpVar.c, kpVar.m, kpVar.d);
                i2 = -1;
                b = 4;
            } else {
                i2 = -1;
                b = 0;
                iA2 = -1;
            }
            if (iA2 == i2) {
                return i2;
            }
            iArr[i3] = jv.a(this.a, klVar.h ? (byte) 1 : (byte) 0, klVar.i ? (byte) 1 : (byte) 0, (short) klVar.g, b, iA2);
        }
        int iA5 = this.a.a(aVar.b);
        int iA6 = jt.a(this.a, iArr);
        int size2 = aVar.g.size();
        int[] iArr2 = new int[size2];
        for (int i4 = 0; i4 < size2; i4++) {
            kl klVar2 = aVar.g.get(i4);
            long jElapsedRealtime = (SystemClock.elapsedRealtime() - klVar2.e) / 1000;
            if (jElapsedRealtime > 32767 || jElapsedRealtime < 0) {
                jElapsedRealtime = 32767;
            }
            if (klVar2 instanceof kn) {
                kn knVar2 = (kn) klVar2;
                iA = kb.a(this.a, knVar2.j, knVar2.k, (short) jElapsedRealtime);
            } else if (klVar2 instanceof ko) {
                ko koVar2 = (ko) klVar2;
                iA = kb.a(this.a, koVar2.j, koVar2.k, (short) jElapsedRealtime);
            } else {
                if (klVar2 instanceof km) {
                    km kmVar2 = (km) klVar2;
                    iA = ka.a(this.a, kmVar2.j, kmVar2.k, kmVar2.l, (short) jElapsedRealtime);
                    i = 2;
                } else if (klVar2 instanceof kp) {
                    kp kpVar2 = (kp) klVar2;
                    iA = kb.a(this.a, kpVar2.j, kpVar2.k, (short) jElapsedRealtime);
                } else {
                    iA = 0;
                    i = 0;
                }
                iArr2[i4] = ju.a(this.a, (byte) i, iA);
            }
            i = 1;
            iArr2[i4] = ju.a(this.a, (byte) i, iA);
        }
        return jt.a(this.a, iA5, aVar.a, iA6, jt.b(this.a, iArr2));
    }

    private int a(long j, List<ks> list) {
        b(list);
        int size = list.size();
        if (size <= 0) {
            return -1;
        }
        int[] iArr = new int[size];
        for (int i = 0; i < size; i++) {
            ks ksVar = list.get(i);
            iArr[i] = ke.a(this.a, ksVar.a == j && ksVar.a != -1, ksVar.a, (short) ksVar.c, this.a.a(ksVar.b), ksVar.g, (short) ksVar.d);
        }
        return kd.a(this.a, kd.a(this.a, iArr));
    }

    private static void a(List<kl> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        for (kl klVar : list) {
            if (klVar instanceof kn) {
                kn knVar = (kn) klVar;
                klVar.g = kh.a(kh.a(knVar.j, knVar.k));
            } else if (klVar instanceof ko) {
                ko koVar = (ko) klVar;
                klVar.g = kh.a(kh.a(koVar.j, koVar.k));
            } else if (klVar instanceof kp) {
                kp kpVar = (kp) klVar;
                klVar.g = kh.a(kh.a(kpVar.j, kpVar.k));
            } else if (klVar instanceof km) {
                km kmVar = (km) klVar;
                klVar.g = kh.a(kh.a(kmVar.k, kmVar.l));
            }
        }
    }

    private static void b(List<ks> list) {
        for (ks ksVar : list) {
            ksVar.g = kh.b(ksVar.a);
        }
    }
}
