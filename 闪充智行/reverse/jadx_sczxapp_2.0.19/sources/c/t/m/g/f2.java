package c.t.m.g;

import android.content.SharedPreferences;
import c.t.m.g.x1;
import c.t.m.g.y4;
import com.taobao.weex.el.parse.Operators;
import java.io.File;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f2 {
    public static volatile SharedPreferences a;

    /* JADX INFO: compiled from: TML */
    public class a implements Comparator<File> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(File file, File file2) {
            long jLastModified = file.lastModified() - file2.lastModified();
            if (jLastModified > 0) {
                return -1;
            }
            return jLastModified < 0 ? 1 : 0;
        }
    }

    public static String a(String str) {
        x1 x1VarB = v1.a().b();
        String strE = x1VarB == null ? "" : x1VarB.c().e();
        if (b5.a(strE)) {
            strE = g5.k();
        }
        return str + "_" + strE + "_" + g5.a();
    }

    /* JADX WARN: Removed duplicated region for block: B:113:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:97:0x02e6  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void b(java.lang.String r25, long r26, long r28, int r30, java.util.List<java.lang.String> r31) {
        /*
            Method dump skipped, instruction units count: 782
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.f2.b(java.lang.String, long, long, int, java.util.List):void");
    }

    public static SharedPreferences a() {
        if (a == null) {
            return f5.a("LocationSDK_Reflow");
        }
        return a;
    }

    public static String a(z1 z1Var, String str) {
        return z1Var.m() + str;
    }

    public static void a(String str, long j, long j2, int i, List<String> list) {
        try {
            b(str, j, j2, i, list);
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a("ReflowUtil", "cleanDirStrategy() error.", th);
            }
        }
    }

    public static long a(long j) {
        return (j % 86400000) + 28800000;
    }

    public static boolean a(z1 z1Var, long j) {
        boolean z;
        y4.a aVarC = y4.c();
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jA = jCurrentTimeMillis - a(jCurrentTimeMillis);
        String strA = a(z1Var, "_today_mobile_buffer_time");
        String strA2 = a(z1Var, "_today_mobile_buffer_cost");
        long jLongValue = ((Long) f5.a(a(), strA, (Object) 0L)).longValue();
        long jLongValue2 = ((Long) f5.a(a(), strA2, (Object) 0L)).longValue();
        long j2 = jLongValue == jA ? jLongValue2 : 0L;
        if (aVarC != y4.a.NETWORK_MOBILE) {
            z = false;
        } else if (j2 > z1Var.n()) {
            z = true;
        } else {
            f5.b(a(), strA, Long.valueOf(jA));
            f5.b(a(), strA2, Long.valueOf(j2 + j));
            z = false;
        }
        if (e2.a()) {
            e2.a("ReflowUtil", "judgeExceedMobileTrafficToday:" + z + ", " + z1Var.m() + ", netStatus=" + aVarC + ", curTimeMs=" + jCurrentTimeMillis + ", timeToday=" + jA + ", costToday=" + j2 + ", spTime=" + jLongValue + ", spCost=" + jLongValue2);
        }
        return z;
    }

    public static String a(x1.a aVar, x1.b bVar) {
        String strE = bVar.e();
        String strO = bVar.o();
        String strO2 = bVar.o();
        String strC = aVar.c();
        StringBuilder sb = new StringBuilder(",,");
        String strD = aVar.d();
        String strI = bVar.i();
        sb.append(strE);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(g5.k());
        sb.append(Operators.ARRAY_SEPRATOR);
        if (b5.a(strI)) {
            strI = "";
        }
        sb.append(strI);
        sb.append(",,,");
        sb.append(strO);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(strO2);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(strC);
        sb.append(Operators.ARRAY_SEPRATOR);
        if (b5.a(strD)) {
            strD = "";
        }
        sb.append(strD);
        return sb.toString();
    }

    public static String a(x1 x1Var, String str) {
        x1.a aVarB = x1Var.b();
        x1.b bVarC = x1Var.c();
        return aVarB.a() + "," + aVarB.b() + "," + aVarB.f() + "," + aVarB.e() + "," + bVarC.b() + "," + bVarC.m() + "," + bVarC.e() + "," + bVarC.h() + "," + bVarC.n() + "," + bVarC.a() + "," + bVarC.o() + "," + bVarC.d() + "," + bVarC.c() + "," + bVarC.j() + "," + bVarC.g() + "," + bVarC.l() + "," + bVarC.f() + "," + bVarC.k() + "," + str;
    }
}
