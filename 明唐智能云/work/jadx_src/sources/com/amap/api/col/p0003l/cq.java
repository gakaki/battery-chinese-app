package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: GlShaderManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class cq {
    private a a;
    private b b;
    private b c;

    /* JADX INFO: compiled from: GlShaderManager.java */
    public static class a extends cp {
    }

    /* JADX INFO: compiled from: GlShaderManager.java */
    public static class b extends cp {
    }

    public final synchronized void a() {
        if (this.a != null) {
            this.a.a();
            this.a = null;
        }
        if (this.b != null) {
            this.b.a();
            this.b = null;
        }
        if (this.c != null) {
            this.c.a();
            this.c = null;
        }
    }
}
