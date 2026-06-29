package com.g.gysdk.a;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class au {
    public static void a(Object obj) {
        if (obj == null) {
            obj = "";
        }
        if (obj instanceof Throwable) {
            ap.a((Throwable) obj);
            return;
        }
        ap.a(obj + "");
    }

    public static void a(String str) {
        ap.e(str);
    }

    public static void a(String str, String str2) {
        if (str == null) {
            str = "";
        }
        if (str2 == null) {
            str2 = "";
        }
        ap.a(str + str2);
    }

    public static void a(Throwable th) {
        ap.e(th);
    }

    public static void b(String str) {
        ao.a(str);
    }
}
