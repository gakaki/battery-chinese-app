package c.t.m.g;

import android.os.Build;
import android.os.Process;
import c.t.m.g.x1;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocationLogListener;
import java.util.Date;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b8 {
    public static TencentLocationLogListener a;

    /* JADX INFO: compiled from: TML */
    public class a extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ v5 f84c;
        public final /* synthetic */ String d;

        public a(v5 v5Var, String str) {
            this.f84c = v5Var;
            this.d = str;
        }

        @Override // c.t.m.g.r4
        public void c() {
            try {
                if (f8.c()) {
                    b8.a("permissionFlag," + s4.a().c(this.f84c.a));
                }
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a(this.d, "printPermissionFlag error", th);
                }
            }
        }
    }

    public static boolean a() {
        return a != null;
    }

    public static String b() {
        x1.b bVarC = v1.a().b().c();
        String strG = w5.g();
        StringBuilder sb = new StringBuilder();
        sb.append(c4.b("yyyyMMdd-HHmmss").format(new Date()));
        sb.append(",,,");
        sb.append(u5.e());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(bVarC.c());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(u5.e());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(bVarC.h());
        sb.append(",,");
        sb.append(strG);
        sb.append(",,");
        sb.append(u5.d());
        sb.append(Operators.ARRAY_SEPRATOR);
        b5.a("");
        sb.append("");
        return sb.toString();
    }

    public static String c() {
        x1 x1VarB = v1.a().b();
        return g5.c() + Operators.ARRAY_SEPRATOR + x1VarB.b().e() + Operators.ARRAY_SEPRATOR + x1VarB.c().c() + Operators.ARRAY_SEPRATOR + Build.BRAND + '_' + g5.m() + Operators.ARRAY_SEPRATOR + Build.VERSION.SDK_INT + Operators.ARRAY_SEPRATOR + y4.b() + ",,";
    }

    public static void a(TencentLocationLogListener tencentLocationLogListener) {
        a = tencentLocationLogListener;
    }

    public static void a(String str) {
        try {
            TencentLocationLogListener tencentLocationLogListener = a;
            if (tencentLocationLogListener != null) {
                tencentLocationLogListener.onSDKRunningLogChanged(4, "txLoc," + c4.b("yyyyMMdd-HHmmss:SSS").format(new Date()) + "," + Process.myPid() + "," + Thread.currentThread().getId() + "," + str);
            }
            if (f8.e()) {
                f8.d("CORE", str);
            }
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("coreLogUtil", "error:", th);
            }
        }
    }

    public static void a(String str, v5 v5Var) {
        h5.a(new a(v5Var, str));
    }
}
