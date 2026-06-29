package com.taobao.android.tlog.message;

/* JADX INFO: compiled from: TLogRpcUtils.java */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    /* JADX WARN: Removed duplicated region for block: B:39:0x00af A[Catch: IOException -> 0x00ab, TRY_LEAVE, TryCatch #8 {IOException -> 0x00ab, blocks: (B:35:0x00a7, B:39:0x00af), top: B:46:0x00a7 }] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00a7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(java.lang.String r6, java.lang.String r7) throws java.lang.Exception {
        /*
            java.lang.String r0 = "RPC SEND CLOSE ERROR"
            java.lang.String r1 = ""
            r2 = 0
            java.net.URL r3 = new java.net.URL     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            r3.<init>(r6)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            java.net.URLConnection r6 = r3.openConnection()     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            java.lang.String r3 = "accept"
        */
        //  java.lang.String r4 = "*/*"
        /*
            r6.setRequestProperty(r3, r4)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            java.lang.String r3 = "connection"
            java.lang.String r4 = "Keep-Alive"
            r6.setRequestProperty(r3, r4)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            java.lang.String r3 = "user-agent"
            java.lang.String r4 = "Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.1;SV1)"
            r6.setRequestProperty(r3, r4)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            r3 = 1
            r6.setDoOutput(r3)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            r6.setDoInput(r3)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            java.io.PrintWriter r3 = new java.io.PrintWriter     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            java.io.OutputStream r4 = r6.getOutputStream()     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            r3.<init>(r4)     // Catch: java.lang.Throwable -> L82 java.lang.Exception -> L85
            r3.print(r7)     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
            r3.flush()     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
            java.io.BufferedReader r7 = new java.io.BufferedReader     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
            java.io.InputStreamReader r4 = new java.io.InputStreamReader     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
            java.io.InputStream r6 = r6.getInputStream()     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
            r4.<init>(r6)     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
            r7.<init>(r4)     // Catch: java.lang.Throwable -> L7a java.lang.Exception -> L7e
        L47:
            java.lang.String r6 = r7.readLine()     // Catch: java.lang.Throwable -> L76 java.lang.Exception -> L78
            if (r6 == 0) goto L5d
            java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L76 java.lang.Exception -> L78
            r2.<init>()     // Catch: java.lang.Throwable -> L76 java.lang.Exception -> L78
            r2.append(r1)     // Catch: java.lang.Throwable -> L76 java.lang.Exception -> L78
            r2.append(r6)     // Catch: java.lang.Throwable -> L76 java.lang.Exception -> L78
            java.lang.String r1 = r2.toString()     // Catch: java.lang.Throwable -> L76 java.lang.Exception -> L78
            goto L47
        L5d:
            r3.close()     // Catch: java.io.IOException -> L64
            r7.close()     // Catch: java.io.IOException -> L64
            goto La3
        L64:
            r6 = move-exception
            com.taobao.tao.log.TLogInitializer r7 = com.taobao.tao.log.TLogInitializer.getInstance()
            com.taobao.tao.log.monitor.TLogMonitor r7 = r7.gettLogMonitor()
            java.lang.String r2 = com.taobao.tao.log.monitor.TLogStage.MSG_SEND
            r7.stageError(r2, r0, r6)
            r6.printStackTrace()
            goto La3
        L76:
            r6 = move-exception
            goto L7c
        L78:
            r6 = move-exception
            goto L80
        L7a:
            r6 = move-exception
            r7 = r2
        L7c:
            r2 = r3
            goto La5
        L7e:
            r6 = move-exception
            r7 = r2
        L80:
            r2 = r3
            goto L87
        L82:
            r6 = move-exception
            r7 = r2
            goto La5
        L85:
            r6 = move-exception
            r7 = r2
        L87:
            com.taobao.tao.log.TLogInitializer r3 = com.taobao.tao.log.TLogInitializer.getInstance()     // Catch: java.lang.Throwable -> La4
            com.taobao.tao.log.monitor.TLogMonitor r3 = r3.gettLogMonitor()     // Catch: java.lang.Throwable -> La4
            java.lang.String r4 = com.taobao.tao.log.monitor.TLogStage.MSG_SEND     // Catch: java.lang.Throwable -> La4
            java.lang.String r5 = "RPC SEND ERROR"
            r3.stageError(r4, r5, r6)     // Catch: java.lang.Throwable -> La4
            r6.printStackTrace()     // Catch: java.lang.Throwable -> La4
            if (r2 == 0) goto L9e
            r2.close()     // Catch: java.io.IOException -> L64
        L9e:
            if (r7 == 0) goto La3
            r7.close()     // Catch: java.io.IOException -> L64
        La3:
            return r1
        La4:
            r6 = move-exception
        La5:
            if (r2 == 0) goto Lad
            r2.close()     // Catch: java.io.IOException -> Lab
            goto Lad
        Lab:
            r7 = move-exception
            goto Lb3
        Lad:
            if (r7 == 0) goto Lc3
            r7.close()     // Catch: java.io.IOException -> Lab
            goto Lc3
        Lb3:
            com.taobao.tao.log.TLogInitializer r1 = com.taobao.tao.log.TLogInitializer.getInstance()
            com.taobao.tao.log.monitor.TLogMonitor r1 = r1.gettLogMonitor()
            java.lang.String r2 = com.taobao.tao.log.monitor.TLogStage.MSG_SEND
            r1.stageError(r2, r0, r7)
            r7.printStackTrace()
        Lc3:
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.android.tlog.message.a.a(java.lang.String, java.lang.String):java.lang.String");
    }
}
