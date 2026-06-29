package c.t.m.g;

import android.os.Build;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class o {
    public static volatile String a = "";

    public static String a() {
        return e() ? a : g5.i();
    }

    public static String b() {
        return e() ? "" : g5.j();
    }

    public static String c() {
        return (!e() && Build.VERSION.SDK_INT < 29) ? g5.l() : "";
    }

    public static String d() {
        return e() ? a : g5.p();
    }

    public static boolean e() {
        return false;
    }
}
