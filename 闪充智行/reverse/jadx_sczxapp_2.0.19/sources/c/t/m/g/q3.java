package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class q3 {
    public static a a = a.UNKNOWN;

    /* JADX INFO: compiled from: TML */
    public enum a {
        UNKNOWN,
        FOREGROUND,
        BACKGROUND
    }

    public static synchronized void a(a aVar) {
        a = aVar;
    }

    public static synchronized a a() {
        return a;
    }
}
