package com.taobao.sophix.e;

import com.umeng.analytics.pro.bz;
import java.io.File;
import java.io.FileInputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.security.MessageDigest;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class e {
    private static final char[] a = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    public static String a(File file) throws Throwable {
        FileChannel fileChannel;
        MessageDigest messageDigest;
        FileInputStream fileInputStream;
        if (file == null || !file.exists() || !file.canRead() || file.length() == 0) {
            return "";
        }
        FileChannel channel = null;
        try {
            messageDigest = MessageDigest.getInstance(MessageDigestAlgorithms.MD5);
            fileInputStream = new FileInputStream(file);
        } catch (Exception e) {
            e = e;
            fileChannel = null;
        } catch (Throwable th) {
            th = th;
            fileChannel = null;
        }
        try {
            channel = fileInputStream.getChannel();
            ByteBuffer byteBufferAllocate = ByteBuffer.allocate(102400);
            while (true) {
                int i = channel.read(byteBufferAllocate);
                if (i != -1) {
                    messageDigest.update(byteBufferAllocate.array(), 0, i);
                    byteBufferAllocate.position(0);
                } else {
                    String strA = a(messageDigest.digest());
                    b.a(fileInputStream);
                    b.a(channel);
                    return strA;
                }
            }
        } catch (Exception e2) {
            e = e2;
            fileChannel = channel;
            channel = fileInputStream;
            try {
                d.b("Md5Util", "getFileMD5", e, new Object[0]);
                b.a(channel);
                b.a(fileChannel);
                return "";
            } catch (Throwable th2) {
                th = th2;
                b.a(channel);
                b.a(fileChannel);
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            fileChannel = channel;
            channel = fileInputStream;
            b.a(channel);
            b.a(fileChannel);
            throw th;
        }
    }

    private static String a(byte[] bArr) {
        char[] cArr = new char[32];
        int i = 0;
        for (int i2 = 0; i2 < 16; i2++) {
            byte b = bArr[i2];
            int i3 = i + 1;
            char[] cArr2 = a;
            cArr[i] = cArr2[(b >>> 4) & 15];
            i = i3 + 1;
            cArr[i3] = cArr2[b & bz.m];
        }
        return new String(cArr);
    }
}
