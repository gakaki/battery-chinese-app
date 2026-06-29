package com.amap.api.col.p1093sl;

import com.taobao.weex.p023el.parse.Operators;
import java.security.SecureRandom;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jq */
/* JADX INFO: compiled from: SecurityUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0752jq {

    /* JADX INFO: renamed from: a */
    private static byte[] f1852a;

    /* JADX INFO: renamed from: b */
    private static String[] f1853b = {"kp6SsA", "cHE4dQ", "JKekrA", "XBxOHQ", "CSnpKw", "VwcThw", "wkp6Sg", "1cHE4Q"};

    /* JADX INFO: renamed from: c */
    private static int[] f1854c = null;

    /* JADX INFO: renamed from: a */
    private static int m2838a(int i, int i2) {
        int i3 = 0;
        for (int i4 = 0; i4 < i2; i4++) {
            i3 = (i3 >> 1) | Integer.MIN_VALUE;
        }
        return (i << i2) | ((i & i3) >>> (32 - i2));
    }

    /* JADX INFO: renamed from: b */
    private static int m2844b(int i) {
        int i2 = 1;
        for (int i3 = 0; i3 < 15; i3++) {
            i2 = (i2 << 2) | 1;
        }
        return ((i & i2) << 1) | (((i2 << 1) & i) >>> 1);
    }

    /* JADX INFO: renamed from: b */
    private static int[] m2846b() {
        int[] iArr = f1854c;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[8];
        int i = 0;
        while (true) {
            String[] strArr = f1853b;
            if (i >= strArr.length) {
                return iArr2;
            }
            byte[] bArrM2569b = C0721im.m2569b(strArr[i]);
            iArr2[i] = ((bArrM2569b[0] & 255) << 24) | (bArrM2569b[3] & 255) | ((bArrM2569b[2] & 255) << 8) | ((bArrM2569b[1] & 255) << 16);
            i++;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2841a(String str) {
        return C0724ip.m2591b(str);
    }

    /* JADX INFO: renamed from: a */
    public static String m2839a() {
        SecureRandom secureRandom = new SecureRandom();
        try {
            KeyGenerator keyGenerator = KeyGenerator.getInstance(C0729iu.m2670c("EQUVT"));
            keyGenerator.init(128, secureRandom);
            return C0747jl.m2819a(keyGenerator.generateKey().getEncoded());
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m2845b(String str) {
        try {
            return C0747jl.m2819a(m2843a(str.getBytes("UTF-8")));
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m2843a(byte[] bArr) {
        try {
            if (f1852a == null) {
                f1852a = C0729iu.m2670c("YAAAAAAAAAAAAAAAAAAAAAA").getBytes();
            }
            IvParameterSpec ivParameterSpec = new IvParameterSpec(f1852a);
            SecretKeySpec secretKeySpec = new SecretKeySpec(m2842a(m2846b()).getBytes("UTF-8"), C0729iu.m2670c("EQUVT"));
            Cipher cipher = Cipher.getInstance(C0729iu.m2670c("CQUVTL0NCQy9QS0NTNVBhZGRpbmc"));
            cipher.init(1, secretKeySpec, ivParameterSpec);
            return cipher.doFinal(bArr);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2842a(int[] iArr) {
        StringBuilder sb = new StringBuilder();
        if (iArr != null) {
            for (int i = 0; i < iArr.length; i++) {
                sb.append(m2840a(m2838a(m2844b(iArr[i]), i)));
            }
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: a */
    private static String m2840a(int i) {
        char[] cArr = new char[4];
        for (int i2 = 0; i2 < 4; i2++) {
            char c = (char) ((i >>> (i2 * 8)) & 255);
            cArr[3 - i2] = c;
            String str = Operators.SPACE_STR;
            for (int i3 = 0; i3 < 32; i3++) {
                str = str + (((Integer.MIN_VALUE >>> i3) & c) >>> (31 - i3));
            }
        }
        return new String(cArr);
    }
}
