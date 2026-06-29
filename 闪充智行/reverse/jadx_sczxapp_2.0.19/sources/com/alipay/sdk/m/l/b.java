package com.alipay.sdk.m.l;

/* JADX INFO: loaded from: classes.dex */
public class b {
    public static boolean a = false;
    public static String b;

    public static void a(String str) {
        b = str;
    }

    public static String b() {
        c cVarA = c.a(c.DOUBLE_REQUEST.b());
        return a(cVarA.b(), cVarA.a(), "");
    }

    public static boolean c() {
        return a;
    }

    public static String d() {
        return b;
    }

    public static String e() {
        c cVarA = c.a(c.PARAMS_ERROR.b());
        return a(cVarA.b(), cVarA.a(), "");
    }

    public static void a(boolean z) {
        a = z;
    }

    public static String a() {
        c cVarA = c.a(c.CANCELED.b());
        return a(cVarA.b(), cVarA.a(), "");
    }

    public static String a(int i, String str, String str2) {
        return "resultStatus={" + i + "};memo={" + str + "};result={" + str2 + "}";
    }
}
