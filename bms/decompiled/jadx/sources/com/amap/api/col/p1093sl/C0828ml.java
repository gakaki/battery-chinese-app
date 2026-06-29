package com.amap.api.col.p1093sl;

import android.os.SystemClock;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ml */
/* JADX INFO: compiled from: CellCollector.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0828ml {

    /* JADX INFO: renamed from: a */
    private AbstractC0855nl f2516a;

    /* JADX INFO: renamed from: b */
    private AbstractC0855nl f2517b;

    /* JADX INFO: renamed from: c */
    private C0861nr f2518c;

    /* JADX INFO: renamed from: d */
    private a f2519d = new a();

    /* JADX INFO: renamed from: e */
    private final List<AbstractC0855nl> f2520e = new ArrayList(3);

    /* JADX INFO: renamed from: a */
    final a m3360a(C0861nr c0861nr, boolean z, byte b, String str, List<AbstractC0855nl> list) {
        if (z) {
            this.f2519d.m3362a();
            return null;
        }
        this.f2519d.m3363a(b, str, list);
        if (this.f2519d.f2523c == null) {
            return null;
        }
        if (this.f2518c != null && !m3359a(c0861nr) && a.m3361a(this.f2519d.f2524d, this.f2516a) && a.m3361a(this.f2519d.f2525e, this.f2517b)) {
            return null;
        }
        this.f2516a = this.f2519d.f2524d;
        this.f2517b = this.f2519d.f2525e;
        this.f2518c = c0861nr;
        C0851nh.m3506a(this.f2519d.f2526f);
        m3357a(this.f2519d);
        return this.f2519d;
    }

    /* JADX INFO: renamed from: a */
    private boolean m3359a(C0861nr c0861nr) {
        return c0861nr.m3538a(this.f2518c) > ((double) ((c0861nr.f2607g > 10.0f ? 1 : (c0861nr.f2607g == 10.0f ? 0 : -1)) > 0 ? 2000.0f : (c0861nr.f2607g > 2.0f ? 1 : (c0861nr.f2607g == 2.0f ? 0 : -1)) > 0 ? 500.0f : 100.0f));
    }

    /* JADX INFO: renamed from: a */
    private void m3357a(a aVar) {
        synchronized (this.f2520e) {
            for (AbstractC0855nl abstractC0855nl : aVar.f2526f) {
                if (abstractC0855nl != null && abstractC0855nl.f2579h) {
                    AbstractC0855nl abstractC0855nlClone = abstractC0855nl.clone();
                    abstractC0855nlClone.f2576e = SystemClock.elapsedRealtime();
                    m3358a(abstractC0855nlClone);
                }
            }
            this.f2519d.f2527g.clear();
            this.f2519d.f2527g.addAll(this.f2520e);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3358a(AbstractC0855nl abstractC0855nl) {
        if (abstractC0855nl == null) {
            return;
        }
        int size = this.f2520e.size();
        if (size == 0) {
            this.f2520e.add(abstractC0855nl);
            return;
        }
        int i = -1;
        long jMin = Long.MAX_VALUE;
        int i2 = 0;
        int i3 = -1;
        while (true) {
            if (i2 >= size) {
                i = i3;
                break;
            }
            AbstractC0855nl abstractC0855nl2 = this.f2520e.get(i2);
            if (abstractC0855nl.equals(abstractC0855nl2)) {
                if (abstractC0855nl.f2574c != abstractC0855nl2.f2574c) {
                    abstractC0855nl2.f2576e = abstractC0855nl.f2574c;
                    abstractC0855nl2.f2574c = abstractC0855nl.f2574c;
                }
            } else {
                jMin = Math.min(jMin, abstractC0855nl2.f2576e);
                if (jMin == abstractC0855nl2.f2576e) {
                    i3 = i2;
                }
                i2++;
            }
        }
        if (i >= 0) {
            if (size < 3) {
                this.f2520e.add(abstractC0855nl);
            } else {
                if (abstractC0855nl.f2576e <= jMin || i >= size) {
                    return;
                }
                this.f2520e.remove(i);
                this.f2520e.add(abstractC0855nl);
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ml$a */
    /* JADX INFO: compiled from: CellCollector.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        public byte f2521a;

        /* JADX INFO: renamed from: b */
        public String f2522b;

        /* JADX INFO: renamed from: c */
        public AbstractC0855nl f2523c;

        /* JADX INFO: renamed from: d */
        public AbstractC0855nl f2524d;

        /* JADX INFO: renamed from: e */
        public AbstractC0855nl f2525e;

        /* JADX INFO: renamed from: f */
        public List<AbstractC0855nl> f2526f = new ArrayList();

        /* JADX INFO: renamed from: g */
        public List<AbstractC0855nl> f2527g = new ArrayList();

        /* JADX INFO: renamed from: a */
        public final void m3362a() {
            this.f2521a = (byte) 0;
            this.f2522b = "";
            this.f2523c = null;
            this.f2524d = null;
            this.f2525e = null;
            this.f2526f.clear();
            this.f2527g.clear();
        }

        /* JADX INFO: renamed from: a */
        public final void m3363a(byte b, String str, List<AbstractC0855nl> list) {
            m3362a();
            this.f2521a = b;
            this.f2522b = str;
            if (list != null) {
                this.f2526f.addAll(list);
                for (AbstractC0855nl abstractC0855nl : this.f2526f) {
                    if (!abstractC0855nl.f2580i && abstractC0855nl.f2579h) {
                        this.f2524d = abstractC0855nl;
                    } else if (abstractC0855nl.f2580i && abstractC0855nl.f2579h) {
                        this.f2525e = abstractC0855nl;
                    }
                }
            }
            AbstractC0855nl abstractC0855nl2 = this.f2524d;
            if (abstractC0855nl2 == null) {
                abstractC0855nl2 = this.f2525e;
            }
            this.f2523c = abstractC0855nl2;
        }

        /* JADX INFO: renamed from: a */
        public static boolean m3361a(AbstractC0855nl abstractC0855nl, AbstractC0855nl abstractC0855nl2) {
            if (abstractC0855nl == null || abstractC0855nl2 == null) {
                return (abstractC0855nl == null) == (abstractC0855nl2 == null);
            }
            if ((abstractC0855nl instanceof C0857nn) && (abstractC0855nl2 instanceof C0857nn)) {
                C0857nn c0857nn = (C0857nn) abstractC0855nl;
                C0857nn c0857nn2 = (C0857nn) abstractC0855nl2;
                return c0857nn.f2586j == c0857nn2.f2586j && c0857nn.f2587k == c0857nn2.f2587k;
            }
            if ((abstractC0855nl instanceof C0856nm) && (abstractC0855nl2 instanceof C0856nm)) {
                C0856nm c0856nm = (C0856nm) abstractC0855nl;
                C0856nm c0856nm2 = (C0856nm) abstractC0855nl2;
                return c0856nm.f2583l == c0856nm2.f2583l && c0856nm.f2582k == c0856nm2.f2582k && c0856nm.f2581j == c0856nm2.f2581j;
            }
            if ((abstractC0855nl instanceof C0858no) && (abstractC0855nl2 instanceof C0858no)) {
                C0858no c0858no = (C0858no) abstractC0855nl;
                C0858no c0858no2 = (C0858no) abstractC0855nl2;
                return c0858no.f2592j == c0858no2.f2592j && c0858no.f2593k == c0858no2.f2593k;
            }
            if ((abstractC0855nl instanceof C0859np) && (abstractC0855nl2 instanceof C0859np)) {
                C0859np c0859np = (C0859np) abstractC0855nl;
                C0859np c0859np2 = (C0859np) abstractC0855nl2;
                if (c0859np.f2597j == c0859np2.f2597j && c0859np.f2598k == c0859np2.f2598k) {
                    return true;
                }
            }
            return false;
        }

        public final String toString() {
            return "CellInfo{radio=" + ((int) this.f2521a) + ", operator='" + this.f2522b + "', mainCell=" + this.f2523c + ", mainOldInterCell=" + this.f2524d + ", mainNewInterCell=" + this.f2525e + ", cells=" + this.f2526f + ", historyMainCellList=" + this.f2527g + Operators.BLOCK_END;
        }
    }
}
