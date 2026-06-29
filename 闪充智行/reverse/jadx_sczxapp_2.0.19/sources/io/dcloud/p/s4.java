package io.dcloud.p;

import android.content.Context;
import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.UUID;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class s4 {
    private static String a = "";
    private static String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static String f794c;

    private static boolean a(String str) {
        return TextUtils.isEmpty(str) || str.contains("Unknown") || str.contains("00000000");
    }

    private static StringBuilder b(InputStream inputStream) throws IOException {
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

    /* JADX WARN: Removed duplicated region for block: B:86:0x0117 A[PHI: r1
      0x0117: PHI (r1v3 java.lang.String) = (r1v2 java.lang.String), (r1v4 java.lang.String) binds: [B:84:0x0114, B:76:0x0105] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(android.content.Context r11, boolean r12, boolean r13) {
        /*
            Method dump skipped, instruction units count: 370
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: io.dcloud.p.s4.a(android.content.Context, boolean, boolean):java.lang.String");
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x00b8 A[Catch: Exception -> 0x00ed, all -> 0x00fe, TryCatch #1 {Exception -> 0x00ed, blocks: (B:24:0x00b1, B:28:0x00c1, B:30:0x00c7, B:32:0x00d1, B:33:0x00db, B:27:0x00b8), top: B:46:0x00b1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String a(android.content.Context r11) {
        /*
            Method dump skipped, instruction units count: 261
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: io.dcloud.p.s4.a(android.content.Context):java.lang.String");
    }

    private static String a(File file, File file2, String str, String str2, Context context) {
        String strA;
        if (file.exists() && file.length() > 0) {
            try {
                strA = a(new FileInputStream(file));
                if (file2 != null) {
                    try {
                        if (!k1.a(context)) {
                            if (!file2.getParentFile().exists()) {
                                file2.getParentFile().mkdirs();
                                file2.createNewFile();
                            }
                            v0.a(str, str2);
                            return strA;
                        }
                    } catch (Exception unused) {
                        return strA == null ? a(context, file, file2, ".DC4278477faeb9.txt") : strA;
                    }
                }
                return strA;
            } catch (Exception unused2) {
                strA = null;
            }
        } else {
            return a(context, file, file2, ".DC4278477faeb9.txt");
        }
    }

    private static String a(Context context, File file, File file2, String str) throws IOException {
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
            if (!k1.a(context)) {
                v0.a(file.getPath(), file2.getPath());
                return strReplace;
            }
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e2) {
            e2.printStackTrace();
        }
        return strReplace;
    }

    public static String a(InputStream inputStream) {
        if (inputStream == null) {
            return "";
        }
        return b(inputStream).toString();
    }
}
