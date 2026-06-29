package c.t.m.g;

import c.t.m.g.z1;
import com.facebook.common.statfs.StatFsHelper;
import io.dcloud.WebAppActivity;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class o5 extends z1 {
    public SimpleDateFormat f = c4.b("HHmmss");
    public SimpleDateFormat g = c4.b("yyyyMMdd-HHmmss");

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
        return WebAppActivity.SPLASH_SECOND;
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
        return 40960;
    }

    @Override // c.t.m.g.z1
    public int g() {
        return super.g();
    }

    @Override // c.t.m.g.z1
    public long h() {
        return 52428800L;
    }

    @Override // c.t.m.g.z1
    public int i() {
        return super.i();
    }

    @Override // c.t.m.g.z1
    public long j() {
        return 102400L;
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
        return "GT";
    }

    @Override // c.t.m.g.z1
    public long n() {
        return super.n();
    }

    @Override // c.t.m.g.z1
    public z1.c o() {
        return z1.c.MobileAndWifi;
    }

    @Override // c.t.m.g.z1
    public long[] p() {
        return new long[]{102400, 52428800};
    }

    @Override // c.t.m.g.z1
    public long[] q() {
        return new long[]{10485760, StatFsHelper.DEFAULT_DISK_RED_LEVEL_IN_BYTES};
    }

    @Override // c.t.m.g.z1
    public long r() {
        return super.r();
    }

    @Override // c.t.m.g.z1
    public z1.b s() {
        return z1.b.OnLine;
    }

    @Override // c.t.m.g.z1
    public String t() {
        return "https://cs.map.qq.com/backflow/trajectory";
    }

    @Override // c.t.m.g.z1
    public String u() {
        return super.u();
    }

    @Override // c.t.m.g.z1
    public String v() {
        return this.f.format(new Date()) + ",trackid," + l() + ",loc_" + u5.d() + "," + u5.e();
    }

    @Override // c.t.m.g.z1
    public String w() {
        x1 x1VarB = v1.a().b();
        Date date = new Date();
        String str = this.g.format(date);
        String strA = f2.a(x1VarB.b(), x1VarB.c());
        StringBuilder sb = new StringBuilder();
        sb.append(str);
        sb.append(",");
        sb.append(strA);
        sb.append(",gnss,");
        sb.append(l());
        sb.append(",a");
        sb.append(k());
        sb.append(this.f.format(date) + ",baseInfo," + f2.a(x1VarB, l()));
        return sb.toString();
    }

    @Override // c.t.m.g.z1
    public boolean x() {
        return r0.b().b("enable_reflow_gnss_track");
    }

    @Override // c.t.m.g.z1
    public boolean y() {
        return true;
    }

    @Override // c.t.m.g.z1
    public void z() {
        super.z();
    }

    @Override // c.t.m.g.z1
    public byte[] a(byte[] bArr) {
        byte[] bArrA = h6.a().a(bArr, true);
        return b5.a(bArrA) ? r3.a : bArrA;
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
