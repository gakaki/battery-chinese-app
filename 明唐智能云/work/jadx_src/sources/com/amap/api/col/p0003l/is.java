package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Build;
import java.io.ByteArrayOutputStream;

/* JADX INFO: compiled from: StatisticsHeaderDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class is extends iu {
    public static int a = 13;
    public static int b = 6;
    private Context e;

    public is(Context context, iu iuVar) {
        super(iuVar);
        this.e = context;
    }

    @Override // com.amap.api.col.p0003l.iu
    protected final byte[] a(byte[] bArr) {
        byte[] bArrA = a(this.e);
        byte[] bArr2 = new byte[bArrA.length + bArr.length];
        System.arraycopy(bArrA, 0, bArr2, 0, bArrA.length);
        System.arraycopy(bArr, 0, bArr2, bArrA.length, bArr.length);
        return bArr2;
    }

    private static byte[] a(Context context) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] byteArray = new byte[0];
        try {
            try {
                fv.a(byteArrayOutputStream, "1.2." + a + "." + b);
                fv.a(byteArrayOutputStream, "Android");
                fv.a(byteArrayOutputStream, fm.k());
                fv.a(byteArrayOutputStream, fm.h());
                fv.a(byteArrayOutputStream, fm.f(context));
                fv.a(byteArrayOutputStream, Build.MANUFACTURER);
                fv.a(byteArrayOutputStream, Build.MODEL);
                fv.a(byteArrayOutputStream, Build.DEVICE);
                fv.a(byteArrayOutputStream, fm.n());
                fv.a(byteArrayOutputStream, fj.c(context));
                fv.a(byteArrayOutputStream, fj.d(context));
                fv.a(byteArrayOutputStream, fj.f(context));
                byteArrayOutputStream.write(new byte[]{0});
                byteArray = byteArrayOutputStream.toByteArray();
                byteArrayOutputStream.close();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        } catch (Throwable th2) {
            try {
                gy.b(th2, "sm", "gh");
                byteArrayOutputStream.close();
            } catch (Throwable th3) {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th4) {
                    th4.printStackTrace();
                }
                throw th3;
            }
        }
        return byteArray;
    }
}
