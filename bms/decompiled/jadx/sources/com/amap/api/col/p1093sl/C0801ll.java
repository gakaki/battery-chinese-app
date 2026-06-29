package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import java.io.ByteArrayOutputStream;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ll */
/* JADX INFO: compiled from: StatisticsEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0801ll {

    /* JADX INFO: renamed from: a */
    private Context f2223a;

    /* JADX INFO: renamed from: b */
    private String f2224b;

    /* JADX INFO: renamed from: c */
    private String f2225c;

    /* JADX INFO: renamed from: d */
    private String f2226d;

    /* JADX INFO: renamed from: e */
    private String f2227e;

    /* JADX INFO: renamed from: a */
    private static byte[] m3198a(int i) {
        return new byte[]{(byte) ((i >> 24) & 255), (byte) ((i >> 16) & 255), (byte) ((i >> 8) & 255), (byte) (i & 255)};
    }

    public C0801ll(Context context, String str, String str2, String str3) throws C0715ig {
        if (TextUtils.isEmpty(str3) || str3.length() > 256) {
            throw new C0715ig("无效的参数 - IllegalArgumentException");
        }
        this.f2223a = context.getApplicationContext();
        this.f2225c = str;
        this.f2226d = str2;
        this.f2224b = str3;
    }

    /* JADX INFO: renamed from: a */
    public final void m3200a(String str) throws C0715ig {
        if (TextUtils.isEmpty(str) || str.length() > 65536) {
            throw new C0715ig("无效的参数 - IllegalArgumentException");
        }
        this.f2227e = str;
    }

    /* JADX INFO: renamed from: b */
    private byte[] m3199b(String str) {
        byte[] bArrM2664a;
        if (!TextUtils.isEmpty(str) && (bArrM2664a = C0729iu.m2664a(this.f2227e)) != null) {
            return C0729iu.m2663a(bArrM2664a.length);
        }
        return new byte[]{0, 0};
    }

    /* JADX INFO: renamed from: a */
    public final byte[] m3201a() {
        int iCurrentTimeMillis = 0;
        byte[] byteArray = new byte[0];
        ByteArrayOutputStream byteArrayOutputStream = null;
        try {
            try {
                ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                try {
                    C0729iu.m2661a(byteArrayOutputStream2, this.f2225c);
                    C0729iu.m2661a(byteArrayOutputStream2, this.f2226d);
                    C0729iu.m2661a(byteArrayOutputStream2, this.f2224b);
                    C0729iu.m2661a(byteArrayOutputStream2, String.valueOf(C0720il.m2531j(this.f2223a)));
                    try {
                        iCurrentTimeMillis = (int) (System.currentTimeMillis() / 1000);
                    } catch (Throwable unused) {
                    }
                    byteArrayOutputStream2.write(m3198a(iCurrentTimeMillis));
                    byteArrayOutputStream2.write(m3199b(this.f2227e));
                    byteArrayOutputStream2.write(C0729iu.m2664a(this.f2227e));
                    byteArray = byteArrayOutputStream2.toByteArray();
                    byteArrayOutputStream2.close();
                } catch (Throwable th) {
                    th = th;
                    byteArrayOutputStream = byteArrayOutputStream2;
                    try {
                        C0759jx.m2895c(th, "se", "tds");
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
