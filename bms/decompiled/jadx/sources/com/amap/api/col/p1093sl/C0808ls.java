package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.utils.tools.TimeCalculator;
import java.io.ByteArrayOutputStream;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ls */
/* JADX INFO: compiled from: StatisticsHeaderDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0808ls extends AbstractC0810lu {

    /* JADX INFO: renamed from: a */
    public static int f2248a = 13;

    /* JADX INFO: renamed from: b */
    public static int f2249b = 6;

    /* JADX INFO: renamed from: e */
    private Context f2250e;

    public C0808ls(Context context, AbstractC0810lu abstractC0810lu) {
        super(abstractC0810lu);
        this.f2250e = context;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: a */
    protected final byte[] mo3218a(byte[] bArr) {
        byte[] bArrM3221a = m3221a(this.f2250e);
        byte[] bArr2 = new byte[bArrM3221a.length + bArr.length];
        System.arraycopy(bArrM3221a, 0, bArr2, 0, bArrM3221a.length);
        System.arraycopy(bArr, 0, bArr2, bArrM3221a.length, bArr.length);
        return bArr2;
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m3221a(Context context) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] byteArray = new byte[0];
        try {
            try {
                C0729iu.m2661a(byteArrayOutputStream, "1.2." + f2248a + Operators.DOT_STR + f2249b);
                C0729iu.m2661a(byteArrayOutputStream, TimeCalculator.PLATFORM_ANDROID);
                C0729iu.m2661a(byteArrayOutputStream, C0720il.m2534k());
                C0729iu.m2661a(byteArrayOutputStream, C0720il.m2527h());
                C0729iu.m2661a(byteArrayOutputStream, C0720il.m2524f(context));
                C0729iu.m2661a(byteArrayOutputStream, Build.MANUFACTURER);
                C0729iu.m2661a(byteArrayOutputStream, Build.MODEL);
                C0729iu.m2661a(byteArrayOutputStream, Build.DEVICE);
                C0729iu.m2661a(byteArrayOutputStream, C0720il.m2539n());
                C0729iu.m2661a(byteArrayOutputStream, C0716ih.m2411c(context));
                C0729iu.m2661a(byteArrayOutputStream, C0716ih.m2413d(context));
                C0729iu.m2661a(byteArrayOutputStream, C0716ih.m2415f(context));
                byteArrayOutputStream.write(new byte[]{0});
                byteArray = byteArrayOutputStream.toByteArray();
                byteArrayOutputStream.close();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        } catch (Throwable th2) {
            try {
                C0759jx.m2895c(th2, "sm", "gh");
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
