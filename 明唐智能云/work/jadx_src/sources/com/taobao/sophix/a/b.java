package com.taobao.sophix.a;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class b extends Exception {
    private int a;

    public b(int i, String str) {
        super(str);
        this.a = i;
    }

    public b(int i, Throwable th) {
        super(th);
        this.a = i;
    }

    public int a() {
        return this.a;
    }
}
