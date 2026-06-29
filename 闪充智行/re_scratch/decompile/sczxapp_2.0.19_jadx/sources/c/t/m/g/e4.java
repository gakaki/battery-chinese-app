package c.t.m.g;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Cipher;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e4 {
    public static Cipher a(byte[] bArr, byte[] bArr2, int i) throws NoSuchPaddingException, NoSuchAlgorithmException, InvalidKeyException, InvalidAlgorithmParameterException {
        SecretKeySpec secretKeySpec = new SecretKeySpec(bArr, "AES");
        Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
        cipher.init(i, secretKeySpec, new IvParameterSpec(bArr2));
        return cipher;
    }

    public static byte[] b(byte[] bArr, byte[] bArr2, byte[] bArr3) {
        return b(bArr, 0, bArr.length, bArr2, bArr3);
    }

    public static byte[] b(byte[] bArr, int i, int i2, byte[] bArr2, byte[] bArr3) {
        return a(bArr, i, i2, bArr2, bArr3, 1);
    }

    public static byte[] b(byte[] bArr) {
        return b(bArr, 0, bArr.length);
    }

    public static byte[] b(byte[] bArr, int i, int i2) {
        try {
            byte[] bArrA = i4.a(16);
            byte[] bArrA2 = a(bArr, i, i2, bArrA, bArrA, 1);
            if (b5.a(bArrA2)) {
                return bArrA2;
            }
            byte[] bArr2 = new byte[bArrA.length + bArrA2.length];
            System.arraycopy(bArrA, 0, bArr2, 0, bArrA.length);
            System.arraycopy(bArrA2, 0, bArr2, bArrA.length, bArrA2.length);
            return bArr2;
        } catch (Throwable th) {
            u4.a("Encrypt2Util", "encrypt error.", th);
            return r3.a;
        }
    }

    public static byte[] a(byte[] bArr, int i, int i2, byte[] bArr2, byte[] bArr3, int i3) {
        if (i3 != 1 && i3 != 2) {
            throw new IllegalArgumentException("wrong mode.");
        }
        if (bArr != null && bArr.length != 0 && i >= 0 && i2 > 0) {
            try {
                Cipher cipherA = a(bArr2, bArr3, i3);
                if (cipherA == null) {
                    return r3.a;
                }
                return cipherA.doFinal(bArr, i, i2);
            } catch (Throwable th) {
                u4.a("Encrypt2Util", "en-de crypt error.", th);
                return r3.a;
            }
        }
        return r3.a;
    }

    public static String b(String str) {
        try {
            return s3.a(b(str.getBytes("UTF-8")));
        } catch (Throwable th) {
            u4.a("Encrypt2Util", "enc aes base64 error.", th);
            return "";
        }
    }

    public static byte[] a(byte[] bArr, byte[] bArr2, byte[] bArr3) {
        return a(bArr, 0, bArr.length, bArr2, bArr3);
    }

    public static byte[] a(byte[] bArr, int i, int i2, byte[] bArr2, byte[] bArr3) {
        return a(bArr, i, i2, bArr2, bArr3, 2);
    }

    public static byte[] a(byte[] bArr) {
        return a(bArr, 0, bArr.length);
    }

    public static byte[] a(byte[] bArr, int i, int i2) {
        byte[] bArr2 = new byte[16];
        System.arraycopy(bArr, 0, bArr2, 0, 16);
        return a(bArr, i + 16, i2 - 16, bArr2, bArr2, 2);
    }

    public static String a(String str) {
        try {
            return new String(a(s3.a(str)), "UTF-8");
        } catch (Throwable th) {
            u4.a("Encrypt2Util", "dec aes base64 error.", th);
            return "";
        }
    }
}
