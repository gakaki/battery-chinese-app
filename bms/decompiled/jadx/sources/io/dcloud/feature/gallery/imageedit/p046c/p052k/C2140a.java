package io.dcloud.feature.gallery.imageedit.p046c.p052k;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import io.dcloud.common.util.ExifInterface;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.k.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2140a {
    /* JADX INFO: renamed from: a */
    private static int m6049a(int i) {
        if (i == 3) {
            return 180;
        }
        if (i != 6) {
            return i != 8 ? 0 : 270;
        }
        return 90;
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m6050a(Bitmap bitmap, int i) {
        if (bitmap == null) {
            return null;
        }
        int iM6049a = m6049a(i);
        if (iM6049a <= 0) {
            return bitmap;
        }
        Matrix matrix = new Matrix();
        matrix.setRotate(iM6049a);
        return Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m6051a(File file, BitmapFactory.Options options) {
        try {
            int i = Integer.parseInt(new ExifInterface(file).getAttribute("Orientation"));
            byte[] bArrM6053a = m6053a(file);
            if (i > 1) {
                return m6050a(BitmapFactory.decodeByteArray(bArrM6053a, 0, bArrM6053a.length, options), i);
            }
            return BitmapFactory.decodeByteArray(bArrM6053a, 0, bArrM6053a.length, options);
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m6052a(InputStream inputStream, BitmapFactory.Options options) {
        try {
            byte[] bArrM6054a = m6054a(inputStream);
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArrM6054a);
            ExifInterface exifInterface = new ExifInterface(byteArrayInputStream);
            try {
                byteArrayInputStream.close();
            } catch (Exception unused) {
            }
            int i = Integer.parseInt(exifInterface.getAttribute("Orientation"));
            if (i > 1) {
                return m6050a(BitmapFactory.decodeByteArray(bArrM6054a, 0, bArrM6054a.length), i);
            }
            return BitmapFactory.decodeByteArray(bArrM6054a, 0, bArrM6054a.length, options);
        } catch (Throwable unused2) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m6054a(InputStream inputStream) throws IOException {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[10240];
            while (true) {
                int i = inputStream.read(bArr);
                if (i != -1) {
                    byteArrayOutputStream.write(bArr, 0, i);
                } else {
                    inputStream.close();
                    byteArrayOutputStream.close();
                    return byteArrayOutputStream.toByteArray();
                }
            }
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m6053a(File file) throws IOException {
        if (file == null || !file.exists()) {
            return null;
        }
        try {
            return m6054a(new FileInputStream(file));
        } catch (Exception unused) {
            return null;
        }
    }
}
