package io.dcloud.feature.pdr;

import android.util.Log;
import io.dcloud.common.adapter.util.Logger;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: renamed from: io.dcloud.feature.pdr.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2260b extends Logger {

    /* JADX INFO: renamed from: a */
    private static String f5913a;

    /* JADX INFO: renamed from: b */
    private static File f5914b;

    /* JADX INFO: renamed from: c */
    private static Boolean f5915c = Boolean.TRUE;

    private static void WriteLogToSDcard(String str, String str2, String str3) throws Throwable {
        FileOutputStream fileOutputStream;
        String strGenerateLog = Logger.generateLog(str, str2, str3);
        if (f5914b == null || strGenerateLog == null) {
            return;
        }
        FileOutputStream fileOutputStream2 = null;
        try {
            try {
                try {
                    fileOutputStream = new FileOutputStream(f5914b, true);
                } catch (IOException e) {
                    e.printStackTrace();
                    return;
                }
            } catch (Exception e2) {
                e = e2;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            fileOutputStream.write(strGenerateLog.getBytes());
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (Exception e3) {
            e = e3;
            fileOutputStream2 = fileOutputStream;
            e.printStackTrace();
            if (fileOutputStream2 == null) {
            } else {
                fileOutputStream2.close();
            }
        } catch (Throwable th2) {
            th = th2;
            fileOutputStream2 = fileOutputStream;
            if (fileOutputStream2 != null) {
                try {
                    fileOutputStream2.close();
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m6171a(String str) {
        if (f5915c.booleanValue()) {
            f5913a = str;
            storeLogToSDcard();
            f5915c = Boolean.FALSE;
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m6173d(String str, String str2) throws Throwable {
        Log.d(str, str2);
        WriteLogToSDcard(Logger.f4840D, str, str2);
    }

    /* JADX INFO: renamed from: e */
    public static void m6174e(String str, String str2) throws Throwable {
        Log.e(str, str2);
        WriteLogToSDcard(Logger.f4841E, str, str2);
    }

    /* JADX INFO: renamed from: i */
    public static void m6175i(String str, String str2) throws Throwable {
        Log.i(str, str2);
        WriteLogToSDcard(Logger.f4842I, str, str2);
    }

    public static void storeLogToSDcard() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(f5913a).append(File.separatorChar).append(Logger.generateTimeStamp(Boolean.FALSE)).append(".log");
        File file = new File(f5913a);
        f5914b = new File(stringBuffer.toString());
        if (file.exists()) {
            Logger.deleteOldLog(file);
        } else {
            file.mkdirs();
        }
        if (f5914b.exists()) {
            return;
        }
        try {
            f5914b.createNewFile();
        } catch (IOException e) {
            f5914b = null;
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m6172a(String str, String str2) throws Throwable {
        Log.i(str, str2);
        WriteLogToSDcard(Logger.f4843W, str, str2);
    }
}
