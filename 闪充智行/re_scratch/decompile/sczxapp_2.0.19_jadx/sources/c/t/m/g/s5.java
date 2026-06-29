package c.t.m.g;

import android.os.Build;
import c.t.m.g.z1;
import com.facebook.common.statfs.StatFsHelper;
import com.taobao.weex.el.parse.Operators;
import java.util.List;
import net.lingala.zip4j.crypto.PBKDF2.BinTools;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class s5 extends z1 {
    @Override // c.t.m.g.z1
    public boolean A() {
        return super.A();
    }

    @Override // c.t.m.g.z1
    public boolean B() {
        return false;
    }

    public final String C() {
        String strN;
        String str = g5.d().replaceAll("[| _,]", "") + "_" + g5.e() + "_" + g5.f();
        String str2 = ((String) a5.a(Build.MANUFACTURER, "")).replaceAll("[| _,]", "") + "_" + ((String) a5.a(g5.h(), "")).replaceAll("[| _,]", "");
        String strB = g5.b();
        if (b5.a(strB) || BinTools.hex.equals(strB)) {
            strB = g5.k();
        }
        StringBuilder sb = new StringBuilder("SYSTEM,");
        try {
            strN = b5.a(l.b) ? g5.n() : l.b;
        } catch (Exception unused) {
            strN = "";
        }
        sb.append(System.currentTimeMillis());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(strB);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(l.l == null ? "" : l.l.a());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(str);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(str2);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(Build.VERSION.SDK_INT);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(strN);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(l.a);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(o.c().replaceAll(":", "").toLowerCase());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(o.d());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(u5.d());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(u5.e());
        return sb.toString();
    }

    @Override // c.t.m.g.z1
    public String a() {
        return super.a();
    }

    @Override // c.t.m.g.z1
    public long b() {
        return 1800000L;
    }

    @Override // c.t.m.g.z1
    public long c() {
        return 1728000000L;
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
        return 15360;
    }

    @Override // c.t.m.g.z1
    public int g() {
        return super.g();
    }

    @Override // c.t.m.g.z1
    public long h() {
        return StatFsHelper.DEFAULT_DISK_RED_LEVEL_IN_BYTES;
    }

    @Override // c.t.m.g.z1
    public int i() {
        return 1;
    }

    @Override // c.t.m.g.z1
    public long j() {
        return 51200L;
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
        return "UT";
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
        return new long[]{0, 52428800};
    }

    @Override // c.t.m.g.z1
    public long[] q() {
        return new long[]{0, StatFsHelper.DEFAULT_DISK_RED_LEVEL_IN_BYTES};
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
        return d4.e + "?utr";
    }

    @Override // c.t.m.g.z1
    public String u() {
        return super.u();
    }

    @Override // c.t.m.g.z1
    public String v() {
        return C();
    }

    @Override // c.t.m.g.z1
    public String w() {
        return super.w();
    }

    @Override // c.t.m.g.z1
    public boolean x() {
        return r0.b().b("enable_user_track_reflow");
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
        return n.a(bArr, 3);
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
