package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e6 {
    public static boolean a = false;
    public static int b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f104c = false;

    public static void a(boolean z) {
        f104c = z;
    }

    public static void b(boolean z) {
        a = z;
    }

    public static void c() {
        b = 0;
    }

    public static void a(int i, boolean z) {
        if (!z) {
            int i2 = b;
            if ((i2 & i) != 0) {
                b = i2 - i;
                if (f8.d()) {
                    f8.c("AntiMockProvider", "delete fakeReason " + i);
                }
            }
        }
        if (z) {
            int i3 = b;
            if ((i3 & i) == 0) {
                b = i3 + i;
                if (f8.d()) {
                    f8.c("AntiMockProvider", "add fakeReason " + i);
                }
            }
        }
    }

    public static boolean b() {
        return a;
    }

    public static int a() {
        if (f104c && !a) {
            return b;
        }
        if (!f8.d()) {
            return 0;
        }
        f8.c("AntiMockProvider", "fakeReason 0," + f104c + "," + a);
        return 0;
    }

    public static float a(int i) {
        return (!f104c || a || (i & 16) == 0) ? 0.0f : 0.9f;
    }
}
