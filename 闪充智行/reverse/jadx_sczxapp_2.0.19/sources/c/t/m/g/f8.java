package c.t.m.g;

import android.content.Context;
import android.os.Process;
import android.util.Log;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocationManagerOptions;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f8 {
    public static volatile boolean a = false;
    public static volatile boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static o7 f111c = null;
    public static boolean d = false;

    /* JADX INFO: compiled from: TML */
    public class a extends z2 {
        @Override // c.t.m.g.z2
        public void a(int i, String str, String str2, Throwable th) {
            String strA = u4.a(th);
            if (strA.equals("no crash")) {
                if (f8.d()) {
                    f8.c(str, str2);
                }
            } else if (f8.d()) {
                f8.c(str, str2 + ",exp:" + strA);
            }
        }
    }

    public static void a(Context context) {
        if (a) {
            d = true;
            f111c = new o7(context, context.getExternalFilesDir("t_log"));
            x2.a(new a());
        }
        x2.a(false);
    }

    public static void b(String str, String str2) {
        if (a) {
            a(str, 6, str2);
        }
    }

    public static void c(String str, String str2) {
        if (a) {
            a(str, 4, str2);
        }
    }

    public static void d(String str, String str2) {
        u4.d(str, str2);
    }

    public static void e(String str, String str2) {
        r5.k().a(str, str2);
    }

    public static boolean f() {
        return d() || o8.a().b();
    }

    public static boolean d() {
        return a;
    }

    public static boolean e() {
        return d() || r0.b().b("start_core_log") || TencentLocationManagerOptions.startCoreLog;
    }

    public static boolean b() {
        return b && d();
    }

    public static boolean c() {
        return d() || e() || b8.a();
    }

    public static void a(String str, String str2) {
        if (a) {
            a(str, 3, str2);
        }
    }

    public static void a(String str, String str2, Throwable th) {
        if (a) {
            a(str, 6, str2 + " exception: " + Log.getStackTraceString(th));
        }
    }

    public static void a(String str) {
        a("#", 4, str);
    }

    public static void a(boolean z) {
        b = z;
    }

    public static void a(String str, int i, String str2) {
        o7 o7Var;
        if (!a || str2 == null || (o7Var = f111c) == null) {
            return;
        }
        o7Var.a(str, i, Operators.ARRAY_START_STR + Process.myPid() + "][" + Thread.currentThread().getName() + "]," + str2);
    }

    public static void a() {
        o7 o7Var = f111c;
        if (o7Var != null) {
            o7Var.e();
        }
    }
}
