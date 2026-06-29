package com.taobao.android.tlog.uploader;

/* JADX INFO: loaded from: classes2.dex */
public class TLogFileUtils {
    /* JADX WARN: Removed duplicated region for block: B:38:0x0098  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x009d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.io.File copyFile(java.io.File r10, java.io.File r11) throws java.lang.Exception {
        /*
            r0 = 0
        L1:
            r1 = 3
            r2 = 0
            if (r0 >= r1) goto La1
            boolean r1 = r11.exists()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            if (r1 != 0) goto L1f
            java.io.File r1 = r11.getParentFile()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            boolean r1 = r1.exists()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            if (r1 != 0) goto L1c
            java.io.File r1 = r11.getParentFile()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            r1.mkdirs()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
        L1c:
            r11.createNewFile()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
        L1f:
            java.io.FileInputStream r1 = new java.io.FileInputStream     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            r1.<init>(r10)     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            java.nio.channels.FileChannel r1 = r1.getChannel()     // Catch: java.lang.Throwable -> L51 java.lang.Exception -> L54
            java.io.FileOutputStream r3 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L47 java.lang.Exception -> L4b
            r3.<init>(r11)     // Catch: java.lang.Throwable -> L47 java.lang.Exception -> L4b
            java.nio.channels.FileChannel r2 = r3.getChannel()     // Catch: java.lang.Throwable -> L47 java.lang.Exception -> L4b
            r4 = 0
            long r6 = r1.size()     // Catch: java.lang.Throwable -> L47 java.lang.Exception -> L4b
            r3 = r1
            r8 = r2
            r3.transferTo(r4, r6, r8)     // Catch: java.lang.Throwable -> L47 java.lang.Exception -> L4b
            if (r1 == 0) goto L41
            r1.close()
        L41:
            if (r2 == 0) goto L46
            r2.close()
        L46:
            return r11
        L47:
            r10 = move-exception
            r3 = r2
            r2 = r1
            goto L96
        L4b:
            r3 = move-exception
            r9 = r2
            r2 = r1
            r1 = r3
            r3 = r9
            goto L56
        L51:
            r10 = move-exception
            r3 = r2
            goto L96
        L54:
            r1 = move-exception
            r3 = r2
        L56:
            r11.delete()     // Catch: java.lang.Throwable -> L95
            r4 = 2
            if (r0 == r4) goto L69
            if (r2 == 0) goto L61
            r2.close()
        L61:
            if (r3 == 0) goto L66
            r3.close()
        L66:
            int r0 = r0 + 1
            goto L1
        L69:
            java.lang.Exception r0 = new java.lang.Exception     // Catch: java.lang.Throwable -> L95
            java.lang.StringBuilder r4 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L95
            r4.<init>()     // Catch: java.lang.Throwable -> L95
            java.lang.String r5 = "Failed to copy file[src="
            r4.append(r5)     // Catch: java.lang.Throwable -> L95
            java.lang.String r10 = r10.getAbsolutePath()     // Catch: java.lang.Throwable -> L95
            r4.append(r10)     // Catch: java.lang.Throwable -> L95
            java.lang.String r10 = ", dest="
            r4.append(r10)     // Catch: java.lang.Throwable -> L95
            java.lang.String r10 = r11.getAbsolutePath()     // Catch: java.lang.Throwable -> L95
            r4.append(r10)     // Catch: java.lang.Throwable -> L95
            java.lang.String r10 = "]"
            r4.append(r10)     // Catch: java.lang.Throwable -> L95
            java.lang.String r10 = r4.toString()     // Catch: java.lang.Throwable -> L95
            r0.<init>(r10, r1)     // Catch: java.lang.Throwable -> L95
            throw r0     // Catch: java.lang.Throwable -> L95
        L95:
            r10 = move-exception
        L96:
            if (r2 == 0) goto L9b
            r2.close()
        L9b:
            if (r3 == 0) goto La0
            r3.close()
        La0:
            throw r10
        La1:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.android.tlog.uploader.TLogFileUtils.copyFile(java.io.File, java.io.File):java.io.File");
    }
}
