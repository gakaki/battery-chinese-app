package com.amap.api.col.p1093sl;

import android.opengl.GLES20;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cq */
/* JADX INFO: compiled from: GlShader.java */
/* JADX INFO: loaded from: classes.dex */
public class C0563cq {

    /* JADX INFO: renamed from: a */
    public int f526a;

    /* JADX INFO: renamed from: b */
    public int f527b;

    /* JADX INFO: renamed from: c */
    public int f528c;

    /* JADX INFO: renamed from: d */
    private boolean f529d;

    /* JADX INFO: renamed from: a */
    public final void m1265a() {
        int i = this.f526a;
        if (i >= 0) {
            GLES20.glDeleteProgram(i);
        }
        int i2 = this.f527b;
        if (i2 >= 0) {
            GLES20.glDeleteShader(i2);
        }
        int i3 = this.f528c;
        if (i3 >= 0) {
            GLES20.glDeleteShader(i3);
        }
        this.f529d = true;
    }
}
