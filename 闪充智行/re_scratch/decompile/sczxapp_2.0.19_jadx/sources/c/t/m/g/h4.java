package c.t.m.g;

import io.dcloud.common.util.Md5Utils;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class h4 {
    public static String a(String str) {
        try {
            return c(b(str));
        } catch (NoSuchAlgorithmException unused) {
            return "";
        }
    }

    public static String b(String str) throws NoSuchAlgorithmException {
        return y8.b(MessageDigest.getInstance(Md5Utils.ALGORITHM).digest(str.getBytes())).toLowerCase();
    }

    public static String c(String str) throws NoSuchAlgorithmException {
        return y8.b(MessageDigest.getInstance("SHA-256").digest(str.getBytes())).toLowerCase();
    }
}
