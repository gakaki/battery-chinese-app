package com.amap.api.col.p0003l;

import java.util.List;

/* JADX INFO: compiled from: UploadBufferBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public final class jk extends jh {
    private static jk b = new jk();

    private static String a(String str) {
        return str == null ? "" : str;
    }

    public static jk b() {
        return b;
    }

    private jk() {
        super(5120);
    }

    public final byte[] a(byte[] bArr, byte[] bArr2, List<? extends jo> list) {
        if (list == null) {
            return null;
        }
        try {
            int size = list.size();
            if (size <= 0 || bArr == null) {
                return null;
            }
            a();
            int iA = jr.a((lc) this.a, bArr);
            int[] iArr = new int[size];
            for (int i = 0; i < size; i++) {
                jo joVar = list.get(i);
                iArr[i] = jw.a(this.a, (byte) joVar.a(), jw.a(this.a, joVar.b()));
            }
            this.a.c(jr.a(this.a, iA, bArr2 != null ? jr.b(this.a, bArr2) : 0, jr.a(this.a, iArr)));
            return this.a.c();
        } catch (Throwable th) {
            kv.a(th);
            return null;
        }
    }

    public final byte[] c() {
        super.a();
        try {
            this.a.c(ku.a(this.a, kt.a(), this.a.a(kt.f()), this.a.a(kt.c()), (byte) kt.m(), this.a.a(kt.i()), this.a.a(kt.h()), this.a.a(a(kt.g())), this.a.a(a(kt.j())), ks.a(kt.n()), this.a.a(kt.l()), this.a.a(kt.k()), this.a.a(kt.d()), this.a.a(kt.e())));
            return this.a.c();
        } catch (Exception e) {
            kv.a(e);
            return null;
        }
    }
}
