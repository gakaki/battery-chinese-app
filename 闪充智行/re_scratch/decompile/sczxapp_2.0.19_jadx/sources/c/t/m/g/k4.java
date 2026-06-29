package c.t.m.g;

import android.content.Context;
import android.os.Environment;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class k4 {
    public static volatile File a;
    public static volatile File b;

    @Deprecated
    public static void a(Closeable closeable) {
        p4.a(closeable);
    }

    public static boolean b(File file) {
        if (file.exists()) {
            return true;
        }
        return file.mkdirs();
    }

    public static byte[] c(File file) {
        BufferedInputStream bufferedInputStream;
        if (!file.exists() || file.length() == 0) {
            return r3.a;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArrA = m3.a().a(2048);
        try {
            bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            while (true) {
                try {
                    int i = bufferedInputStream.read(bArrA);
                    if (i == -1) {
                        return byteArrayOutputStream.toByteArray();
                    }
                    byteArrayOutputStream.write(bArrA, 0, i);
                } catch (Throwable th) {
                    th = th;
                    try {
                        u4.a("FileUtil", "toByteArray error.", th);
                        return r3.a;
                    } finally {
                        m3.a().a(bArrA);
                        p4.a(bufferedInputStream);
                        p4.a(byteArrayOutputStream);
                    }
                }
            }
        } catch (Throwable th2) {
            th = th2;
            bufferedInputStream = null;
        }
    }

    public static boolean a(File file) {
        if (file == null || !file.exists()) {
            return false;
        }
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                if (!a(file2)) {
                    return false;
                }
            }
        }
        return file.delete();
    }

    public static File b(Context context, String str) {
        if (a == null) {
            File filesDir = null;
            try {
                if ("mounted".equals(Environment.getExternalStorageState())) {
                    File externalFilesDir = context.getExternalFilesDir(str);
                    filesDir = externalFilesDir != null ? externalFilesDir.getParentFile() : externalFilesDir;
                }
            } catch (Exception unused) {
            }
            if (filesDir == null) {
                filesDir = context.getApplicationContext().getFilesDir();
            }
            a = filesDir;
        }
        File file = a;
        if (str == null) {
            str = "";
        }
        File file2 = new File(file, str);
        if (!file2.exists()) {
            file2.mkdirs();
        }
        return file2;
    }

    public static boolean a(String str) {
        if (b5.a(str)) {
            return false;
        }
        return b(new File(str));
    }

    public static boolean a(File file, byte[] bArr, boolean z) {
        FileOutputStream fileOutputStream;
        try {
            fileOutputStream = new FileOutputStream(file, z);
            try {
                fileOutputStream.write(bArr);
                p4.a(fileOutputStream);
                return true;
            } catch (Throwable th) {
                th = th;
                try {
                    u4.a("FileUtil", "byteArrayToFile error.", th);
                    p4.a(fileOutputStream);
                    return false;
                } catch (Throwable th2) {
                    p4.a(fileOutputStream);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            th = th3;
            fileOutputStream = null;
        }
    }

    public static void a(String str, long j) {
        if (b5.a(str)) {
            return;
        }
        try {
            long length = 0;
            File file = null;
            for (File file2 : new File(str).listFiles()) {
                if (file == null || file.lastModified() > file2.lastModified()) {
                    file = file2;
                }
                length += file2.length();
            }
            if (length < j || file == null) {
                return;
            }
            if (u4.a()) {
                u4.a("FileUtil", "delete file " + file.getName() + ":" + file.length() + ",sumS:" + length + ",maxS:" + j);
            }
            file.delete();
        } catch (Throwable th) {
            u4.a("FileUtil", "checkAndMakeSureFolderSize error.", th);
        }
    }

    public static File a(Context context, String str) {
        if (b == null) {
            File cacheDir = null;
            try {
                if ("mounted".equals(Environment.getExternalStorageState())) {
                    cacheDir = context.getExternalCacheDir();
                }
            } catch (Exception unused) {
            }
            if (cacheDir == null) {
                cacheDir = context.getApplicationContext().getCacheDir();
            }
            b = cacheDir;
        }
        File file = b;
        if (str == null) {
            str = "";
        }
        File file2 = new File(file, str);
        if (!file2.exists()) {
            file2.mkdirs();
        }
        return file2;
    }
}
