package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import io.dcloud.common.util.Md5Utils;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ip */
/* JADX INFO: compiled from: MD5.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0724ip {
    /* JADX INFO: renamed from: a */
    public static String m2588a(String str) {
        FileInputStream fileInputStream;
        try {
            if (TextUtils.isEmpty(str)) {
                return null;
            }
            File file = new File(str);
            if (file.isFile() && file.exists()) {
                byte[] bArr = new byte[2048];
                MessageDigest messageDigest = MessageDigest.getInstance(C0729iu.m2670c("ETUQ1"));
                fileInputStream = new FileInputStream(file);
                while (true) {
                    try {
                        int i = fileInputStream.read(bArr);
                        if (i == -1) {
                            break;
                        }
                        messageDigest.update(bArr, 0, i);
                    } catch (Throwable th) {
                        th = th;
                    }
                }
                String strM2676e = C0729iu.m2676e(messageDigest.digest());
                try {
                    fileInputStream.close();
                } catch (IOException e) {
                    C0756ju.m2870a(e, Md5Utils.ALGORITHM, "gfm");
                }
                return strM2676e;
            }
            return null;
        } catch (Throwable th2) {
            th = th2;
            fileInputStream = null;
        }
        try {
            C0756ju.m2870a(th, Md5Utils.ALGORITHM, "gfm");
            return null;
        } finally {
            if (fileInputStream != null) {
                try {
                    fileInputStream.close();
                } catch (IOException e2) {
                    C0756ju.m2870a(e2, Md5Utils.ALGORITHM, "gfm");
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m2591b(String str) {
        if (str == null) {
            return null;
        }
        return C0729iu.m2676e(m2593d(str));
    }

    /* JADX INFO: renamed from: c */
    public static String m2592c(String str) {
        return C0729iu.m2679f(m2594e(str));
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2590a(byte[] bArr, String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(str);
            messageDigest.update(bArr);
            return messageDigest.digest();
        } catch (Throwable th) {
            C0756ju.m2870a(th, Md5Utils.ALGORITHM, "gmb");
            return null;
        }
    }

    /* JADX INFO: renamed from: d */
    private static byte[] m2593d(String str) {
        try {
            return m2595f(str);
        } catch (Throwable th) {
            C0756ju.m2870a(th, Md5Utils.ALGORITHM, "gmb");
            return new byte[0];
        }
    }

    /* JADX INFO: renamed from: e */
    private static byte[] m2594e(String str) {
        try {
            return m2595f(str);
        } catch (Throwable th) {
            th.printStackTrace();
            return new byte[0];
        }
    }

    /* JADX INFO: renamed from: f */
    private static byte[] m2595f(String str) throws NoSuchAlgorithmException, UnsupportedEncodingException {
        if (str == null) {
            return null;
        }
        MessageDigest messageDigest = MessageDigest.getInstance(C0729iu.m2670c("ETUQ1"));
        messageDigest.update(C0729iu.m2664a(str));
        return messageDigest.digest();
    }

    /* JADX INFO: renamed from: a */
    public static String m2589a(byte[] bArr) {
        return C0729iu.m2676e(m2590a(bArr, C0729iu.m2670c("ETUQ1")));
    }
}
