package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.taobao.weex.performance.WXInstanceApm;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.security.MessageDigest;
import java.util.Locale;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ih */
/* JADX INFO: compiled from: AppInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0716ih {

    /* JADX INFO: renamed from: a */
    static String f1463a = null;

    /* JADX INFO: renamed from: b */
    static boolean f1464b = false;

    /* JADX INFO: renamed from: c */
    private static String f1465c = "";

    /* JADX INFO: renamed from: d */
    private static String f1466d = "";

    /* JADX INFO: renamed from: e */
    private static String f1467e = "";

    /* JADX INFO: renamed from: f */
    private static String f1468f = "";

    /* JADX INFO: renamed from: a */
    public static void m2407a(String str) {
        f1466d = str;
    }

    /* JADX INFO: renamed from: c */
    private static boolean m2412c(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        str.toCharArray();
        for (char c : str.toCharArray()) {
            if (('A' > c || c > 'z') && (('0' > c || c > ':') && c != '.')) {
                try {
                    C0759jx.m2893b(C0729iu.m2651a(), str, "errorPackage");
                } catch (Throwable unused) {
                }
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    static boolean m2408a() {
        if (f1464b) {
            return true;
        }
        if (m2412c(f1463a)) {
            f1464b = true;
            return true;
        }
        if (!TextUtils.isEmpty(f1463a)) {
            f1464b = false;
            f1463a = null;
            return false;
        }
        if (m2412c(f1466d)) {
            f1464b = true;
            return true;
        }
        if (!TextUtils.isEmpty(f1466d)) {
            f1464b = false;
            f1466d = null;
            return false;
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    public static String m2405a(Context context) {
        try {
            return m2417h(context);
        } catch (Throwable th) {
            th.printStackTrace();
            return f1468f;
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m2409b(Context context) {
        try {
        } catch (Throwable th) {
            C0756ju.m2870a(th, "AI", "gAN");
        }
        if (!"".equals(f1465c)) {
            return f1465c;
        }
        PackageManager packageManager = context.getPackageManager();
        f1465c = (String) packageManager.getApplicationLabel(packageManager.getApplicationInfo(context.getPackageName(), 0));
        return f1465c;
    }

    /* JADX INFO: renamed from: c */
    public static String m2411c(Context context) {
        String str;
        try {
            str = f1466d;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "AI", "gpck");
        }
        if (str != null && !"".equals(str)) {
            return f1466d;
        }
        String packageName = context.getPackageName();
        f1466d = packageName;
        if (!m2412c(packageName)) {
            f1466d = context.getPackageName();
        }
        return f1466d;
    }

    /* JADX INFO: renamed from: d */
    public static String m2413d(Context context) {
        try {
        } catch (Throwable th) {
            C0756ju.m2870a(th, "AI", "gAV");
        }
        if (!"".equals(f1467e)) {
            return f1467e;
        }
        f1467e = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        String str = f1467e;
        return str == null ? "" : str;
    }

    /* JADX INFO: renamed from: e */
    public static String m2414e(Context context) {
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 64);
            byte[] bArrDigest = MessageDigest.getInstance(C0729iu.m2670c("IU0hBMQ")).digest(packageInfo.signatures[0].toByteArray());
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b : bArrDigest) {
                String upperCase = Integer.toHexString(b & 255).toUpperCase(Locale.US);
                if (upperCase.length() == 1) {
                    stringBuffer.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                }
                stringBuffer.append(upperCase);
                stringBuffer.append(":");
            }
            String strM2411c = packageInfo.packageName;
            if (m2412c(strM2411c)) {
                strM2411c = packageInfo.packageName;
            }
            if (!TextUtils.isEmpty(f1466d)) {
                strM2411c = m2411c(context);
            }
            stringBuffer.append(strM2411c);
            String string = stringBuffer.toString();
            f1463a = string;
            return string;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "AI", "gsp");
            return f1463a;
        }
    }

    /* JADX INFO: renamed from: b */
    static void m2410b(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        f1468f = str;
    }

    /* JADX INFO: renamed from: a */
    static void m2406a(final Context context, final String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        f1468f = str;
        if (context != null) {
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.ih.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    FileOutputStream fileOutputStream = null;
                    try {
                        File file = new File(C0757jv.m2883c(context, "k.store"));
                        if (!file.getParentFile().exists()) {
                            file.getParentFile().mkdirs();
                        }
                        FileOutputStream fileOutputStream2 = new FileOutputStream(file);
                        try {
                            fileOutputStream2.write(C0729iu.m2664a(str));
                            try {
                                fileOutputStream2.close();
                            } catch (Throwable th) {
                                th.printStackTrace();
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            fileOutputStream = fileOutputStream2;
                            try {
                                C0756ju.m2870a(th, "AI", "stf");
                                if (fileOutputStream != null) {
                                    try {
                                        fileOutputStream.close();
                                    } catch (Throwable th3) {
                                        th3.printStackTrace();
                                    }
                                }
                            } catch (Throwable th4) {
                                if (fileOutputStream != null) {
                                    try {
                                        fileOutputStream.close();
                                    } catch (Throwable th5) {
                                        th5.printStackTrace();
                                    }
                                }
                                throw th4;
                            }
                        }
                    } catch (Throwable th6) {
                        th = th6;
                    }
                }
            });
        }
    }

    /* JADX INFO: renamed from: f */
    public static String m2415f(Context context) {
        try {
            C0717ii.m2424a(context);
        } catch (Throwable unused) {
        }
        try {
            return m2417h(context);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "AI", "gKy");
            return f1468f;
        }
    }

    /* JADX INFO: renamed from: g */
    private static String m2416g(Context context) {
        FileInputStream fileInputStream;
        Throwable th;
        File file = new File(C0757jv.m2883c(context, "k.store"));
        if (!file.exists()) {
            return "";
        }
        try {
            fileInputStream = new FileInputStream(file);
            try {
                byte[] bArr = new byte[fileInputStream.available()];
                fileInputStream.read(bArr);
                String strM2657a = C0729iu.m2657a(bArr);
                String str = strM2657a.length() == 32 ? strM2657a : "";
                try {
                    fileInputStream.close();
                } catch (Throwable th2) {
                    th2.printStackTrace();
                }
                return str;
            } catch (Throwable th3) {
                th = th3;
                try {
                    C0756ju.m2870a(th, "AI", "gKe");
                    try {
                        if (file.exists()) {
                            file.delete();
                        }
                    } catch (Throwable th4) {
                        th4.printStackTrace();
                    }
                    return "";
                } finally {
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th5) {
                            th5.printStackTrace();
                        }
                    }
                }
            }
        } catch (Throwable th6) {
            fileInputStream = null;
            th = th6;
        }
    }

    /* JADX INFO: renamed from: h */
    private static String m2417h(Context context) throws PackageManager.NameNotFoundException {
        String str = f1468f;
        if (str == null || str.equals("")) {
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128);
            if (applicationInfo == null || applicationInfo.metaData == null) {
                return f1468f;
            }
            String string = applicationInfo.metaData.getString("com.amap.api.v2.apikey");
            f1468f = string;
            if (string == null) {
                f1468f = m2416g(context);
            }
        }
        return f1468f;
    }
}
