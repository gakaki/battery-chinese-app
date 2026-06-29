package com.amap.api.col.p0003l;

import android.text.TextUtils;
import java.util.Vector;

/* JADX INFO: compiled from: LogMemCacher.java */
/* JADX INFO: loaded from: classes.dex */
public final class gh {
    private static int b = 100;
    private static int d = 10000;
    private Vector<ge> a;
    private int c;
    private int e;

    public gh() {
        this.c = b;
        this.e = 0;
        this.c = 10;
        this.a = new Vector<>();
    }

    public gh(byte b2) {
        this.c = b;
        this.e = 0;
        this.a = new Vector<>();
    }

    public final synchronized boolean a(String str) {
        if (str == null) {
            return false;
        }
        if (this.a.size() >= this.c) {
            return true;
        }
        return this.e + str.getBytes().length > d;
    }

    public final Vector<ge> a() {
        return this.a;
    }

    public final synchronized void b() {
        this.a.clear();
        this.e = 0;
    }

    public final synchronized void a(ge geVar) {
        if (geVar != null) {
            if (!TextUtils.isEmpty(geVar.b())) {
                this.a.add(geVar);
                this.e += geVar.b().getBytes().length;
            }
        }
    }
}
