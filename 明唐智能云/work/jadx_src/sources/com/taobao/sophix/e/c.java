package com.taobao.sophix.e;

import android.text.TextUtils;
import com.umeng.analytics.pro.bz;
import java.io.BufferedInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class c {
    private static final char[] a = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    public static String a(String str, String str2) {
        try {
            return a(str.getBytes("utf-8"), str2);
        } catch (Exception unused) {
            return null;
        }
    }

    public static String a(byte[] bArr, String str) {
        if (bArr != null && !TextUtils.isEmpty(str)) {
            try {
                Mac mac = Mac.getInstance("HmacSHA1");
                mac.init(new SecretKeySpec(str.getBytes("utf-8"), "HmacSHA1"));
                char[] cArrA = a(mac.doFinal(bArr));
                if (cArrA != null) {
                    return new String(cArrA);
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v2, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r2v1, types: [boolean] */
    public static String a(File file, String str) throws Throwable {
        BufferedInputStream bufferedInputStream;
        Mac mac;
        byte[] bArr;
        ?? r1 = 0;
        if (file != null && file.exists()) {
            ?? IsEmpty = TextUtils.isEmpty(str);
            try {
                if (IsEmpty == 0) {
                    try {
                        bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
                        try {
                            mac = Mac.getInstance("HmacSHA1");
                            mac.init(new SecretKeySpec(str.getBytes("utf-8"), "HmacSHA1"));
                            bArr = new byte[8192];
                        } catch (Exception e) {
                            e = e;
                            e.printStackTrace();
                        }
                    } catch (Exception e2) {
                        e = e2;
                        bufferedInputStream = null;
                    } catch (Throwable th) {
                        th = th;
                        b.a((Closeable) r1);
                        throw th;
                    }
                    while (true) {
                        int i = bufferedInputStream.read(bArr);
                        if (i <= -1) {
                            break;
                        }
                        mac.update(bArr, 0, i);
                        b.a(bufferedInputStream);
                        return null;
                    }
                    char[] cArrA = a(mac.doFinal());
                    if (cArrA != null && cArrA.length > 0) {
                        String str2 = new String(cArrA);
                        b.a(bufferedInputStream);
                        return str2;
                    }
                    b.a(bufferedInputStream);
                    return null;
                }
            } catch (Throwable th2) {
                th = th2;
                r1 = IsEmpty;
            }
        }
        return null;
    }

    private static char[] a(byte[] bArr) {
        int length = bArr.length;
        char[] cArr = new char[length << 1];
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            int i3 = i + 1;
            char[] cArr2 = a;
            cArr[i] = cArr2[(bArr[i2] & 240) >>> 4];
            i = i3 + 1;
            cArr[i3] = cArr2[bArr[i2] & bz.m];
        }
        return cArr;
    }
}
