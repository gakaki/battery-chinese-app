package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.taobao.weex.performance.WXInstanceApm;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ik */
/* JADX INFO: compiled from: ClientInfo.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0719ik {
    /* JADX INFO: renamed from: a */
    public static String m2483a(Context context, String str, String str2) {
        try {
            return C0724ip.m2591b(C0716ih.m2414e(context) + ":" + str.substring(0, str.length() - 3) + ":" + str2);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "CI", "Sco");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2481a() {
        try {
            String strValueOf = String.valueOf(System.currentTimeMillis());
            String str = C0716ih.m2408a() ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
            int length = strValueOf.length();
            return strValueOf.substring(0, length - 2) + str + strValueOf.substring(length - 1);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "CI", "TS");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2482a(Context context) {
        try {
            a aVar = new a((byte) 0);
            aVar.f1546d = C0716ih.m2411c(context);
            aVar.f1551i = C0716ih.m2413d(context);
            return m2484a(aVar);
        } catch (Throwable th) {
            C0756ju.m2870a(th, "CI", "IX");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2487a(byte[] bArr) throws BadPaddingException, InvalidKeySpecException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException, NullPointerException {
        return C0721im.m2564a(bArr);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m2486a(Context context, boolean z, boolean z2) {
        try {
            return m2490b(m2488b(context, z, z2));
        } catch (Throwable th) {
            C0756ju.m2870a(th, "CI", "gz");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m2489b(Context context) {
        return m2492c(context);
    }

    /* JADX INFO: renamed from: c */
    private static String m2492c(Context context) {
        try {
            return m2484a(m2488b(context, false, false));
        } catch (Throwable th) {
            C0756ju.m2870a(th, "CI", "gCXi");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static byte[] m2491b(byte[] bArr) throws BadPaddingException, InvalidKeySpecException, NoSuchPaddingException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException, NullPointerException {
        PublicKey publicKeyM2673d = C0729iu.m2673d();
        if (bArr.length > 117) {
            byte[] bArr2 = new byte[117];
            System.arraycopy(bArr, 0, bArr2, 0, 117);
            byte[] bArrM2565a = C0721im.m2565a(bArr2, publicKeyM2673d);
            byte[] bArr3 = new byte[bArr.length + 11];
            System.arraycopy(bArrM2565a, 0, bArr3, 0, 128);
            System.arraycopy(bArr, 117, bArr3, 128, bArr.length - 117);
            return bArr3;
        }
        return C0721im.m2565a(bArr, publicKeyM2673d);
    }

    /* JADX INFO: renamed from: a */
    private static String m2484a(a aVar) {
        return C0721im.m2568b(m2490b(aVar));
    }

    /* JADX INFO: renamed from: b */
    private static byte[] m2490b(a aVar) {
        ByteArrayOutputStream byteArrayOutputStream;
        try {
            byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                m2485a(byteArrayOutputStream, aVar.f1543a);
                m2485a(byteArrayOutputStream, aVar.f1544b);
                m2485a(byteArrayOutputStream, aVar.f1545c);
                m2485a(byteArrayOutputStream, aVar.f1546d);
                m2485a(byteArrayOutputStream, aVar.f1547e);
                m2485a(byteArrayOutputStream, aVar.f1548f);
                m2485a(byteArrayOutputStream, aVar.f1549g);
                m2485a(byteArrayOutputStream, aVar.f1550h);
                m2485a(byteArrayOutputStream, aVar.f1551i);
                m2485a(byteArrayOutputStream, aVar.f1552j);
                m2485a(byteArrayOutputStream, aVar.f1553k);
                m2485a(byteArrayOutputStream, aVar.f1554l);
                m2485a(byteArrayOutputStream, aVar.f1555m);
                m2485a(byteArrayOutputStream, aVar.f1556n);
                m2485a(byteArrayOutputStream, aVar.f1557o);
                m2485a(byteArrayOutputStream, aVar.f1558p);
                m2485a(byteArrayOutputStream, aVar.f1559q);
                m2485a(byteArrayOutputStream, aVar.f1560r);
                m2485a(byteArrayOutputStream, aVar.f1561s);
                m2485a(byteArrayOutputStream, aVar.f1562t);
                m2485a(byteArrayOutputStream, aVar.f1563u);
                m2485a(byteArrayOutputStream, aVar.f1564v);
                m2485a(byteArrayOutputStream, aVar.f1565w);
                m2485a(byteArrayOutputStream, aVar.f1566x);
                m2485a(byteArrayOutputStream, aVar.f1567y);
                m2485a(byteArrayOutputStream, aVar.f1568z);
                m2485a(byteArrayOutputStream, aVar.f1542A);
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                new String(byteArray);
                byte[] bArrM2491b = m2491b(C0729iu.m2669b(byteArray));
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
                return bArrM2491b;
            } catch (Throwable th2) {
                th = th2;
                try {
                    C0756ju.m2870a(th, "CI", "gzx");
                    return null;
                } finally {
                    if (byteArrayOutputStream != null) {
                        try {
                            byteArrayOutputStream.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                }
            }
        } catch (Throwable th4) {
            th = th4;
            byteArrayOutputStream = null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2485a(ByteArrayOutputStream byteArrayOutputStream, String str) {
        if (!TextUtils.isEmpty(str)) {
            C0729iu.m2660a(byteArrayOutputStream, str.getBytes().length > 255 ? (byte) -1 : (byte) str.getBytes().length, C0729iu.m2664a(str));
        } else {
            C0729iu.m2660a(byteArrayOutputStream, (byte) 0, new byte[0]);
        }
    }

    /* JADX INFO: renamed from: b */
    private static a m2488b(Context context, boolean z, boolean z2) {
        a aVar = new a((byte) 0);
        aVar.f1543a = C0720il.m2534k();
        aVar.f1544b = C0720il.m2527h();
        String strM2524f = C0720il.m2524f(context);
        if (strM2524f == null) {
            strM2524f = "";
        }
        aVar.f1545c = strM2524f;
        aVar.f1546d = C0716ih.m2411c(context);
        aVar.f1547e = Build.MODEL;
        aVar.f1548f = Build.MANUFACTURER;
        aVar.f1549g = Build.DEVICE;
        aVar.f1550h = C0716ih.m2409b(context);
        aVar.f1551i = C0716ih.m2413d(context);
        aVar.f1552j = String.valueOf(Build.VERSION.SDK_INT);
        aVar.f1553k = C0720il.m2539n();
        aVar.f1554l = C0720il.m2538m(context);
        StringBuilder sb = new StringBuilder();
        sb.append(C0720il.m2531j(context));
        aVar.f1555m = sb.toString();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(C0720il.m2529i(context));
        aVar.f1556n = sb2.toString();
        aVar.f1557o = C0720il.m2549s(context);
        aVar.f1558p = C0720il.m2528h(context);
        aVar.f1559q = "";
        aVar.f1560r = "";
        if (z) {
            aVar.f1561s = "";
            aVar.f1562t = "";
        } else {
            String[] strArrM2530i = C0720il.m2530i();
            aVar.f1561s = strArrM2530i[0];
            aVar.f1562t = strArrM2530i[1];
        }
        aVar.f1565w = C0720il.m2506a();
        String strM2507a = C0720il.m2507a(context);
        if (!TextUtils.isEmpty(strM2507a)) {
            aVar.f1566x = strM2507a;
        } else {
            aVar.f1566x = "";
        }
        aVar.f1567y = "aid=" + C0720il.m2525g();
        if ((z2 && C0744ji.f1810d) || C0744ji.f1811e) {
            String strM2522e = C0720il.m2522e(context);
            if (!TextUtils.isEmpty(strM2522e)) {
                aVar.f1567y += "|oaid=" + strM2522e;
            }
        }
        String strM2532j = C0720il.m2532j();
        if (!TextUtils.isEmpty(strM2532j)) {
            aVar.f1567y += "|multiImeis=" + strM2532j;
        }
        String strM2537m = C0720il.m2537m();
        if (!TextUtils.isEmpty(strM2537m)) {
            aVar.f1567y += "|meid=" + strM2537m;
        }
        aVar.f1567y += "|serial=" + C0720il.m2523f();
        String strM2514b = C0720il.m2514b();
        if (!TextUtils.isEmpty(strM2514b)) {
            aVar.f1567y += "|adiuExtras=" + strM2514b;
        }
        aVar.f1567y += "|storage=" + C0720il.m2541o() + "|ram=" + C0720il.m2547r(context) + "|arch=" + C0720il.m2543p();
        String strM2851b = C0755jt.m2853a().m2851b();
        if (!TextUtils.isEmpty(strM2851b)) {
            aVar.f1568z = strM2851b;
        } else {
            aVar.f1568z = "";
        }
        if (z) {
            String strM2729a = C0734iz.m2724a(context).m2729a();
            if (!TextUtils.isEmpty(strM2729a)) {
                aVar.f1542A = strM2729a;
            }
        }
        return aVar;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ik$a */
    /* JADX INFO: compiled from: ClientInfo.java */
    private static class a {

        /* JADX INFO: renamed from: A */
        String f1542A;

        /* JADX INFO: renamed from: a */
        String f1543a;

        /* JADX INFO: renamed from: b */
        String f1544b;

        /* JADX INFO: renamed from: c */
        String f1545c;

        /* JADX INFO: renamed from: d */
        String f1546d;

        /* JADX INFO: renamed from: e */
        String f1547e;

        /* JADX INFO: renamed from: f */
        String f1548f;

        /* JADX INFO: renamed from: g */
        String f1549g;

        /* JADX INFO: renamed from: h */
        String f1550h;

        /* JADX INFO: renamed from: i */
        String f1551i;

        /* JADX INFO: renamed from: j */
        String f1552j;

        /* JADX INFO: renamed from: k */
        String f1553k;

        /* JADX INFO: renamed from: l */
        String f1554l;

        /* JADX INFO: renamed from: m */
        String f1555m;

        /* JADX INFO: renamed from: n */
        String f1556n;

        /* JADX INFO: renamed from: o */
        String f1557o;

        /* JADX INFO: renamed from: p */
        String f1558p;

        /* JADX INFO: renamed from: q */
        String f1559q;

        /* JADX INFO: renamed from: r */
        String f1560r;

        /* JADX INFO: renamed from: s */
        String f1561s;

        /* JADX INFO: renamed from: t */
        String f1562t;

        /* JADX INFO: renamed from: u */
        String f1563u;

        /* JADX INFO: renamed from: v */
        String f1564v;

        /* JADX INFO: renamed from: w */
        String f1565w;

        /* JADX INFO: renamed from: x */
        String f1566x;

        /* JADX INFO: renamed from: y */
        String f1567y;

        /* JADX INFO: renamed from: z */
        String f1568z;

        private a() {
        }

        /* synthetic */ a(byte b) {
            this();
        }
    }
}
