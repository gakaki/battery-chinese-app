package com.ali.telescope.util;

import android.content.Context;
import android.os.Environment;
import android.text.TextUtils;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;

/* JADX INFO: compiled from: FileUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public static void a(File file, CharSequence charSequence, Charset charset) throws Throwable {
        a(file, charSequence, charset, false);
    }

    public static void a(File file, CharSequence charSequence, Charset charset, boolean z) throws Throwable {
        a(file, charSequence == null ? null : charSequence.toString(), charset, z);
    }

    public static String a(File file, Charset charset) throws Throwable {
        FileInputStream fileInputStreamA;
        try {
            fileInputStreamA = a(file);
            try {
                String strA = d.a(fileInputStreamA, d.a(charset));
                d.closeQuietly(fileInputStreamA);
                return strA;
            } catch (Throwable th) {
                th = th;
                d.closeQuietly(fileInputStreamA);
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            fileInputStreamA = null;
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static byte[] m60a(File file) throws IOException {
        if (file == null || !file.exists() || file.isDirectory()) {
            return null;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        FileInputStream fileInputStream = new FileInputStream(file.getAbsoluteFile());
        byte[] bArr = new byte[1024];
        while (true) {
            int i = fileInputStream.read(bArr);
            if (i > 0) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                fileInputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    public static void a(File file, String str, Charset charset, boolean z) throws Throwable {
        FileOutputStream fileOutputStreamA;
        try {
            fileOutputStreamA = a(file, z);
            try {
                d.a(str, fileOutputStreamA, charset);
                d.closeQuietly(fileOutputStreamA);
            } catch (Throwable th) {
                th = th;
                d.closeQuietly(fileOutputStreamA);
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            fileOutputStreamA = null;
        }
    }

    public static FileInputStream a(File file) throws IOException {
        if (file.exists()) {
            if (file.isDirectory()) {
                throw new IOException("File '" + file + "' exists but is a directory");
            }
            if (!file.canRead()) {
                throw new IOException("File '" + file + "' cannot be read");
            }
            return new FileInputStream(file);
        }
        throw new FileNotFoundException("File '" + file + "' does not exist");
    }

    public static FileOutputStream a(File file, boolean z) throws IOException {
        if (file.exists()) {
            if (file.isDirectory()) {
                throw new IOException("File '" + file + "' exists but is a directory");
            }
            if (!file.canWrite()) {
                throw new IOException("File '" + file + "' cannot be written to");
            }
        } else {
            File parentFile = file.getParentFile();
            if (parentFile != null && !parentFile.mkdirs() && !parentFile.isDirectory()) {
                throw new IOException("Directory '" + parentFile + "' could not be created");
            }
        }
        return new FileOutputStream(file, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static void m59a(File file) {
        File[] fileArrListFiles;
        if (file.isDirectory() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                m59a(file2);
            }
        }
        file.delete();
    }

    public static String a(Context context, String str) {
        return a(context, str, false);
    }

    public static String b(Context context, String str) {
        return a(context, str, true);
    }

    private static String a(Context context, String str, boolean z) {
        if (str == null) {
            str = "";
        }
        File file = null;
        try {
            if (TextUtils.equals("mounted", Environment.getExternalStorageState())) {
                File externalCacheDir = z ? context.getExternalCacheDir() : context.getExternalFilesDir(null);
                if (externalCacheDir != null) {
                    file = new File(externalCacheDir, "Telescope/" + str);
                }
            }
        } catch (NullPointerException unused) {
        }
        if (file == null) {
            file = new File(z ? context.getCacheDir() : context.getFilesDir(), "Telescope/" + str);
        }
        if (!file.exists()) {
            file.mkdirs();
        }
        return file.getAbsolutePath();
    }

    public static String c(Context context, String str) {
        File dir = context.getDir("telescope", 0);
        if (dir == null) {
            return "";
        }
        File file = new File(dir.getAbsolutePath(), str);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file.getAbsolutePath();
    }
}
