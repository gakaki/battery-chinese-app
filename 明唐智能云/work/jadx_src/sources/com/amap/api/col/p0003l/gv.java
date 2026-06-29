package com.amap.api.col.p0003l;

import java.lang.Thread;

/* JADX INFO: compiled from: BasicLogHandler.java */
/* JADX INFO: loaded from: classes.dex */
public class gv {
    protected static gv a;
    protected Thread.UncaughtExceptionHandler b;
    protected boolean c = true;

    protected void a() {
    }

    protected void a(fu fuVar, String str, String str2) {
    }

    protected void a(fu fuVar, boolean z) {
    }

    protected void a(Throwable th, int i, String str, String str2) {
    }

    public static void a(Throwable th, String str, String str2) {
        gv gvVar = a;
        if (gvVar != null) {
            gvVar.a(th, 1, str, str2);
        }
    }
}
