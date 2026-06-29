package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jm */
/* JADX INFO: compiled from: FileStorageModel.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0748jm {

    /* JADX INFO: renamed from: a */
    public static final String f1839a = C0729iu.m2670c("SYmFja3Vwcw");

    /* JADX INFO: renamed from: b */
    public static final String f1840b = C0729iu.m2670c("SLmFkaXU");

    /* JADX INFO: renamed from: c */
    public static final String f1841c = C0729iu.m2670c("JIw");

    /* JADX INFO: renamed from: a */
    public static synchronized void m2826a(Context context, String str, String str2) {
        FileChannel channel;
        RandomAccessFile randomAccessFile;
        String strM2825a = m2825a(context);
        if (TextUtils.isEmpty(strM2825a)) {
            return;
        }
        String str3 = str + f1841c + str2;
        File file = new File(strM2825a + File.separator + f1839a);
        File file2 = new File(file, f1840b);
        FileLock fileLockTryLock = null;
        try {
            if (!file.exists() || file.isDirectory()) {
                file.mkdirs();
            }
            file2.createNewFile();
            randomAccessFile = new RandomAccessFile(file2, "rws");
            try {
                channel = randomAccessFile.getChannel();
                try {
                    fileLockTryLock = channel.tryLock();
                    if (fileLockTryLock != null) {
                        channel.write(ByteBuffer.wrap(str3.getBytes("UTF-8")));
                    }
                    if (fileLockTryLock != null) {
                        try {
                            fileLockTryLock.release();
                        } catch (IOException unused) {
                        }
                    }
                    if (channel != null) {
                        try {
                            channel.close();
                        } catch (IOException unused2) {
                        }
                    }
                    m2827a(randomAccessFile);
                } catch (Throwable unused3) {
                    if (fileLockTryLock != null) {
                        try {
                            fileLockTryLock.release();
                        } catch (IOException unused4) {
                        }
                    }
                    if (channel != null) {
                        try {
                            channel.close();
                        } catch (IOException unused5) {
                        }
                    }
                    m2827a(randomAccessFile);
                }
            } catch (Throwable unused6) {
                channel = null;
            }
        } catch (Throwable unused7) {
            channel = null;
            randomAccessFile = null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2827a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2825a(Context context) {
        try {
            File externalCacheDir = context.getExternalCacheDir();
            if (externalCacheDir == null) {
                externalCacheDir = context.getCacheDir();
            }
            if (externalCacheDir != null) {
                return externalCacheDir.getAbsolutePath();
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }
}
