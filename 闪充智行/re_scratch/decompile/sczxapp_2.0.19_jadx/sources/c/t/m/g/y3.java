package c.t.m.g;

import com.facebook.cache.disk.DefaultDiskStorage;
import com.taobao.weex.el.parse.Operators;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.Locale;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class y3 {
    public static byte[] a(byte[] bArr) {
        a5.a(bArr);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bArr.length);
            GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
            gZIPOutputStream.write(bArr);
            gZIPOutputStream.close();
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            byteArrayOutputStream.close();
            return byteArray;
        } catch (Throwable th) {
            u4.a("CompressUtil", "compressGzip failed.", th);
            return r3.a;
        }
    }

    public static byte[] b(byte[] bArr) {
        GZIPInputStream gZIPInputStream;
        a5.a(bArr);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
        byte[] bArrA = m3.a().a(512);
        try {
            gZIPInputStream = new GZIPInputStream(byteArrayInputStream);
            while (true) {
                try {
                    int i = gZIPInputStream.read(bArrA);
                    if (i < 0) {
                        p4.a(gZIPInputStream);
                        m3.a().a(bArrA);
                        byte[] byteArray = byteArrayOutputStream.toByteArray();
                        p4.a(byteArrayInputStream);
                        p4.a(byteArrayOutputStream);
                        return byteArray;
                    }
                    byteArrayOutputStream.write(bArrA, 0, i);
                } catch (Throwable th) {
                    th = th;
                    try {
                        u4.a("CompressUtil", "uncompressGzip failed.", th);
                        return r3.a;
                    } finally {
                        p4.a(gZIPInputStream);
                    }
                }
            }
        } catch (Throwable th2) {
            th = th2;
            gZIPInputStream = null;
        }
    }

    public static boolean a(File file, File file2, boolean z) {
        byte[] bArrA = m3.a().a(2048);
        try {
            long length = file.length();
            File file3 = new File(file.getAbsolutePath() + DefaultDiskStorage.FileType.TEMP);
            GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(new FileOutputStream(file3));
            FileInputStream fileInputStream = new FileInputStream(file);
            while (true) {
                int i = fileInputStream.read(bArrA);
                if (i == -1) {
                    break;
                }
                gZIPOutputStream.write(bArrA, 0, i);
            }
            fileInputStream.close();
            gZIPOutputStream.close();
            if (z) {
                file.delete();
            }
            file3.renameTo(file2);
            long length2 = file2.length();
            u4.a("CompressUtil", String.format(Locale.ENGLISH, "compressFileGzip:%s,%d,%s,%d,%.2f", file.getName(), Long.valueOf(length), file2.getName(), Long.valueOf(length2), Double.valueOf(length2 / length)));
            return true;
        } catch (Throwable th) {
            try {
                u4.a("CompressUtil", "compressFileGzip failed:" + file.getName() + "," + file.length() + Operators.DOT_STR, th);
                return false;
            } finally {
                m3.a().a(bArrA);
            }
        }
    }
}
