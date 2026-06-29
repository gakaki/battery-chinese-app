package io.dcloud.p058h.p066c.p070c.p072b.p075d;

import android.text.TextUtils;
import android.util.Base64;
import java.nio.charset.StandardCharsets;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.g */
/* JADX INFO: loaded from: classes.dex */
public class C2504g {
    /* JADX INFO: renamed from: a */
    public static byte[] m6815a(String str) {
        byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
        for (int i = 0; i < bytes.length; i++) {
            bytes[i] = (byte) (bytes[i] ^ 8);
        }
        return bytes;
    }

    /* JADX INFO: renamed from: b */
    public static String m6816b(String str) {
        return m6814a(m6820f(str));
    }

    /* JADX INFO: renamed from: c */
    public static String m6817c(String str) {
        return TextUtils.isEmpty(str) ? str : m6814a(Base64.decode(str, 2));
    }

    /* JADX INFO: renamed from: d */
    public static String m6818d(String str) {
        try {
            byte[] bytes = str.getBytes("GBK");
            for (int i = 0; i < bytes.length; i++) {
                bytes[i] = (byte) (bytes[i] ^ 8);
            }
            return new String(bytes, "GBK");
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: e */
    public static String m6819e(String str) {
        return TextUtils.isEmpty(str) ? str : Base64.encodeToString(m6815a(str), 2);
    }

    /* JADX INFO: renamed from: f */
    public static byte[] m6820f(String str) {
        if (str == null || str.length() < 2) {
            return new byte[0];
        }
        String lowerCase = str.toLowerCase();
        int length = lowerCase.length() / 2;
        byte[] bArr = new byte[length];
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            bArr[i] = (byte) (Integer.parseInt(lowerCase.substring(i2, i2 + 2), 16) & 255);
        }
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static String m6814a(byte[] bArr) {
        for (int i = 0; i < bArr.length; i++) {
            bArr[i] = (byte) (bArr[i] ^ 8);
        }
        return new String(bArr, StandardCharsets.UTF_8);
    }
}
