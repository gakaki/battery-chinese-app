package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.col.s.dq;
import java.io.InputStream;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: Utils.java */
/* JADX INFO: loaded from: classes.dex */
public final class eh {
    public static void a(Context context, eb ebVar, String str, int i, int i2, String str2) {
        ebVar.a = dd.c(context, str);
        ebVar.d = i;
        ebVar.b = i2;
        ebVar.c = str2;
    }

    public static eb a(WeakReference<eb> weakReference) {
        if (weakReference == null || weakReference.get() == null) {
            weakReference = new WeakReference<>(new eb());
        }
        return weakReference.get();
    }

    static byte[] a(dq dqVar, String str) {
        dq.b bVarA;
        byte[] bArr = new byte[0];
        InputStream inputStream = null;
        try {
            bVarA = dqVar.a(str);
            if (bVarA == null) {
                if (bVarA != null) {
                    try {
                        bVarA.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                return bArr;
            }
            try {
                InputStream inputStreamA = bVarA.a();
                if (inputStreamA == null) {
                    if (inputStreamA != null) {
                        try {
                            inputStreamA.close();
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                    }
                    if (bVarA != null) {
                        try {
                            bVarA.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                    return bArr;
                }
                bArr = new byte[inputStreamA.available()];
                inputStreamA.read(bArr);
                if (inputStreamA != null) {
                    try {
                        inputStreamA.close();
                    } catch (Throwable th4) {
                        th4.printStackTrace();
                    }
                }
                if (bVarA != null) {
                    try {
                        bVarA.close();
                    } catch (Throwable th5) {
                        th5.printStackTrace();
                    }
                }
                return bArr;
            } catch (Throwable th6) {
                th = th6;
                try {
                    df.c(th, "sui", "rdS");
                    if (0 != 0) {
                        try {
                            inputStream.close();
                        } catch (Throwable th7) {
                            th7.printStackTrace();
                        }
                    }
                    if (bVarA != null) {
                        try {
                            bVarA.close();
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
            bVarA = null;
        }
    }

    public static String a() {
        return ci.a(System.currentTimeMillis());
    }

    public static String a(Context context, ch chVar) {
        StringBuilder sb = new StringBuilder();
        try {
            String strE = ca.e();
            sb.append("\"sim\":\"");
            sb.append(strE);
            sb.append("\",\"sdkversion\":\"");
            sb.append(chVar.d());
            sb.append("\",\"product\":\"");
            sb.append(chVar.b());
            sb.append("\",\"ed\":\"");
            sb.append(chVar.e());
            sb.append("\",\"nt\":\"");
            sb.append(ca.c(context));
            sb.append("\",\"np\":\"");
            sb.append(ca.b(context));
            sb.append("\",\"mnc\":\"");
            sb.append(ca.d());
            sb.append("\",\"ant\":\"");
            sb.append(ca.d(context));
            sb.append("\"");
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }

    public static String a(String str, String str2, int i, String str3, String str4) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        stringBuffer.append(",\"timestamp\":\"");
        stringBuffer.append(str2);
        stringBuffer.append("\",\"et\":\"");
        stringBuffer.append(i);
        stringBuffer.append("\",\"classname\":\"");
        stringBuffer.append(str3);
        stringBuffer.append("\",");
        stringBuffer.append("\"detail\":\"");
        stringBuffer.append(str4);
        stringBuffer.append("\"");
        return stringBuffer.toString();
    }
}
