package c.t.m.g;

import android.content.Context;
import android.os.Build;
import c.t.m.g.x1;
import com.taobao.weex.utils.tools.TimeCalculator;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class u5 extends x1 {
    public static volatile String d;
    public static volatile String e;
    public final Context a;
    public final x1.a b = new a(this);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x1.b f187c = new b();

    /* JADX INFO: compiled from: TML */
    public class a implements x1.a {
        public a(u5 u5Var) {
        }

        @Override // c.t.m.g.x1.a
        public String a() {
            return "SDK";
        }

        @Override // c.t.m.g.x1.a
        public String b() {
            return g5.c();
        }

        @Override // c.t.m.g.x1.a
        public String c() {
            return u5.e;
        }

        @Override // c.t.m.g.x1.a
        public String d() {
            return u5.d;
        }

        @Override // c.t.m.g.x1.a
        public String e() {
            return "7.6.1.3.official_1-250818";
        }

        @Override // c.t.m.g.x1.a
        public String f() {
            return u5.e;
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b implements x1.b {
        public b() {
        }

        @Override // c.t.m.g.x1.b
        public String a() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String b() {
            return TimeCalculator.PLATFORM_ANDROID;
        }

        @Override // c.t.m.g.x1.b
        public String c() {
            return g5.k();
        }

        @Override // c.t.m.g.x1.b
        public String d() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String e() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String f() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String g() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String h() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String i() {
            return v5.a(u5.this.a).a().p();
        }

        @Override // c.t.m.g.x1.b
        public String j() {
            return v5.a(u5.this.a).a().r();
        }

        @Override // c.t.m.g.x1.b
        public String k() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String l() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String m() {
            return Build.VERSION.SDK_INT + "";
        }

        @Override // c.t.m.g.x1.b
        public String n() {
            return "";
        }

        @Override // c.t.m.g.x1.b
        public String o() {
            return b1.b();
        }
    }

    public u5(Context context) {
        this.a = context;
    }

    public static String d() {
        return e;
    }

    public static String e() {
        return d;
    }

    @Override // c.t.m.g.x1
    public x1.a b() {
        return this.b;
    }

    @Override // c.t.m.g.x1
    public x1.b c() {
        return this.f187c;
    }

    public static void b(String str) {
        d = str;
    }

    @Override // c.t.m.g.x1
    public Context a() {
        return this.a;
    }

    public static void a(String str) {
        e = str;
    }
}
