package com.amap.api.col.s;

import java.io.File;

/* JADX INFO: compiled from: FileNumUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class eq extends eu {
    private int a;
    private String b;

    public eq(String str, eu euVar) {
        super(euVar);
        this.a = 30;
        this.b = str;
    }

    @Override // com.amap.api.col.s.eu
    protected final boolean a() {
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
            df.c(th, "fus", "gfn");
            return 0;
        }
    }
}
