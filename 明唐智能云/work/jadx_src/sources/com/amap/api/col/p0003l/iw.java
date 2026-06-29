package com.amap.api.col.p0003l;

import java.io.File;

/* JADX INFO: compiled from: FileNumUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class iw extends ja {
    private int a;
    private String b;

    public iw(String str, ja jaVar) {
        super(jaVar);
        this.a = 30;
        this.b = str;
    }

    @Override // com.amap.api.col.p0003l.ja
    protected final boolean c() {
        return a(this.b) >= this.a;
    }

    private static int a(String str) {
        try {
            File file = new File(str);
            if (file.exists()) {
                return file.list().length;
            }
            return 0;
        } catch (Throwable th) {
            gy.b(th, "fus", "gfn");
            return 0;
        }
    }
}
