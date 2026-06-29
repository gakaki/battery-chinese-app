package c.t.m.g;

import android.os.Build;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class c8 {
    public static int a(int i) {
        if (i <= 32) {
            return 1;
        }
        if (i <= 64) {
            return 2;
        }
        if (i <= 96) {
            return 3;
        }
        if (i < 193 || i > 195) {
            return (i < 201 || i > 235) ? -1 : 5;
        }
        return 4;
    }

    /* JADX WARN: Removed duplicated region for block: B:61:0x0135  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static c.t.m.g.c7 a(java.lang.Object r22) {
        /*
            Method dump skipped, instruction units count: 331
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.c8.a(java.lang.Object):c.t.m.g.c7");
    }

    /* JADX WARN: Removed duplicated region for block: B:63:0x01b7  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static c.t.m.g.c7 b(java.lang.Object r28) {
        /*
            Method dump skipped, instruction units count: 482
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.c8.b(java.lang.Object):c.t.m.g.c7");
    }

    public static c7 c(Object obj) {
        return Build.VERSION.SDK_INT >= 24 ? b(obj) : a(obj);
    }
}
