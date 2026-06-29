package com.amap.api.col.p0003l;

import android.os.SystemClock;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.LongCompanionObject;

/* JADX INFO: compiled from: CellCollector.java */
/* JADX INFO: loaded from: classes.dex */
public final class jl {
    private kl a;
    private kl b;
    private kr c;
    private a d = new a();
    private final List<kl> e = new ArrayList(3);

    final a a(kr krVar, boolean z, byte b, String str, List<kl> list) {
        if (z) {
            this.d.a();
            return null;
        }
        this.d.a(b, str, list);
        if (this.d.c == null) {
            return null;
        }
        if (!(this.c == null || a(krVar) || !a.a(this.d.d, this.a) || !a.a(this.d.e, this.b))) {
            return null;
        }
        this.a = this.d.d;
        this.b = this.d.e;
        this.c = krVar;
        kh.a(this.d.f);
        a(this.d);
        return this.d;
    }

    private boolean a(kr krVar) {
        return krVar.a(this.c) > ((double) ((krVar.g > 10.0f ? 1 : (krVar.g == 10.0f ? 0 : -1)) > 0 ? 2000.0f : (krVar.g > 2.0f ? 1 : (krVar.g == 2.0f ? 0 : -1)) > 0 ? 500.0f : 100.0f));
    }

    private void a(a aVar) {
        synchronized (this.e) {
            for (kl klVar : aVar.f) {
                if (klVar != null && klVar.h) {
                    kl klVarClone = klVar.clone();
                    klVarClone.e = SystemClock.elapsedRealtime();
                    a(klVarClone);
                }
            }
            this.d.g.clear();
            this.d.g.addAll(this.e);
        }
    }

    private void a(kl klVar) {
        if (klVar == null) {
            return;
        }
        int size = this.e.size();
        if (size == 0) {
            this.e.add(klVar);
            return;
        }
        long jMin = LongCompanionObject.MAX_VALUE;
        int i = 0;
        int i2 = -1;
        int i3 = -1;
        while (true) {
            if (i >= size) {
                i2 = i3;
                break;
            }
            kl klVar2 = this.e.get(i);
            if (klVar.equals(klVar2)) {
                if (klVar.c != klVar2.c) {
                    klVar2.e = klVar.c;
                    klVar2.c = klVar.c;
                }
            } else {
                jMin = Math.min(jMin, klVar2.e);
                if (jMin == klVar2.e) {
                    i3 = i;
                }
                i++;
            }
        }
        if (i2 >= 0) {
            if (size < 3) {
                this.e.add(klVar);
            } else {
                if (klVar.e <= jMin || i2 >= size) {
                    return;
                }
                this.e.remove(i2);
                this.e.add(klVar);
            }
        }
    }

    /* JADX INFO: compiled from: CellCollector.java */
    public static class a {
        public byte a;
        public String b;
        public kl c;
        public kl d;
        public kl e;
        public List<kl> f = new ArrayList();
        public List<kl> g = new ArrayList();

        public final void a() {
            this.a = (byte) 0;
            this.b = "";
            this.c = null;
            this.d = null;
            this.e = null;
            this.f.clear();
            this.g.clear();
        }

        public final void a(byte b, String str, List<kl> list) {
            a();
            this.a = b;
            this.b = str;
            if (list != null) {
                this.f.addAll(list);
                for (kl klVar : this.f) {
                    if (!klVar.i && klVar.h) {
                        this.d = klVar;
                    } else if (klVar.i && klVar.h) {
                        this.e = klVar;
                    }
                }
            }
            kl klVar2 = this.d;
            if (klVar2 == null) {
                klVar2 = this.e;
            }
            this.c = klVar2;
        }

        public static boolean a(kl klVar, kl klVar2) {
            if (klVar == null || klVar2 == null) {
                return (klVar == null) == (klVar2 == null);
            }
            if ((klVar instanceof kn) && (klVar2 instanceof kn)) {
                kn knVar = (kn) klVar;
                kn knVar2 = (kn) klVar2;
                return knVar.j == knVar2.j && knVar.k == knVar2.k;
            }
            if ((klVar instanceof km) && (klVar2 instanceof km)) {
                km kmVar = (km) klVar;
                km kmVar2 = (km) klVar2;
                return kmVar.l == kmVar2.l && kmVar.k == kmVar2.k && kmVar.j == kmVar2.j;
            }
            if ((klVar instanceof ko) && (klVar2 instanceof ko)) {
                ko koVar = (ko) klVar;
                ko koVar2 = (ko) klVar2;
                return koVar.j == koVar2.j && koVar.k == koVar2.k;
            }
            if ((klVar instanceof kp) && (klVar2 instanceof kp)) {
                kp kpVar = (kp) klVar;
                kp kpVar2 = (kp) klVar2;
                if (kpVar.j == kpVar2.j && kpVar.k == kpVar2.k) {
                    return true;
                }
            }
            return false;
        }

        public final String toString() {
            return "CellInfo{radio=" + ((int) this.a) + ", operator='" + this.b + "', mainCell=" + this.c + ", mainOldInterCell=" + this.d + ", mainNewInterCell=" + this.e + ", cells=" + this.f + ", historyMainCellList=" + this.g + '}';
        }
    }
}
