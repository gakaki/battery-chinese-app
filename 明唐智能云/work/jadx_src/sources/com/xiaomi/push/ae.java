package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public class ae {
    private static int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public static final String f553a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public static final boolean f554a;
    public static final boolean b;
    public static final boolean c;
    public static final boolean d;
    public static boolean e;
    public static final boolean f;
    public static final boolean g;

    static {
        int i;
        String str = ah.f555a ? "ONEBOX" : "@SHIP.TO.2A2FE0D7@";
        f553a = str;
        boolean zContains = str.contains("2A2FE0D7");
        f554a = zContains;
        boolean z = false;
        b = zContains || "DEBUG".equalsIgnoreCase(f553a);
        c = "LOGABLE".equalsIgnoreCase(f553a);
        d = f553a.contains("YY");
        e = f553a.equalsIgnoreCase("TEST");
        f = "BETA".equalsIgnoreCase(f553a);
        String str2 = f553a;
        if (str2 != null && str2.startsWith("RC")) {
            z = true;
        }
        g = z;
        a = 1;
        if (f553a.equalsIgnoreCase("SANDBOX")) {
            i = 2;
        } else {
            if (!f553a.equalsIgnoreCase("ONEBOX")) {
                a = 1;
                return;
            }
            i = 3;
        }
        a = i;
    }

    public static int a() {
        return a;
    }

    public static void a(int i) {
        a = i;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m310a() {
        return a == 2;
    }

    public static boolean b() {
        return a == 3;
    }
}
