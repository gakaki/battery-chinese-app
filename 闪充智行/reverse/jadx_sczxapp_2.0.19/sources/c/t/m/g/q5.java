package c.t.m.g;

import c.t.m.g.x1;
import c.t.m.g.z1;
import com.facebook.common.statfs.StatFsHelper;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.util.Md5;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class q5 extends z1 {
    public static SimpleDateFormat g = c4.b("yyyyMMdd-HHmmss");
    public final Date f = new Date();

    @Override // c.t.m.g.z1
    public boolean A() {
        return super.A();
    }

    public String C() {
        return "1\t";
    }

    public String D() {
        x1 x1VarB = v1.a().b();
        x1.b bVarC = x1VarB.c();
        x1.a aVarB = x1VarB.b();
        this.f.setTime(System.currentTimeMillis());
        return g.format(this.f) + Operators.ARRAY_SEPRATOR + bVarC.c() + Operators.ARRAY_SEPRATOR + u5.e() + Operators.ARRAY_SEPRATOR + u5.d() + Operators.ARRAY_SEPRATOR + aVarB.e();
    }

    @Override // c.t.m.g.z1
    public String a() {
        return super.a();
    }

    @Override // c.t.m.g.z1
    public long b() {
        return 1200000L;
    }

    @Override // c.t.m.g.z1
    public long c() {
        return 86400000L;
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
        return 52428800L;
    }

    @Override // c.t.m.g.z1
    public int i() {
        return 5;
    }

    @Override // c.t.m.g.z1
    public long j() {
        return 102400L;
    }

    @Override // c.t.m.g.z1
    public String k() {
        return Operators.DOLLAR_STR;
    }

    @Override // c.t.m.g.z1
    public String l() {
        return super.l();
    }

    @Override // c.t.m.g.z1
    public String m() {
        return "Stat";
    }

    @Override // c.t.m.g.z1
    public long n() {
        return StatFsHelper.DEFAULT_DISK_RED_LEVEL_IN_BYTES;
    }

    @Override // c.t.m.g.z1
    public z1.c o() {
        return z1.c.MobileAndWifi;
    }

    @Override // c.t.m.g.z1
    public long[] p() {
        return new long[]{102400, StatFsHelper.DEFAULT_DISK_RED_LEVEL_IN_BYTES};
    }

    @Override // c.t.m.g.z1
    public long[] q() {
        return new long[]{10485760, 524288000};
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
        return "https://cs.map.qq.com/backflow/trajectory_uni";
    }

    @Override // c.t.m.g.z1
    public String u() {
        return super.u();
    }

    @Override // c.t.m.g.z1
    public String v() {
        String str = C() + "Stat," + D();
        try {
            u4.c("ReflowStatisticsLogConfig", "head:" + str);
            r5.k().a("SYSTEM", b8.c());
            return str;
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a("ReflowStatisticsLogConfig", "insertBufferHeaderEveryTime error.", th);
            }
            return str;
        }
    }

    @Override // c.t.m.g.z1
    public String w() {
        return super.w();
    }

    @Override // c.t.m.g.z1
    public boolean x() {
        return o8.a().b();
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
