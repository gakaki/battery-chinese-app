package c.t.m.g;

import c.t.m.g.z1;
import io.dcloud.common.util.Md5;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class m5 extends z1 {
    @Override // c.t.m.g.z1
    public boolean A() {
        return super.A();
    }

    @Override // c.t.m.g.z1
    public String a() {
        return super.a();
    }

    @Override // c.t.m.g.z1
    public long b() {
        return 300000L;
    }

    @Override // c.t.m.g.z1
    public long c() {
        return 259200000L;
    }

    @Override // c.t.m.g.z1
    public v2 d() {
        return super.d();
    }

    @Override // c.t.m.g.z1
    public List<String> e() {
        return super.e();
    }

    @Override // c.t.m.g.z1
    public int f() {
        return Md5.BUFFERSIZE;
    }

    @Override // c.t.m.g.z1
    public int g() {
        return super.g();
    }

    @Override // c.t.m.g.z1
    public long h() {
        return 524288000L;
    }

    @Override // c.t.m.g.z1
    public int i() {
        return 6;
    }

    @Override // c.t.m.g.z1
    public long j() {
        return 614400L;
    }

    @Override // c.t.m.g.z1
    public String k() {
        return "&#";
    }

    @Override // c.t.m.g.z1
    public String l() {
        return super.l();
    }

    @Override // c.t.m.g.z1
    public String m() {
        return "Gmsbf";
    }

    @Override // c.t.m.g.z1
    public long n() {
        return 0L;
    }

    @Override // c.t.m.g.z1
    public z1.c o() {
        return z1.c.Wifi;
    }

    @Override // c.t.m.g.z1
    public long[] p() {
        return new long[]{0, 10485760};
    }

    @Override // c.t.m.g.z1
    public long[] q() {
        return new long[]{0, 314572800};
    }

    @Override // c.t.m.g.z1
    public long r() {
        return super.r();
    }

    @Override // c.t.m.g.z1
    public z1.b s() {
        return z1.b.OffLine;
    }

    @Override // c.t.m.g.z1
    public String t() {
        return "https://cs.map.qq.com/atta?type=5&multi=1&merge=1";
    }

    @Override // c.t.m.g.z1
    public String u() {
        return super.u();
    }

    @Override // c.t.m.g.z1
    public String v() {
        return super.v();
    }

    @Override // c.t.m.g.z1
    public String w() {
        return "a," + b8.b() + ",7.6.1.3.official_1";
    }

    @Override // c.t.m.g.z1
    public boolean x() {
        return r0.b().b("enable_gnss_reflow");
    }

    @Override // c.t.m.g.z1
    public boolean y() {
        return super.y();
    }

    @Override // c.t.m.g.z1
    public void z() {
        super.z();
    }

    @Override // c.t.m.g.z1
    public byte[] a(byte[] bArr) {
        h3 h3VarB = v5.c().b();
        if (h3VarB == null || b5.a(bArr)) {
            return r3.a;
        }
        byte[] bArrA = h3VarB.a(bArr, true);
        if (b5.a(bArrA)) {
            return r3.a;
        }
        int length = bArrA.length;
        byte[] bArrA2 = v3.a(length);
        byte[] bArr2 = new byte[length + 4];
        System.arraycopy(bArrA2, 0, bArr2, 0, 4);
        System.arraycopy(bArrA, 0, bArr2, 4, bArrA.length);
        return bArr2;
    }

    @Override // c.t.m.g.z1
    public void a(z1.a aVar) {
        super.a(aVar);
    }

    @Override // c.t.m.g.z1
    public boolean a(String str) {
        return super.a(str);
    }
}
