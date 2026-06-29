package com.alibaba.sdk.android.httpdns;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public class m implements Callable<String[]> {
    private static m a;
    private int d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private long f216d = 0;

    public static m a() {
        if (a == null) {
            a = new m();
        }
        return a;
    }

    public void a(int i) {
        this.d = i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0127 A[Catch: all -> 0x015a, TRY_LEAVE, TryCatch #13 {all -> 0x015a, blocks: (B:60:0x0119, B:62:0x0127, B:63:0x012d, B:66:0x0140), top: B:103:0x0119, inners: #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:68:0x0145 A[Catch: all -> 0x0172, TRY_ENTER, TRY_LEAVE, TryCatch #8 {, blocks: (B:3:0x0001, B:81:0x015d, B:83:0x0162, B:87:0x016a, B:90:0x0171, B:89:0x016e, B:68:0x0145, B:70:0x014a, B:74:0x0152, B:76:0x0156, B:52:0x010c, B:44:0x00fb, B:46:0x0100, B:50:0x0108), top: B:98:0x0001, inners: #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0152 A[Catch: IOException -> 0x014e, all -> 0x0172, TRY_LEAVE, TryCatch #3 {IOException -> 0x014e, blocks: (B:70:0x014a, B:74:0x0152), top: B:94:0x014a }] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x015d A[Catch: all -> 0x0172, TRY_ENTER, TRY_LEAVE, TryCatch #8 {, blocks: (B:3:0x0001, B:81:0x015d, B:83:0x0162, B:87:0x016a, B:90:0x0171, B:89:0x016e, B:68:0x0145, B:70:0x014a, B:74:0x0152, B:76:0x0156, B:52:0x010c, B:44:0x00fb, B:46:0x0100, B:50:0x0108), top: B:98:0x0001, inners: #10 }] */
    /* JADX WARN: Removed duplicated region for block: B:87:0x016a A[Catch: IOException -> 0x0166, all -> 0x0172, TRY_LEAVE, TryCatch #10 {IOException -> 0x0166, blocks: (B:83:0x0162, B:87:0x016a), top: B:99:0x0162, outer: #8 }] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x014a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0162 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r1v14, types: [int] */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r1v7, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v14 */
    /* JADX WARN: Type inference failed for: r3v16 */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v21 */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v4, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r3v5, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r3v9 */
    @Override // java.util.concurrent.Callable
    /* JADX INFO: renamed from: a, reason: collision with other method in class and merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized java.lang.String[] call() {
        /*
            Method dump skipped, instruction units count: 373
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.httpdns.m.call():java.lang.String[]");
    }
}
