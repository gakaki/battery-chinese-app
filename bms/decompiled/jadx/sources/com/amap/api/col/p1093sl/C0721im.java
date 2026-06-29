package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.KeyGenerator;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: renamed from: com.amap.api.col.3sl.im */
/* JADX INFO: compiled from: Encrypt.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0721im {

    /* JADX INFO: renamed from: a */
    private static final char[] f1628a = {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'};

    /* JADX INFO: renamed from: b */
    private static final byte[] f1629b = new byte[128];

    /* JADX INFO: renamed from: a */
    public static byte[] m2564a(byte[] bArr) throws BadPaddingException, InvalidKeySpecException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException, NullPointerException {
        KeyGenerator keyGenerator = KeyGenerator.getInstance(C0729iu.m2670c("EQUVT"));
        if (keyGenerator == null) {
            return null;
        }
        keyGenerator.init(256);
        byte[] encoded = keyGenerator.generateKey().getEncoded();
        PublicKey publicKeyM2673d = C0729iu.m2673d();
        if (publicKeyM2673d == null) {
            return null;
        }
        byte[] bArrM2565a = m2565a(encoded, publicKeyM2673d);
        byte[] bArrM2566a = m2566a(encoded, bArr);
        byte[] bArr2 = new byte[bArrM2565a.length + bArrM2566a.length];
        System.arraycopy(bArrM2565a, 0, bArr2, 0, bArrM2565a.length);
        System.arraycopy(bArrM2566a, 0, bArr2, bArrM2565a.length, bArrM2566a.length);
        return bArr2;
    }

    /* JADX INFO: renamed from: b */
    public static String m2568b(byte[] bArr) {
        try {
            return m2573d(bArr);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "er", "e64");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2563a(String str) {
        return C0729iu.m2657a(m2569b(str));
    }

    /* JADX INFO: renamed from: c */
    public static String m2571c(byte[] bArr) {
        try {
            return m2573d(bArr);
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    static {
        for (int i = 0; i < 128; i++) {
            f1629b[i] = -1;
        }
        for (int i2 = 65; i2 <= 90; i2++) {
            f1629b[i2] = (byte) (i2 - 65);
        }
        for (int i3 = 97; i3 <= 122; i3++) {
            f1629b[i3] = (byte) (i3 - 71);
        }
        for (int i4 = 48; i4 <= 57; i4++) {
            f1629b[i4] = (byte) (i4 + 4);
        }
        byte[] bArr = f1629b;
        bArr[43] = 62;
        bArr[47] = 63;
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m2570b(byte[] bArr, byte[] bArr2, byte[] bArr3) throws BadPaddingException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, InvalidKeyException {
        return m2572c(bArr, bArr2, bArr3);
    }

    /* JADX INFO: renamed from: c */
    private static byte[] m2572c(byte[] bArr, byte[] bArr2, byte[] bArr3) throws BadPaddingException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, InvalidKeyException {
        IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr3);
        SecretKeySpec secretKeySpec = new SecretKeySpec(bArr, C0729iu.m2670c("EQUVT"));
        Cipher cipher = Cipher.getInstance(C0729iu.m2670c("CQUVTL0NCQy9QS0NTNVBhZGRpbmc"));
        try {
            cipher.init(1, secretKeySpec, ivParameterSpec);
        } catch (InvalidAlgorithmParameterException e) {
            e.printStackTrace();
        }
        return cipher.doFinal(bArr2);
    }

    /* JADX INFO: renamed from: a */
    static byte[] m2565a(byte[] bArr, Key key) throws BadPaddingException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, InvalidKeyException {
        Cipher cipher = Cipher.getInstance(C0729iu.m2670c("CUlNBL0VDQi9QS0NTMVBhZGRpbmc"));
        cipher.init(1, key);
        return cipher.doFinal(bArr);
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m2569b(String str) {
        int i;
        byte b;
        int i2;
        byte b2;
        int i3 = 0;
        if (str == null) {
            return new byte[0];
        }
        byte[] bArrM2664a = C0729iu.m2664a(str);
        int length = bArrM2664a.length;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(length);
        while (i3 < length) {
            while (true) {
                i = i3 + 1;
                b = f1629b[bArrM2664a[i3]];
                if (i >= length || b != -1) {
                    break;
                }
                i3 = i;
            }
            if (b == -1) {
                break;
            }
            while (true) {
                i2 = i + 1;
                b2 = f1629b[bArrM2664a[i]];
                if (i2 >= length || b2 != -1) {
                    break;
                }
                i = i2;
            }
            if (b2 == -1) {
                break;
            }
            byteArrayOutputStream.write((b << 2) | ((b2 & 48) >>> 4));
            while (i2 != length) {
                int i4 = i2 + 1;
                byte b3 = bArrM2664a[i2];
                if (b3 == 61) {
                    return byteArrayOutputStream.toByteArray();
                }
                byte b4 = f1629b[b3];
                if (i4 >= length || b4 != -1) {
                    if (b4 == -1) {
                        break;
                    }
                    byteArrayOutputStream.write(((b2 & 15) << 4) | ((b4 & 60) >>> 2));
                    while (i4 != length) {
                        int i5 = i4 + 1;
                        byte b5 = bArrM2664a[i4];
                        if (b5 == 61) {
                            return byteArrayOutputStream.toByteArray();
                        }
                        byte b6 = f1629b[b5];
                        if (i5 < length && b6 == -1) {
                            i4 = i5;
                        } else {
                            if (b6 == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(b6 | ((b4 & 3) << 6));
                            i3 = i5;
                        }
                    }
                    return byteArrayOutputStream.toByteArray();
                }
                i2 = i4;
            }
            return byteArrayOutputStream.toByteArray();
        }
        return byteArrayOutputStream.toByteArray();
    }

    /* JADX INFO: renamed from: d */
    private static String m2573d(byte[] bArr) {
        StringBuffer stringBuffer = new StringBuffer();
        int length = bArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            int i2 = i + 1;
            byte b = bArr[i];
            int i3 = b & 255;
            if (i2 == length) {
                char[] cArr = f1628a;
                stringBuffer.append(cArr[i3 >>> 2]);
                stringBuffer.append(cArr[(b & 3) << 4]);
                stringBuffer.append(Operators.EQUAL2);
                break;
            }
            int i4 = i + 2;
            byte b2 = bArr[i2];
            if (i4 == length) {
                char[] cArr2 = f1628a;
                stringBuffer.append(cArr2[i3 >>> 2]);
                stringBuffer.append(cArr2[((b & 3) << 4) | ((b2 & 240) >>> 4)]);
                stringBuffer.append(cArr2[(b2 & 15) << 2]);
                stringBuffer.append("=");
                break;
            }
            i += 3;
            byte b3 = bArr[i4];
            char[] cArr3 = f1628a;
            stringBuffer.append(cArr3[i3 >>> 2]);
            stringBuffer.append(cArr3[((b & 3) << 4) | ((b2 & 240) >>> 4)]);
            stringBuffer.append(cArr3[((b2 & 15) << 2) | ((b3 & 192) >>> 6)]);
            stringBuffer.append(cArr3[b3 & 63]);
        }
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m2566a(byte[] bArr, byte[] bArr2) {
        try {
            return m2572c(bArr, bArr2, C0729iu.m2671c());
        } catch (Throwable th) {
            C0756ju.m2870a(th, "er", "asEn");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2567a(byte[] bArr, byte[] bArr2, byte[] bArr3) throws Exception {
        IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr3);
        SecretKeySpec secretKeySpec = new SecretKeySpec(bArr, C0729iu.m2670c("EQUVT"));
        Cipher cipher = Cipher.getInstance(C0729iu.m2670c("CQUVTL0NCQy9QS0NTNVBhZGRpbmc"));
        cipher.init(2, secretKeySpec, ivParameterSpec);
        return cipher.doFinal(bArr2);
    }
}
