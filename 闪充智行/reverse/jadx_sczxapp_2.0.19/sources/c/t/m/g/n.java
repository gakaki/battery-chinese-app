package c.t.m.g;

import android.util.Base64;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class n {
    public static final byte[] a = new byte[0];

    public static byte[] a(String str) {
        try {
            return a(str.getBytes("UTF-8"), 4);
        } catch (Throwable th) {
            u4.b("SosoLocUtils", th.toString());
            return a;
        }
    }

    public static byte[] a(byte[] bArr, int i) {
        byte[] bArrA = y3.a(bArr);
        String strA = f4.a("fc_base");
        if (b5.a(strA)) {
            u4.b("SosoLocUtils", "get pwd empty.");
        }
        if (i != 1 && i != 2) {
            if (i != 3) {
                if (i == 4) {
                    byte[] bArrA2 = f4.a(bArrA, strA);
                    if (!b5.a(bArrA2)) {
                        byte[] bArrEncode = Base64.encode(bArrA2, 2);
                        if (!b5.a(bArrEncode)) {
                            return bArrEncode;
                        }
                    }
                    return a;
                }
                return a;
            }
            bArrA = f4.a(bArrA, strA);
        }
        if (b5.a(bArrA)) {
            u4.b("SosoLocUtils", "encrypt failed");
            return a;
        }
        byte[] bArr2 = new byte[bArrA.length + 2];
        System.arraycopy(a(bArrA.length), 0, bArr2, 0, 2);
        System.arraycopy(bArrA, 0, bArr2, 2, bArrA.length);
        return bArr2;
    }

    public static byte[] a(int i) {
        byte[] bArr = new byte[2];
        for (int i2 = 0; i2 < 2; i2++) {
            bArr[i2] = Integer.valueOf(i & 255).byteValue();
            i >>= 8;
        }
        return bArr;
    }
}
