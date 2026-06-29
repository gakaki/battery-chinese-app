package com.alipay.sdk.m.s;

import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: com.alipay.sdk.m.s.a$a, reason: collision with other inner class name */
    public interface InterfaceC0032a {
        void a(File file);

        void a(Throwable th);
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x0059 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void a(java.lang.String r4, java.lang.String r5, com.alipay.sdk.m.s.a.InterfaceC0032a r6) {
        /*
            java.lang.String r0 = "Server returned HTTP "
            java.net.URL r1 = new java.net.URL     // Catch: java.lang.Throwable -> L78
            r1.<init>(r4)     // Catch: java.lang.Throwable -> L78
            java.net.URLConnection r4 = r1.openConnection()     // Catch: java.lang.Throwable -> L78
            java.net.HttpURLConnection r4 = (java.net.HttpURLConnection) r4     // Catch: java.lang.Throwable -> L78
            r4.connect()     // Catch: java.lang.Throwable -> L78
            int r1 = r4.getResponseCode()     // Catch: java.lang.Throwable -> L78
            r2 = 200(0xc8, float:2.8E-43)
            if (r1 != r2) goto L62
            r4.getContentLength()     // Catch: java.lang.Throwable -> L78
            java.io.File r0 = new java.io.File     // Catch: java.lang.Throwable -> L78
            r0.<init>(r5)     // Catch: java.lang.Throwable -> L78
            boolean r5 = r0.exists()     // Catch: java.lang.Throwable -> L78
            if (r5 == 0) goto L29
            r0.delete()     // Catch: java.lang.Throwable -> L78
        L29:
            java.io.InputStream r4 = r4.getInputStream()     // Catch: java.lang.Throwable -> L78
            java.io.FileOutputStream r5 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L56
            r5.<init>(r0)     // Catch: java.lang.Throwable -> L56
            r1 = 4096(0x1000, float:5.74E-42)
            byte[] r1 = new byte[r1]     // Catch: java.lang.Throwable -> L4c
        L36:
            int r2 = r4.read(r1)     // Catch: java.lang.Throwable -> L4c
            r3 = -1
            if (r2 == r3) goto L42
            r3 = 0
            r5.write(r1, r3, r2)     // Catch: java.lang.Throwable -> L4c
            goto L36
        L42:
            r6.a(r0)     // Catch: java.lang.Throwable -> L4c
            r5.close()     // Catch: java.lang.Throwable -> L56
            r4.close()     // Catch: java.lang.Throwable -> L78
            return
        L4c:
            r0 = move-exception
            r5.close()     // Catch: java.lang.Throwable -> L51
            goto L55
        L51:
            r5 = move-exception
            r0.addSuppressed(r5)     // Catch: java.lang.Throwable -> L56
        L55:
            throw r0     // Catch: java.lang.Throwable -> L56
        L56:
            r5 = move-exception
            if (r4 == 0) goto L61
            r4.close()     // Catch: java.lang.Throwable -> L5d
            goto L61
        L5d:
            r4 = move-exception
            r5.addSuppressed(r4)     // Catch: java.lang.Throwable -> L78
        L61:
            throw r5     // Catch: java.lang.Throwable -> L78
        L62:
            java.io.IOException r5 = new java.io.IOException     // Catch: java.lang.Throwable -> L78
            java.lang.StringBuilder r1 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L78
            r1.<init>(r0)     // Catch: java.lang.Throwable -> L78
            int r4 = r4.getResponseCode()     // Catch: java.lang.Throwable -> L78
            r1.append(r4)     // Catch: java.lang.Throwable -> L78
            java.lang.String r4 = r1.toString()     // Catch: java.lang.Throwable -> L78
            r5.<init>(r4)     // Catch: java.lang.Throwable -> L78
            throw r5     // Catch: java.lang.Throwable -> L78
        L78:
            r4 = move-exception
            r6.a(r4)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.m.s.a.a(java.lang.String, java.lang.String, com.alipay.sdk.m.s.a$a):void");
    }
}
