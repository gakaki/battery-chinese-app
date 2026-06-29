package com.g.gysdk.a;

import com.cmic.gen.sdk.auth.GenTokenListener;

/* JADX INFO: loaded from: classes.dex */
public class n {

    private static class a {
        private static final n a = new n();
    }

    private n() {
        com.cmic.gen.sdk.auth.c.getInstance(ab.a());
    }

    public static n a() {
        return a.a;
    }

    public static void a(boolean z) {
        com.cmic.gen.sdk.auth.c.setDebugMode(z);
    }

    public void a(long j) {
        com.cmic.gen.sdk.auth.c.getInstance(ab.a()).setOverTime(j);
    }

    public void a(String str, String str2, GenTokenListener genTokenListener) {
        com.cmic.gen.sdk.auth.c.getInstance(ab.a()).getPhoneInfo(str, str2, genTokenListener);
    }

    public void b(String str, String str2, GenTokenListener genTokenListener) {
        com.cmic.gen.sdk.auth.c.getInstance(ab.a()).loginAuth(str, str2, genTokenListener);
    }

    public void c(String str, String str2, GenTokenListener genTokenListener) {
        com.cmic.gen.sdk.auth.c.getInstance(ab.a()).mobileAuth(str, str2, genTokenListener);
    }
}
