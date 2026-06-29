package c.t.m.g;

import c.t.m.g.z1;
import com.facebook.common.statfs.StatFsHelper;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocationManagerOptions;
import io.dcloud.common.util.Md5;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k5 extends z1 {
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
        return 1200000L;
    }

    @Override // c.t.m.g.z1
    public long c() {
        return 864000000L;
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
        return "CoreLog";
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
        return "https://cs.map.qq.com/atta?type=1&multi=1";
    }

    @Override // c.t.m.g.z1
    public String u() {
        return super.u();
    }

    @Override // c.t.m.g.z1
    public String v() {
        String str = "LOC_CORE," + b8.b();
        try {
            u4.c("CoreLogHeader", str);
            l5.k().a("SYSTEM", b8.c());
            l5.k().a("PERMISSION", s4.a().c(x3.a()));
            return str;
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a("ReflowCoreLogConfig", "insertBufferHeaderEveryTime error.", th);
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
        return r0.b().b("start_core_log") || TencentLocationManagerOptions.startCoreLog;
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
        int i = length + 4;
        byte[] bArr2 = new byte[i];
        System.arraycopy(bArrA2, 0, bArr2, 0, 4);
        System.arraycopy(bArrA, 0, bArr2, 4, bArrA.length);
        u4.e("CBUF", "CoreLog,[src,enc]=[" + bArr.length + "," + i + Operators.ARRAY_END_STR);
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
