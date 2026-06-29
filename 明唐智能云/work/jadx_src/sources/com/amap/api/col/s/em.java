package com.amap.api.col.s;

import android.content.Context;
import android.os.Build;
import java.io.ByteArrayOutputStream;

/* JADX INFO: compiled from: StatisticsHeaderDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class em extends eo {
    public static int a = 13;
    public static int b = 6;
    private Context e;

    public em(Context context, eo eoVar) {
        super(eoVar);
        this.e = context;
    }

    @Override // com.amap.api.col.s.eo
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
                ci.a(byteArrayOutputStream, "1.2." + a + "." + b);
                ci.a(byteArrayOutputStream, "Android");
                ci.a(byteArrayOutputStream, ca.k());
                ci.a(byteArrayOutputStream, ca.h());
                ci.a(byteArrayOutputStream, ca.f(context));
                ci.a(byteArrayOutputStream, Build.MANUFACTURER);
                ci.a(byteArrayOutputStream, Build.MODEL);
                ci.a(byteArrayOutputStream, Build.DEVICE);
                ci.a(byteArrayOutputStream, ca.m());
                ci.a(byteArrayOutputStream, bw.c(context));
                ci.a(byteArrayOutputStream, bw.d(context));
                ci.a(byteArrayOutputStream, bw.f(context));
                byteArrayOutputStream.write(new byte[]{0});
                byteArray = byteArrayOutputStream.toByteArray();
                byteArrayOutputStream.close();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        } catch (Throwable th2) {
            try {
                df.c(th2, "sm", "gh");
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
