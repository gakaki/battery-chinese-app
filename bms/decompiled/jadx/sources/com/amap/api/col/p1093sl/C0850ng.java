package com.amap.api.col.p1093sl;

import android.os.SystemClock;
import android.util.LongSparseArray;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ng */
/* JADX INFO: compiled from: RssiInfoManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0850ng {

    /* JADX INFO: renamed from: g */
    private static volatile C0850ng f2554g;

    /* JADX INFO: renamed from: h */
    private static Object f2555h = new Object();

    /* JADX INFO: renamed from: e */
    private Object f2560e = new Object();

    /* JADX INFO: renamed from: f */
    private Object f2561f = new Object();

    /* JADX INFO: renamed from: a */
    private LongSparseArray<a> f2556a = new LongSparseArray<>();

    /* JADX INFO: renamed from: b */
    private LongSparseArray<a> f2557b = new LongSparseArray<>();

    /* JADX INFO: renamed from: c */
    private LongSparseArray<a> f2558c = new LongSparseArray<>();

    /* JADX INFO: renamed from: d */
    private LongSparseArray<a> f2559d = new LongSparseArray<>();

    /* JADX INFO: renamed from: a */
    public static C0850ng m3496a() {
        if (f2554g == null) {
            synchronized (f2555h) {
                if (f2554g == null) {
                    f2554g = new C0850ng();
                }
            }
        }
        return f2554g;
    }

    private C0850ng() {
    }

    /* JADX INFO: renamed from: a */
    final void m3501a(List<InterfaceC0849nf> list) {
        if (list.isEmpty()) {
            return;
        }
        synchronized (this.f2560e) {
            m3498a(list, this.f2556a, this.f2557b);
            LongSparseArray<a> longSparseArray = this.f2556a;
            this.f2556a = this.f2557b;
            this.f2557b = longSparseArray;
            longSparseArray.clear();
        }
    }

    /* JADX INFO: renamed from: a */
    final short m3500a(long j) {
        return m3497a(this.f2556a, j);
    }

    /* JADX INFO: renamed from: b */
    final void m3503b(List<InterfaceC0849nf> list) {
        if (list.isEmpty()) {
            return;
        }
        synchronized (this.f2561f) {
            m3498a(list, this.f2558c, this.f2559d);
            LongSparseArray<a> longSparseArray = this.f2558c;
            this.f2558c = this.f2559d;
            this.f2559d = longSparseArray;
            longSparseArray.clear();
        }
    }

    /* JADX INFO: renamed from: b */
    final short m3502b(long j) {
        return m3497a(this.f2558c, j);
    }

    /* JADX INFO: renamed from: a */
    private static void m3498a(List<InterfaceC0849nf> list, LongSparseArray<a> longSparseArray, LongSparseArray<a> longSparseArray2) {
        long jM3499b = m3499b();
        byte b = 0;
        if (longSparseArray.size() == 0) {
            for (InterfaceC0849nf interfaceC0849nf : list) {
                a aVar = new a(b);
                aVar.f2562a = interfaceC0849nf.mo3495b();
                aVar.f2563b = jM3499b;
                aVar.f2564c = false;
                longSparseArray2.put(interfaceC0849nf.mo3494a(), aVar);
            }
            return;
        }
        for (InterfaceC0849nf interfaceC0849nf2 : list) {
            long jMo3494a = interfaceC0849nf2.mo3494a();
            a aVar2 = longSparseArray.get(jMo3494a);
            if (aVar2 == null) {
                aVar2 = new a(b);
                aVar2.f2562a = interfaceC0849nf2.mo3495b();
                aVar2.f2563b = jM3499b;
                aVar2.f2564c = true;
            } else if (aVar2.f2562a != interfaceC0849nf2.mo3495b()) {
                aVar2.f2562a = interfaceC0849nf2.mo3495b();
                aVar2.f2563b = jM3499b;
                aVar2.f2564c = true;
            }
            longSparseArray2.put(jMo3494a, aVar2);
        }
    }

    /* JADX INFO: renamed from: a */
    private static short m3497a(LongSparseArray<a> longSparseArray, long j) {
        synchronized (longSparseArray) {
            a aVar = longSparseArray.get(j);
            if (aVar == null) {
                return (short) 0;
            }
            short sMax = (short) Math.max(1L, Math.min(32767L, (m3499b() - aVar.f2563b) / 1000));
            if (!aVar.f2564c) {
                sMax = (short) (-sMax);
            }
            return sMax;
        }
    }

    /* JADX INFO: renamed from: b */
    private static long m3499b() {
        return SystemClock.elapsedRealtime();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ng$a */
    /* JADX INFO: compiled from: RssiInfoManager.java */
    private static class a {

        /* JADX INFO: renamed from: a */
        int f2562a;

        /* JADX INFO: renamed from: b */
        long f2563b;

        /* JADX INFO: renamed from: c */
        boolean f2564c;

        private a() {
        }

        /* synthetic */ a(byte b) {
            this();
        }
    }
}
