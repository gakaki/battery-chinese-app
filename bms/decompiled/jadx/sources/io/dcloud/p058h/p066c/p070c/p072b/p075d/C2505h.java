package io.dcloud.p058h.p066c.p070c.p072b.p075d;

import android.content.Context;
import android.os.Build;
import android.os.Environment;
import android.text.TextUtils;
import android.util.Base64;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.p058h.p059a.p061d.p062b.C2461a;
import io.dcloud.p058h.p059a.p061d.p062b.C2464d;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.sdk.base.dcloud.C2630h;
import io.dcloud.sdk.poly.base.utils.C2665b;
import io.dcloud.sdk.poly.base.utils.C2666c;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.net.URLEncoder;
import java.util.UUID;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.h */
/* JADX INFO: loaded from: classes.dex */
public class C2505h {

    /* JADX INFO: renamed from: a */
    private static String f6533a = "";

    /* JADX INFO: renamed from: b */
    private static String f6534b;

    /* JADX INFO: renamed from: c */
    private static String f6535c;

    /* JADX INFO: renamed from: a */
    private static boolean m6826a(String str) {
        return TextUtils.isEmpty(str) || str.contains("Unknown") || str.contains("00000000");
    }

    /* JADX INFO: renamed from: b */
    private static StringBuilder m6827b(InputStream inputStream) throws IOException {
        if (inputStream == null) {
            return null;
        }
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
        StringBuilder sb = new StringBuilder();
        while (true) {
            String line = bufferedReader.readLine();
            if (line == null) {
                inputStream.close();
                return sb;
            }
            sb.append(line);
            sb.append("\n");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:88:0x0117 A[PHI: r1
      0x0117: PHI (r1v3 java.lang.String) = (r1v2 java.lang.String), (r1v4 java.lang.String) binds: [B:86:0x0114, B:78:0x0105] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String m6823a(Context context, boolean z, boolean z2) {
        String strReplace;
        String strM6821a = null;
        try {
            Class<?> cls = Class.forName("io.dcloud.common.util.TelephonyUtil");
            Class<?> cls2 = Boolean.TYPE;
            Method method = cls.getMethod("getSBBS", Context.class, cls2, cls2, cls2);
            Boolean bool = Boolean.TRUE;
            return (String) method.invoke(null, context, bool, bool, Boolean.valueOf(C2491a.m6744a().m6755a(context)));
        } catch (Exception e) {
            if (C2665b.f7214a) {
                e.printStackTrace();
            }
            StringBuffer stringBuffer = new StringBuffer();
            if (z) {
                stringBuffer.append("|");
            }
            strReplace = "";
            if (context == null) {
                return z ? "|||||" : "";
            }
            if (z2) {
                if (z && !TextUtils.isEmpty(f6535c)) {
                    return f6535c;
                }
                if (!m6826a(f6533a) && !z) {
                    return f6533a;
                }
            } else {
                if (z && !TextUtils.isEmpty(f6534b)) {
                    return f6534b;
                }
                if (!m6826a(f6533a) && !z) {
                    return f6533a;
                }
            }
            String[] strArrM6465f = C2464d.m6465f(context);
            if (!m6826a(f6533a) && !z) {
                return f6533a;
            }
            if (strArrM6465f != null) {
                f6533a = TextUtils.join(",", strArrM6465f);
            } else {
                f6533a = "";
            }
            if (z) {
                stringBuffer.append(f6533a).append("|");
            }
            if (z) {
                stringBuffer.append("|");
            }
            boolean zM6826a = m6826a(f6533a);
            if (!zM6826a && !z) {
                return f6533a;
            }
            String strM6458a = C2464d.m6458a(context);
            if (zM6826a) {
                f6533a = strM6458a;
            }
            if (z) {
                if (TextUtils.isEmpty(strM6458a)) {
                    strM6458a = "";
                }
                stringBuffer.append(strM6458a).append("|");
            }
            boolean zM6826a2 = m6826a(f6533a);
            if (!zM6826a2 && !z) {
                return f6533a;
            }
            try {
                try {
                    strM6821a = m6821a(context);
                    if (zM6826a2) {
                        f6533a = strM6821a;
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                    if (z) {
                        if (!TextUtils.isEmpty(strM6821a)) {
                            strReplace = strM6821a.replace("\n", "");
                        }
                        stringBuffer.append(strReplace).append("|");
                    }
                }
                if (z) {
                    if (!TextUtils.isEmpty(strM6821a)) {
                    }
                    stringBuffer.append(strReplace).append("|");
                }
                f6534b = URLEncoder.encode(Base64.encodeToString(C2461a.m6452b(stringBuffer.toString().getBytes(), C2502e.m6811b(), C2502e.m6809a()), 2)) + "&ie=1";
                String string = stringBuffer.toString();
                f6535c = string;
                return z2 ? string : f6534b;
            } catch (Throwable th) {
                if (z) {
                    stringBuffer.append(TextUtils.isEmpty(strM6821a) ? "" : strM6821a.replace("\n", "")).append("|");
                }
                throw th;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x00b8 A[Catch: Exception -> 0x00ed, all -> 0x00fe, TryCatch #1 {Exception -> 0x00ed, blocks: (B:25:0x00b1, B:29:0x00c1, B:31:0x00c7, B:33:0x00d1, B:34:0x00db, B:28:0x00b8), top: B:47:0x00b1 }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String m6821a(Context context) {
        String str;
        File file;
        String strM6824a;
        String strM6825a = null;
        try {
            boolean zM7490a = C2666c.m7490a(context);
            StringBuilder sb = new StringBuilder();
            sb.append(context.getFilesDir());
            String str2 = File.separator;
            sb.append(str2);
            sb.append(".imei.txt");
            String string = sb.toString();
            File file2 = new File(string);
            if (!file2.exists()) {
                string = context.getFilesDir() + str2 + ".DC4278477faeb9.txt";
                file2 = new File(string);
            }
            if (!"mounted".equalsIgnoreCase(Environment.getExternalStorageState()) || zM7490a) {
                str = null;
                file = null;
            } else {
                str = Environment.getExternalStorageDirectory() + str2 + ".imei.txt";
                file = new File(str);
                if (!file.exists()) {
                    str = Environment.getExternalStorageDirectory() + str2 + ".DC4278477faeb9.txt";
                    file = new File(str);
                }
            }
            if (file2.isDirectory()) {
                file2.delete();
            }
            if (file == null || !file.exists() || file.length() <= 0) {
                strM6824a = m6824a(file2, file, string, str, context);
            } else if (zM7490a) {
                try {
                    if (Build.VERSION.SDK_INT < 29) {
                        strM6825a = m6825a(new FileInputStream(file));
                    }
                    if (!TextUtils.isEmpty(strM6825a)) {
                        if (!file2.getParentFile().exists()) {
                            file2.getParentFile().mkdirs();
                            file2.createNewFile();
                        }
                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                        fileOutputStream.write(strM6825a.getBytes());
                        fileOutputStream.flush();
                        fileOutputStream.close();
                    }
                } catch (Exception unused) {
                }
                if (!TextUtils.isEmpty(strM6825a)) {
                    return strM6825a;
                }
                strM6824a = m6824a(file2, file, string, str, context);
            }
            return strM6824a;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m6824a(File file, File file2, String str, String str2, Context context) throws IOException {
        String strM6825a;
        if (file.exists() && file.length() > 0) {
            try {
                strM6825a = m6825a(new FileInputStream(file));
                if (file2 == null) {
                    return strM6825a;
                }
                try {
                    if (C2666c.m7490a(context)) {
                        return strM6825a;
                    }
                    if (!file2.getParentFile().exists()) {
                        file2.getParentFile().mkdirs();
                        file2.createNewFile();
                    }
                    C2630h.m7325a(str, str2);
                    return strM6825a;
                } catch (Exception unused) {
                    return strM6825a == null ? m6822a(context, file, file2, ".DC4278477faeb9.txt") : strM6825a;
                }
            } catch (Exception unused2) {
                strM6825a = null;
            }
        } else {
            return m6822a(context, file, file2, ".DC4278477faeb9.txt");
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m6822a(Context context, File file, File file2, String str) throws IOException {
        if (!file.getParentFile().exists()) {
            file.getParentFile().mkdirs();
            file.createNewFile();
        }
        String strReplace = UUID.randomUUID().toString().replaceAll(Operators.SUB, "").replace("\n", "");
        byte[] bytes = strReplace.getBytes();
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            fileOutputStream.write(bytes);
            fileOutputStream.flush();
            fileOutputStream.close();
            if (!C2666c.m7490a(context)) {
                C2630h.m7325a(file.getPath(), file2.getPath());
            }
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e2) {
            e2.printStackTrace();
        }
        return strReplace;
    }

    /* JADX INFO: renamed from: a */
    public static String m6825a(InputStream inputStream) throws IOException {
        return inputStream == null ? "" : m6827b(inputStream).toString();
    }
}
