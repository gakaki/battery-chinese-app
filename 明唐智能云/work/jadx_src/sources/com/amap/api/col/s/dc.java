package com.amap.api.col.s;

import java.lang.Thread;

/* JADX INFO: compiled from: BasicLogHandler.java */
/* JADX INFO: loaded from: classes.dex */
public class dc {
    protected static dc a;
    protected Thread.UncaughtExceptionHandler b;
    protected boolean c = true;

    protected void a() {
    }

    protected void a(ch chVar, String str, String str2) {
    }

    protected void a(ch chVar, boolean z) {
    }

    protected void a(Throwable th, int i, String str, String str2) {
    }

    public static void a(Throwable th, String str, String str2) {
        dc dcVar = a;
        if (dcVar != null) {
            dcVar.a(th, 1, str, str2);
        }
    }
}
