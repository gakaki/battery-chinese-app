package com.g.gysdk.a;

import android.util.Base64;

/* JADX INFO: loaded from: classes.dex */
public class g {
    public static String a(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        return new String(c(Base64.decode(bArr, 2)));
    }

    public static byte[] a(String str) {
        if (str == null) {
            return null;
        }
        return Base64.encode(b(str.getBytes()), 2);
    }

    private static byte[] b(byte[] bArr) {
        if (bArr != null && bArr.length != 0) {
            int length = bArr.length;
            byte b = 23;
            for (int i = 0; i < length; i++) {
                b = (byte) (b ^ bArr[i]);
                bArr[i] = b;
            }
        }
        return bArr;
    }

    private static byte[] c(byte[] bArr) {
        if (bArr != null && bArr.length != 0) {
            for (int length = bArr.length - 1; length > 0; length--) {
                bArr[length] = (byte) (bArr[length] ^ bArr[length - 1]);
            }
            bArr[0] = (byte) (bArr[0] ^ 23);
        }
        return bArr;
    }
}
