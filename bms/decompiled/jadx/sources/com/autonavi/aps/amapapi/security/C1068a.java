package com.autonavi.aps.amapapi.security;

import com.amap.api.col.p1093sl.C0724ip;
import com.amap.api.col.p1093sl.C0729iu;
import com.amap.api.col.p1093sl.C0869nz;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.util.Md5Utils;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.spec.X509EncodedKeySpec;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.security.a */
/* JADX INFO: compiled from: Encrypt.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1068a {

    /* JADX INFO: renamed from: a */
    private static final char[] f4215a = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    /* JADX INFO: renamed from: b */
    private static final byte[] f4216b = {61, 61, 81, 65, 65, 69, 119, 65, 67, 48, 74, 80, 115, 116, 54, 75, 104, 76, 122, 97, 88, 99, 53, 71, 49, 122, 68, 70, 79, 104, 113, 113, 65, 97, 76, 54, 65, 66, 87, 53, 103, 85, 84, 113, 71, 68, 69, 76, 80, 82, 106, 51, 66, 75, 75, 69, 98, 55, 84, 108, 115, 122, 51, 106, 76, 55, 88, 122, 70, 121, 73, 75, 52, 50, 43, 101, 70, 121, 56, 105, 115, 105, 89, 120, 117, 112, 53, 48, 76, 81, 70, 86, 108, 110, 73, 65, 66, 74, 65, 83, 119, 65, 119, 83, 68, 65, 81, 66, 66, 69, 81, 65, 78, 99, 118, 104, 73, 90, 111, 75, 74, 89, 81, 68, 119, 119, 70, 77};

    /* JADX INFO: renamed from: c */
    private static final byte[] f4217c;

    /* JADX INFO: renamed from: d */
    private static final IvParameterSpec f4218d;

    static {
        byte[] bArr = {0, 1, 1, 2, 3, 5, 8, 13, 8, 7, 6, 5, 4, 3, 2, 1};
        f4217c = bArr;
        f4218d = new IvParameterSpec(bArr);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m4466a(byte[] bArr) throws Exception {
        PublicKey publicKeyGeneratePublic = KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(C0869nz.m3596a(new StringBuilder(new String(f4216b)).reverse().toString().getBytes())));
        Cipher cipher = Cipher.getInstance(C0729iu.m2670c("WUlNBL0VDQi9PQUVQV0lUSFNIQS0xQU5ETUdGMVBBRERJTkc"));
        cipher.init(1, publicKeyGeneratePublic);
        return cipher.doFinal(bArr);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m4467a(byte[] bArr, String str) {
        try {
            SecretKeySpec secretKeySpecM4468b = m4468b(str);
            IvParameterSpec ivParameterSpec = new IvParameterSpec(m4465a());
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(1, secretKeySpecM4468b, ivParameterSpec);
            return cipher.doFinal(bArr);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Encrypt", "aesEncrypt");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m4470b(byte[] bArr, String str) {
        try {
            SecretKeySpec secretKeySpecM4468b = m4468b(str);
            IvParameterSpec ivParameterSpec = new IvParameterSpec(m4465a());
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(2, secretKeySpecM4468b, ivParameterSpec);
            return cipher.doFinal(bArr);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Encrypt", "aesDecrypt");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static SecretKeySpec m4468b(String str) {
        byte[] bytes;
        if (str == null) {
            str = "";
        }
        StringBuffer stringBuffer = new StringBuffer(16);
        stringBuffer.append(str);
        while (stringBuffer.length() < 16) {
            stringBuffer.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        }
        if (stringBuffer.length() > 16) {
            stringBuffer.setLength(16);
        }
        try {
            bytes = stringBuffer.toString().getBytes("UTF-8");
        } catch (Throwable th) {
            C1079b.m4607a(th, "Encrypt", "createKey");
            bytes = null;
        }
        return new SecretKeySpec(bytes, "AES");
    }

    /* JADX INFO: renamed from: a */
    public static String m4463a(String str) {
        if (str != null) {
            try {
                if (str.length() != 0) {
                    return m4464a(Md5Utils.ALGORITHM, m4464a("SHA1", str) + str);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "Encrypt", "generatorKey");
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static String m4464a(String str, String str2) {
        if (str2 == null) {
            return null;
        }
        try {
            return m4471c(C0724ip.m2590a(str2.getBytes("UTF-8"), str));
        } catch (Throwable th) {
            C1079b.m4607a(th, "Encrypt", "encode");
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    private static String m4471c(byte[] bArr) {
        int length = bArr.length;
        StringBuilder sb = new StringBuilder(length * 2);
        for (int i = 0; i < length; i++) {
            char[] cArr = f4215a;
            sb.append(cArr[(bArr[i] >> 4) & 15]);
            sb.append(cArr[bArr[i] & 15]);
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m4465a() {
        return C0729iu.m2671c();
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m4469b(byte[] bArr) {
        try {
            byte[] bArr2 = new byte[16];
            byte[] bArr3 = new byte[bArr.length - 16];
            System.arraycopy(bArr, 0, bArr2, 0, 16);
            System.arraycopy(bArr, 16, bArr3, 0, bArr.length - 16);
            SecretKeySpec secretKeySpec = new SecretKeySpec(bArr2, "AES");
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(2, secretKeySpec, new IvParameterSpec(C0729iu.m2671c()));
            return cipher.doFinal(bArr3);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Encrypt", "decryptRsponse length = ".concat(String.valueOf(bArr != null ? bArr.length : 0)));
            return null;
        }
    }
}
