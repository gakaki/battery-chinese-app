package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;
import java.io.ByteArrayOutputStream;

/* JADX INFO: compiled from: StatisticsEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class ef {
    private Context a;
    private String b;
    private String c;
    private String d;
    private String e;

    private static byte[] a(int i) {
        return new byte[]{(byte) ((i >> 24) & 255), (byte) ((i >> 16) & 255), (byte) ((i >> 8) & 255), (byte) (i & 255)};
    }

    public ef(Context context, String str, String str2, String str3) throws bv {
        if (TextUtils.isEmpty(str3) || str3.length() > 256) {
            throw new bv("无效的参数 - IllegalArgumentException");
        }
        this.a = context.getApplicationContext();
        this.c = str;
        this.d = str2;
        this.b = str3;
    }

    public final void a(String str) throws bv {
        if (TextUtils.isEmpty(str) || str.length() > 65536) {
            throw new bv("无效的参数 - IllegalArgumentException");
        }
        this.e = str;
    }

    private byte[] b(String str) {
        byte[] bArrA;
        if (!TextUtils.isEmpty(str) && (bArrA = ci.a(this.e)) != null) {
            return ci.a(bArrA.length);
        }
        return new byte[]{0, 0};
    }

    public final byte[] a() {
        int iCurrentTimeMillis = 0;
        byte[] byteArray = new byte[0];
        ByteArrayOutputStream byteArrayOutputStream = null;
        try {
            try {
                ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                try {
                    ci.a(byteArrayOutputStream2, this.c);
                    ci.a(byteArrayOutputStream2, this.d);
                    ci.a(byteArrayOutputStream2, this.b);
                    ci.a(byteArrayOutputStream2, String.valueOf(ca.i(this.a)));
                    try {
                        iCurrentTimeMillis = (int) (System.currentTimeMillis() / 1000);
                    } catch (Throwable unused) {
                    }
                    byteArrayOutputStream2.write(a(iCurrentTimeMillis));
                    byteArrayOutputStream2.write(b(this.e));
                    byteArrayOutputStream2.write(ci.a(this.e));
                    byteArray = byteArrayOutputStream2.toByteArray();
                    byteArrayOutputStream2.close();
                } catch (Throwable th) {
                    th = th;
                    byteArrayOutputStream = byteArrayOutputStream2;
                    try {
                        df.c(th, "se", "tds");
                        if (byteArrayOutputStream != null) {
                            byteArrayOutputStream.close();
                        }
                        return byteArray;
                    } catch (Throwable th2) {
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th3) {
                                th3.printStackTrace();
                            }
                        }
                        throw th2;
                    }
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Throwable th5) {
            th5.printStackTrace();
        }
        return byteArray;
    }
}
