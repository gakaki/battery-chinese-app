package com.amap.api.col.p0003l;

import android.os.SystemClock;
import com.amap.api.col.p0003l.jl;
import java.util.List;

/* JADX INFO: compiled from: FpsCollector.java */
/* JADX INFO: loaded from: classes.dex */
public final class jm {
    private static volatile jm g;
    private static Object h = new Object();
    private long c;
    private kr d;
    private kr f = new kr();
    private jl a = new jl();
    private jn b = new jn();
    private ji e = new ji();

    /* JADX INFO: compiled from: FpsCollector.java */
    public static class a {
        public kr a;
        public List<ks> b;
        public long c;
        public long d;
        public boolean e;
        public long f;
        public byte g;
        public String h;
        public List<kl> i;
        public boolean j;
    }

    public static jm a() {
        if (g == null) {
            synchronized (h) {
                if (g == null) {
                    g = new jm();
                }
            }
        }
        return g;
    }

    private jm() {
    }

    public final jo a(a aVar) {
        jo joVar = null;
        if (aVar == null) {
            return null;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (this.d == null || aVar.a.a(this.d) >= 10.0d) {
            jl.a aVarA = this.a.a(aVar.a, aVar.j, aVar.g, aVar.h, aVar.i);
            List<ks> listA = this.b.a(aVar.a, aVar.b, aVar.e, aVar.d, jCurrentTimeMillis);
            if (aVarA != null || listA != null) {
                kj.a(this.f, aVar.a, aVar.f, jCurrentTimeMillis);
                joVar = new jo(0, this.e.a(this.f, aVarA, aVar.c, listA));
            }
            this.d = aVar.a;
            this.c = jElapsedRealtime;
        }
        return joVar;
    }
}
