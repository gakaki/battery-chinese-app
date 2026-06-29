package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public class dn {
    private static volatile dn a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private dm f689a;

    public static dn a() {
        if (a == null) {
            synchronized (dn.class) {
                if (a == null) {
                    a = new dn();
                }
            }
        }
        return a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public dm m418a() {
        return this.f689a;
    }

    public void a(dm dmVar) {
        this.f689a = dmVar;
    }
}
