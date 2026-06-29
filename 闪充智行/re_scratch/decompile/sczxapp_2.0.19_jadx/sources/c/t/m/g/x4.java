package c.t.m.g;

import java.security.MessageDigest;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class x4 {
    public static String a(String str, String str2) {
        byte[] bytes;
        try {
            bytes = str.getBytes("UTF-8");
        } catch (Throwable unused) {
            bytes = null;
        }
        return a(bytes, str2);
    }

    public static String a(byte[] bArr, String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(str);
            messageDigest.update(bArr);
            return v3.a(messageDigest.digest(), "");
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a("MessageDigestUtil", "getMessageDigest[" + str + "] error.", th);
            }
            return "";
        }
    }
}
