package com.vivo.push.e;

import java.util.ArrayList;

/* JADX INFO: compiled from: TestManager.java */
/* JADX INFO: loaded from: classes2.dex */
public final class a {
    private static String[] a = {"com.vivo.pushservice", "com.vivo.pushdemo.test", "com.vivo.sdk.test", "com.vivo.hybrid"};
    private ArrayList<String> b;

    /* synthetic */ a(byte b) {
        this();
    }

    public static a a() {
        return C0107a.a;
    }

    /* JADX INFO: renamed from: com.vivo.push.e.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: TestManager.java */
    private static class C0107a {
        private static a a = new a(0);
    }

    private a() {
        this.b = null;
        this.b = new ArrayList<>();
    }

    public final ArrayList<String> b() {
        return new ArrayList<>(this.b);
    }

    public final boolean c() {
        ArrayList<String> arrayList = this.b;
        return (arrayList == null || arrayList.size() == 0) ? false : true;
    }
}
