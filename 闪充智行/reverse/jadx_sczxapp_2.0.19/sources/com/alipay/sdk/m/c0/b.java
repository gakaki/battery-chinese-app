package com.alipay.sdk.m.c0;

/* JADX INFO: loaded from: classes.dex */
public class b {
    /* JADX WARN: Removed duplicated region for block: B:23:0x0042 A[Catch: all -> 0x0045, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0045, blocks: (B:11:0x002d, B:23:0x0042), top: B:29:0x0006 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(java.lang.String r4, java.lang.String r5) throws java.lang.Throwable {
        /*
            java.lang.StringBuilder r0 = new java.lang.StringBuilder
            r0.<init>()
            r1 = 0
            java.io.File r2 = new java.io.File     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            r2.<init>(r4, r5)     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            boolean r4 = r2.exists()     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            if (r4 != 0) goto L12
            return r1
        L12:
            java.io.BufferedReader r4 = new java.io.BufferedReader     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            java.io.InputStreamReader r5 = new java.io.InputStreamReader     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            java.io.FileInputStream r3 = new java.io.FileInputStream     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            r3.<init>(r2)     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            java.lang.String r2 = "UTF-8"
            r5.<init>(r3, r2)     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
            r4.<init>(r5)     // Catch: java.lang.Throwable -> L37 java.io.IOException -> L3f
        L23:
            java.lang.String r5 = r4.readLine()     // Catch: java.lang.Throwable -> L31 java.io.IOException -> L34
            if (r5 == 0) goto L2d
            r0.append(r5)     // Catch: java.lang.Throwable -> L31 java.io.IOException -> L34
            goto L23
        L2d:
            r4.close()     // Catch: java.lang.Throwable -> L45
            goto L45
        L31:
            r5 = move-exception
            r1 = r4
            goto L39
        L34:
            r1 = r4
            goto L40
        L37:
            r4 = move-exception
            r5 = r4
        L39:
            if (r1 == 0) goto L3e
            r1.close()     // Catch: java.lang.Throwable -> L3e
        L3e:
            throw r5
        L3f:
        L40:
            if (r1 == 0) goto L45
            r1.close()     // Catch: java.lang.Throwable -> L45
        L45:
            java.lang.String r4 = r0.toString()
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.m.c0.b.a(java.lang.String, java.lang.String):java.lang.String");
    }
}
