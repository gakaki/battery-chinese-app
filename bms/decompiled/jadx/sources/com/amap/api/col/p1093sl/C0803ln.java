package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0781ks;
import io.dcloud.common.util.JSUtil;
import java.io.InputStream;
import java.lang.ref.WeakReference;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ln */
/* JADX INFO: compiled from: Utils.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0803ln {
    /* JADX INFO: renamed from: a */
    public static void m3216a(Context context, C0796lg c0796lg, String str, int i, int i2, String str2) {
        c0796lg.f2199a = C0757jv.m2883c(context, str);
        c0796lg.f2202d = i;
        c0796lg.f2200b = i2;
        c0796lg.f2201c = str2;
    }

    /* JADX INFO: renamed from: a */
    public static C0796lg m3211a(WeakReference<C0796lg> weakReference) {
        if (weakReference == null || weakReference.get() == null) {
            weakReference = new WeakReference<>(new C0796lg());
        }
        return weakReference.get();
    }

    /* JADX INFO: renamed from: a */
    static byte[] m3217a(C0781ks c0781ks, String str) {
        C0781ks.b bVarM3023a;
        byte[] bArr = new byte[0];
        InputStream inputStream = null;
        try {
            bVarM3023a = c0781ks.m3023a(str);
            if (bVarM3023a == null) {
                if (bVarM3023a != null) {
                    try {
                        bVarM3023a.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                return bArr;
            }
            try {
                InputStream inputStreamM3037a = bVarM3023a.m3037a();
                if (inputStreamM3037a == null) {
                    if (inputStreamM3037a != null) {
                        try {
                            inputStreamM3037a.close();
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                    }
                    if (bVarM3023a != null) {
                        try {
                            bVarM3023a.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                    return bArr;
                }
                bArr = new byte[inputStreamM3037a.available()];
                inputStreamM3037a.read(bArr);
                if (inputStreamM3037a != null) {
                    try {
                        inputStreamM3037a.close();
                    } catch (Throwable th4) {
                        th4.printStackTrace();
                    }
                }
                if (bVarM3023a != null) {
                    try {
                        bVarM3023a.close();
                    } catch (Throwable th5) {
                        th5.printStackTrace();
                    }
                }
                return bArr;
            } catch (Throwable th6) {
                th = th6;
                try {
                    C0759jx.m2895c(th, "sui", "rdS");
                    if (0 != 0) {
                        try {
                            inputStream.close();
                        } catch (Throwable th7) {
                            th7.printStackTrace();
                        }
                    }
                    if (bVarM3023a != null) {
                        try {
                            bVarM3023a.close();
                        } catch (Throwable th8) {
                            th8.printStackTrace();
                        }
                    }
                    return bArr;
                } finally {
                }
            }
        } catch (Throwable th9) {
            th = th9;
            bVarM3023a = null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m3212a() {
        return C0729iu.m2652a(System.currentTimeMillis());
    }

    /* JADX INFO: renamed from: a */
    public static String m3213a(Context context, C0728it c0728it) {
        StringBuilder sb = new StringBuilder();
        try {
            String strM2521e = C0720il.m2521e();
            sb.append("\"sim\":\"");
            sb.append(strM2521e);
            sb.append("\",\"sdkversion\":\"");
            sb.append(c0728it.m2636c());
            sb.append("\",\"product\":\"");
            sb.append(c0728it.m2633a());
            sb.append("\",\"ed\":\"");
            sb.append(c0728it.m2637d());
            sb.append("\",\"nt\":\"");
            sb.append(C0720il.m2517c(context));
            sb.append("\",\"np\":\"");
            sb.append(C0720il.m2515b(context));
            sb.append("\",\"mnc\":\"");
            sb.append(C0720il.m2520d());
            sb.append("\",\"ant\":\"");
            sb.append(C0720il.m2519d(context));
            sb.append(JSUtil.QUOTE);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: a */
    public static String m3214a(String str, String str2, int i, String str3, String str4) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str).append(",\"timestamp\":\"");
        stringBuffer.append(str2);
        stringBuffer.append("\",\"et\":\"");
        stringBuffer.append(i);
        stringBuffer.append("\",\"classname\":\"");
        stringBuffer.append(str3);
        stringBuffer.append("\",\"detail\":\"");
        stringBuffer.append(str4);
        stringBuffer.append(JSUtil.QUOTE);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    public static String m3215a(String str, String str2, String str3, String str4) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str).append(",\"timestamp\":\"");
        stringBuffer.append(str2);
        stringBuffer.append("\",\"et\":\"1\",\"classname\":\"");
        stringBuffer.append(str3);
        stringBuffer.append("\",\"detail\":\"");
        stringBuffer.append(str4);
        stringBuffer.append(JSUtil.QUOTE);
        return stringBuffer.toString();
    }
}
