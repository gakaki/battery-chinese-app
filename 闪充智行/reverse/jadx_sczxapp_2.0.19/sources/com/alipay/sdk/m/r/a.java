package com.alipay.sdk.m.r;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public final String a;
    public final String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f322c;

    /* JADX INFO: renamed from: com.alipay.sdk.m.r.a$a, reason: collision with other inner class name */
    public static class C0030a {
        public static String a = "0";
        public static String b = "1";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static String f323c = "2";
    }

    public a(String str, String str2, String str3) {
        this.a = str;
        this.b = str2;
        this.f322c = str3;
    }

    public String a() {
        return this.a;
    }

    public String b() {
        return this.b;
    }

    public String c() {
        return this.f322c;
    }

    public String toString() {
        return "updateStrategy: " + this.f322c + " sha256:" + this.a + " sourceUrl:" + this.b;
    }
}
