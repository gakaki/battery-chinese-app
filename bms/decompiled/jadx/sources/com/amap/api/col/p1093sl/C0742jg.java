package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import java.util.Vector;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jg */
/* JADX INFO: compiled from: LogMemCacher.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0742jg {

    /* JADX INFO: renamed from: b */
    private static int f1797b = 100;

    /* JADX INFO: renamed from: d */
    private static int f1798d = 10000;

    /* JADX INFO: renamed from: a */
    private Vector<C0739jd> f1799a;

    /* JADX INFO: renamed from: c */
    private int f1800c;

    /* JADX INFO: renamed from: e */
    private int f1801e;

    /* JADX INFO: renamed from: a */
    public final Vector<C0739jd> m2788a() {
        return this.f1799a;
    }

    public C0742jg() {
        this.f1801e = 0;
        this.f1800c = 10;
        this.f1799a = new Vector<>();
    }

    public C0742jg(byte b) {
        this.f1800c = f1797b;
        this.f1801e = 0;
        this.f1799a = new Vector<>();
    }

    /* JADX INFO: renamed from: a */
    public final synchronized boolean m2790a(String str) {
        if (str == null) {
            return false;
        }
        if (this.f1799a.size() >= this.f1800c) {
            return true;
        }
        return this.f1801e + str.getBytes().length > f1798d;
    }

    /* JADX INFO: renamed from: b */
    public final synchronized void m2791b() {
        this.f1799a.clear();
        this.f1801e = 0;
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m2789a(C0739jd c0739jd) {
        if (c0739jd != null) {
            if (!TextUtils.isEmpty(c0739jd.m2753b())) {
                this.f1799a.add(c0739jd);
                this.f1801e += c0739jd.m2753b().getBytes().length;
            }
        }
    }
}
