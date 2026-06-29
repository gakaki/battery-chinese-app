package com.ta.a.c;

import java.io.File;
import java.io.RandomAccessFile;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;

/* JADX INFO: loaded from: classes2.dex */
public class c {
    private static File a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static FileChannel f311a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static FileLock f312a;
    private static File b;

    public static synchronized void c() {
        f.e();
        if (a == null) {
            a = new File(com.ta.a.b.e.c());
        }
        if (!a.exists()) {
            try {
                a.createNewFile();
            } catch (Exception unused) {
                return;
            }
        }
        if (f311a == null) {
            try {
                f311a = new RandomAccessFile(a, "rw").getChannel();
            } catch (Exception unused2) {
                return;
            }
        }
        try {
            f312a = f311a.lock();
        } catch (Throwable unused3) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x001b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static synchronized void d() {
        /*
            java.lang.Class<com.ta.a.c.c> r0 = com.ta.a.c.c.class
            monitor-enter(r0)
            com.ta.a.c.f.e()     // Catch: java.lang.Throwable -> L29
            java.nio.channels.FileLock r1 = com.ta.a.c.c.f312a     // Catch: java.lang.Throwable -> L29
            r2 = 0
            if (r1 == 0) goto L17
            java.nio.channels.FileLock r1 = com.ta.a.c.c.f312a     // Catch: java.lang.Exception -> L10 java.lang.Throwable -> L13
            r1.release()     // Catch: java.lang.Exception -> L10 java.lang.Throwable -> L13
        L10:
            com.ta.a.c.c.f312a = r2     // Catch: java.lang.Throwable -> L29
            goto L17
        L13:
            r1 = move-exception
            com.ta.a.c.c.f312a = r2     // Catch: java.lang.Throwable -> L29
            throw r1     // Catch: java.lang.Throwable -> L29
        L17:
            java.nio.channels.FileChannel r1 = com.ta.a.c.c.f311a     // Catch: java.lang.Throwable -> L29
            if (r1 == 0) goto L27
            java.nio.channels.FileChannel r1 = com.ta.a.c.c.f311a     // Catch: java.lang.Exception -> L20 java.lang.Throwable -> L23
            r1.close()     // Catch: java.lang.Exception -> L20 java.lang.Throwable -> L23
        L20:
            com.ta.a.c.c.f311a = r2     // Catch: java.lang.Throwable -> L29
            goto L27
        L23:
            r1 = move-exception
            com.ta.a.c.c.f311a = r2     // Catch: java.lang.Throwable -> L29
            throw r1     // Catch: java.lang.Throwable -> L29
        L27:
            monitor-exit(r0)
            return
        L29:
            r1 = move-exception
            monitor-exit(r0)
            throw r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ta.a.c.c.d():void");
    }
}
