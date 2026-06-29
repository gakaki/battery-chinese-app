package com.amap.api.col.p1093sl;

import java.io.File;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lw */
/* JADX INFO: compiled from: FileNumUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0812lw extends AbstractC0817ma {

    /* JADX INFO: renamed from: a */
    private int f2253a;

    /* JADX INFO: renamed from: b */
    private String f2254b;

    public C0812lw(String str, AbstractC0817ma abstractC0817ma) {
        super(abstractC0817ma);
        this.f2253a = 30;
        this.f2254b = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: c */
    protected final boolean mo2787c() {
        return m3223a(this.f2254b) >= this.f2253a;
    }

    /* JADX INFO: renamed from: a */
    private static int m3223a(String str) {
        try {
            File file = new File(str);
            if (file.exists()) {
                return file.list().length;
            }
            return 0;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "fus", "gfn");
            return 0;
        }
    }
}
