package com.xiaomi.push;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class fx implements Cloneable {
    public static String a = "wcc-ml-test10.bj";
    public static final String b = ah.a;
    public static String c = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private int f879a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ga f880a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f881a = fw.f864a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private boolean f882b = true;
    private String d;
    private String e;
    private String f;

    public fx(Map<String, Integer> map, int i, String str, ga gaVar) {
        a(map, i, str, gaVar);
    }

    public static final String a() {
        String str = c;
        return str != null ? str : ae.m310a() ? "sandbox.xmpush.xiaomi.com" : ae.b() ? b : "app.chat.xiaomi.net";
    }

    public static final void a(String str) {
        if (m.m768a(v.m894a()) && ae.b()) {
            return;
        }
        c = str;
    }

    private void a(Map<String, Integer> map, int i, String str, ga gaVar) {
        this.f879a = i;
        this.d = str;
        this.f880a = gaVar;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public int m565a() {
        return this.f879a;
    }

    public void a(boolean z) {
        this.f881a = z;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m566a() {
        return this.f881a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public byte[] mo567a() {
        return null;
    }

    public String b() {
        return this.f;
    }

    public void b(String str) {
        this.f = str;
    }

    public String c() {
        if (this.e == null) {
            this.e = a();
        }
        return this.e;
    }

    public void c(String str) {
        this.e = str;
    }
}
