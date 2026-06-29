package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.Md5Utils;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.UUID;

/* JADX INFO: renamed from: com.amap.api.col.3sl.iy */
/* JADX INFO: compiled from: AAIDKeyFactorUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0733iy {
    /* JADX INFO: renamed from: a */
    public static String m2712a(Context context) {
        try {
            String strM2683a = C0730iv.m2683a(context);
            try {
                if (!TextUtils.isEmpty(strM2683a)) {
                    return strM2683a;
                }
                strM2683a = UUID.randomUUID().toString();
                C0730iv.m2685a(context, strM2683a);
                return strM2683a;
            } catch (Throwable unused) {
                return strM2683a;
            }
        } catch (Throwable unused2) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2711a() {
        String str;
        str = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader("/proc/sys/kernel/random/boot_id"));
            String line = bufferedReader.readLine();
            str = line != null ? line : "";
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return str;
    }

    /* JADX INFO: renamed from: b */
    public static String m2715b() {
        String strValueOf = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("stat -c %z /data/app").getInputStream()));
            String line = bufferedReader.readLine();
            if (line != null) {
                String[] strArrSplit = line.split("\\.");
                Date dateM2713a = m2713a(strArrSplit[0]);
                String str = strArrSplit[1];
                String strTrim = str != null ? str.split("\\+")[0].trim() : "";
                if (!TextUtils.isEmpty(strTrim)) {
                    strValueOf = (dateM2713a.getTime() / 1000) + Operators.DOT_STR + m2717c(strTrim);
                } else {
                    strValueOf = String.valueOf(dateM2713a.getTime() / 1000);
                }
            }
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return strValueOf;
    }

    /* JADX INFO: renamed from: c */
    public static String m2718c() {
        String strValueOf = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("stat -c %z /data/").getInputStream()));
            String line = bufferedReader.readLine();
            if (line != null) {
                String[] strArrSplit = line.split("\\.");
                Date dateM2713a = m2713a(strArrSplit[0]);
                String str = strArrSplit[1];
                String strTrim = str != null ? str.split("\\+")[0].trim() : "";
                if (!TextUtils.isEmpty(strTrim)) {
                    strValueOf = (dateM2713a.getTime() / 1000) + Operators.DOT_STR + m2717c(strTrim);
                } else {
                    strValueOf = String.valueOf(dateM2713a.getTime() / 1000);
                }
            }
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return strValueOf;
    }

    /* JADX INFO: renamed from: d */
    public static String m2719d() {
        String strValueOf = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("stat -c %x /data/data").getInputStream()));
            String line = bufferedReader.readLine();
            if (line != null) {
                String[] strArrSplit = line.split("\\.");
                Date dateM2713a = m2713a(strArrSplit[0]);
                String str = strArrSplit[1];
                String strTrim = str != null ? str.split("\\+")[0].trim() : "";
                if (!TextUtils.isEmpty(strTrim)) {
                    strValueOf = (dateM2713a.getTime() / 1000) + Operators.DOT_STR + m2717c(strTrim);
                } else {
                    strValueOf = String.valueOf(dateM2713a.getTime() / 1000);
                }
            }
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return strValueOf;
    }

    /* JADX INFO: renamed from: e */
    public static String m2720e() {
        String strValueOf = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("stat -c %x /data/app").getInputStream()));
            String line = bufferedReader.readLine();
            if (line != null) {
                String[] strArrSplit = line.split("\\.");
                Date dateM2713a = m2713a(strArrSplit[0]);
                String str = strArrSplit[1];
                String strTrim = str != null ? str.split("\\+")[0].trim() : "";
                if (!TextUtils.isEmpty(strTrim)) {
                    strValueOf = (dateM2713a.getTime() / 1000) + Operators.DOT_STR + m2717c(strTrim);
                } else {
                    strValueOf = String.valueOf(dateM2713a.getTime() / 1000);
                }
            }
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return strValueOf;
    }

    /* JADX INFO: renamed from: f */
    public static String m2721f() {
        String str;
        str = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("stat -c %i /data/data").getInputStream()));
            String line = bufferedReader.readLine();
            str = line != null ? line : "";
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return str;
    }

    /* JADX INFO: renamed from: g */
    public static String m2722g() {
        String str;
        str = "";
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("stat -c %i /data/app").getInputStream()));
            String line = bufferedReader.readLine();
            str = line != null ? line : "";
            bufferedReader.close();
        } catch (Throwable unused) {
        }
        return str;
    }

    /* JADX INFO: renamed from: a */
    private static Date m2713a(String str) {
        try {
            return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").parse(str);
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: h */
    public static String m2723h() {
        try {
            Method declaredMethod = Build.class.getDeclaredMethod("getString", String.class);
            declaredMethod.setAccessible(true);
            String string = declaredMethod.invoke(null, "net.hostname").toString();
            return (string == null || string.equalsIgnoreCase("")) ? string : m2716b(string);
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m2716b(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(Md5Utils.ALGORITHM);
            messageDigest.update(str.getBytes());
            byte[] bArrDigest = messageDigest.digest();
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b : bArrDigest) {
                stringBuffer.append(Integer.toHexString(b & 255));
            }
            return stringBuffer.toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: c */
    private static int m2717c(String str) {
        try {
            if (TextUtils.isEmpty(str)) {
                return 0;
            }
            return Integer.parseInt(str);
        } catch (Throwable unused) {
            return 0;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2714a(byte[] bArr, byte[] bArr2) {
        if (bArr != null && bArr.length != 0 && bArr2 != null && bArr2.length != 0) {
            for (int i = 0; i < bArr.length; i++) {
                bArr[i] = (byte) ((bArr[i] ^ bArr2[i % bArr2.length]) ^ (i & 255));
            }
        }
        return bArr;
    }
}
