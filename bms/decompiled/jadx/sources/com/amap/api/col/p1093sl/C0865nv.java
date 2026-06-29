package com.amap.api.col.p1093sl;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.net.UnknownHostException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.nv */
/* JADX INFO: compiled from: ALLog.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0865nv {
    /* JADX INFO: renamed from: a */
    public static void m3591a(Throwable th) {
        if (C0854nk.f2570a) {
            m3592b(th);
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m3592b(Throwable th) {
        if (th == null) {
            return "";
        }
        for (Throwable cause = th; cause != null; cause = cause.getCause()) {
            if (cause instanceof UnknownHostException) {
                return "";
            }
        }
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        th.printStackTrace(printWriter);
        printWriter.flush();
        return stringWriter.toString();
    }
}
