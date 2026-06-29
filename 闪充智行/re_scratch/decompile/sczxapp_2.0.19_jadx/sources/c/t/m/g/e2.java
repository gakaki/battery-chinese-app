package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e2 {
    public static boolean a() {
        return u4.a();
    }

    public static void a(String str, String str2) {
        if (a()) {
            u4.a("ReflowLogUtil", str + " -> " + str2);
        }
    }

    public static void a(String str, String str2, Throwable th) {
        if (a()) {
            u4.a("ReflowLogUtil", str + " -> " + str2, th);
        }
    }
}
