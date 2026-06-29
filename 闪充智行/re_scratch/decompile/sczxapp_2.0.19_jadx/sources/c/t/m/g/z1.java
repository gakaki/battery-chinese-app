package c.t.m.g;

import com.taobao.weex.el.parse.Operators;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class z1 {
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile String f215c;
    public List<String> d = new ArrayList();
    public v2 e = null;

    /* JADX INFO: compiled from: TML */
    public static class a {
        public long a = 0;
        public long b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f216c = 0;
        public long d = 0;
        public long e = 0;
        public long f = 0;
        public long g = 0;
        public long h = 0;
        public long i = 0;
        public long j = 0;
        public long k = 0;
        public long l = 0;
        public long m = 0;
        public long n = 0;
        public long o = 0;
        public long p = 0;
        public long q = 0;
        public int r = 0;
        public long s = 0;
        public long t = 0;

        public String toString() {
            return (((("dirFiles=[" + this.r + "," + this.q + "], spaceRemain=[" + this.t + ", " + this.s + Operators.ARRAY_END_STR) + ", wf_f=[" + this.a + ", " + this.i + ", " + this.e + ", " + this.m + Operators.ARRAY_END_STR) + ", wf_b=[" + this.b + ", " + this.j + ", " + this.f + ", " + this.n + Operators.ARRAY_END_STR) + ", nwf_f=[" + this.f216c + ", " + this.k + ", " + this.g + ", " + this.o + Operators.ARRAY_END_STR) + ", nwf_b=[" + this.d + ", " + this.l + ", " + this.h + ", " + this.p + Operators.ARRAY_END_STR;
        }
    }

    /* JADX INFO: compiled from: TML */
    public enum b {
        NONE,
        OnLine,
        OffLine
    }

    /* JADX INFO: compiled from: TML */
    public enum c {
        Wifi,
        Mobile,
        MobileAndWifi
    }

    public boolean A() {
        return false;
    }

    public boolean B() {
        return true;
    }

    public String a() {
        if (b5.a(this.b)) {
            this.b = k4.a(x3.a(), "txCdRf").getAbsolutePath() + "/" + m();
        }
        return this.b;
    }

    public void a(byte[] bArr, boolean z, String str) {
    }

    public boolean a(String str) {
        return true;
    }

    public abstract byte[] a(byte[] bArr);

    public abstract long b();

    public abstract long c();

    public v2 d() {
        if (this.e == null) {
            this.e = new t2();
        }
        return this.e;
    }

    public List<String> e() {
        return this.d;
    }

    public abstract int f();

    public int g() {
        return 1000;
    }

    public abstract long h();

    public int i() {
        return 1;
    }

    public abstract long j();

    public abstract String k();

    public String l() {
        if (b5.a(this.a)) {
            this.a = f2.a(m());
        }
        return this.a;
    }

    public abstract String m();

    public long n() {
        return 52428800L;
    }

    public abstract c o();

    public abstract long[] p();

    public abstract long[] q();

    public long r() {
        return 107374182400L;
    }

    public abstract b s();

    public abstract String t();

    public String u() {
        if (b5.a(this.f215c)) {
            String strK = g5.k();
            String str = m() + "_" + ((strK == null || strK.length() < 8) ? "default" : strK.substring(strK.length() - 8));
            if (B()) {
                str = str + "_" + g5.a();
            }
            this.f215c = str;
        }
        return this.f215c;
    }

    public String v() {
        return "";
    }

    public String w() {
        return "";
    }

    public abstract boolean x();

    public boolean y() {
        return false;
    }

    public void z() {
    }

    public void a(a aVar) {
        u4.e("Reflow", m() + ", " + aVar.toString());
    }
}
