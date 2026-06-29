package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gz */
/* JADX INFO: compiled from: StatisticsUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0680gz {

    /* JADX INFO: renamed from: a */
    static C0801ll f1175a;

    /* JADX INFO: renamed from: a */
    public static void m2184a(Context context, String str, long j, boolean z) {
        try {
            String strM2182a = m2182a(str, j, z);
            if (strM2182a != null && strM2182a.length() > 0) {
                if (f1175a == null) {
                    f1175a = new C0801ll(context, "sea", "9.7.2", "O002");
                }
                f1175a.m3200a(strM2182a);
                C0802lm.m3205a(f1175a, context);
            }
        } catch (Throwable th) {
            C0644fq.m1911a(th, "StatisticsUtil", "recordResponseAction");
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2182a(String str, long j, boolean z) {
        try {
            return "{\"RequestPath\":\"" + str + "\",\"ResponseTime\":" + j + ",\"Success\":" + z + Operators.BLOCK_END_STR;
        } catch (Throwable th) {
            C0644fq.m1911a(th, "StatisticsUtil", "generateNetWorkResponseStatisticsEntity");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2186a(String str, String str2, AMapException aMapException) {
        if (str != null) {
            String errorType = aMapException.getErrorType();
            String strM2181a = m2181a(aMapException);
            if (strM2181a == null || strM2181a.length() <= 0) {
                return;
            }
            C0759jx.m2889a(C0643fp.m1895a(true), str, errorType, str2, strM2181a);
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2181a(AMapException aMapException) {
        if (aMapException == null) {
            return null;
        }
        if (aMapException.getErrorLevel() == 0) {
            int errorCode = aMapException.getErrorCode();
            if (errorCode == 0) {
                return "4";
            }
            int iPow = (int) Math.pow(10.0d, Math.floor(Math.log10(errorCode)));
            return String.valueOf((errorCode % iPow) + (iPow * 4));
        }
        StringBuilder sb = new StringBuilder();
        sb.append(aMapException.getErrorCode());
        return sb.toString();
    }

    /* JADX INFO: renamed from: a */
    public static void m2185a(Context context, String str, boolean z) {
        try {
            String strM2183a = m2183a(str, z);
            if (strM2183a != null && strM2183a.length() > 0) {
                C0801ll c0801ll = new C0801ll(context, "sea", "9.7.2", "O006");
                c0801ll.m3200a(strM2183a);
                C0802lm.m3205a(c0801ll, context);
            }
        } catch (Throwable th) {
            C0644fq.m1911a(th, "StatisticsUtil", "recordResponseAction");
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2183a(String str, boolean z) {
        String strSubstring;
        try {
            strSubstring = "";
            int iIndexOf = str.indexOf(Operators.CONDITION_IF_STRING);
            int length = str.length();
            if (iIndexOf > 0) {
                String strSubstring2 = str.substring(0, iIndexOf);
                int i = iIndexOf + 1;
                strSubstring = i < length ? str.substring(i) : "";
                str = strSubstring2;
            }
            return "{\"RequestPath\":\"" + str + "\",\"RequestParm\":\"" + strSubstring + "\",\"IsCacheRequest\":" + z + Operators.BLOCK_END_STR;
        } catch (Throwable th) {
            C0644fq.m1911a(th, "StatisticsUtil", "generateNetWorkResponseStatisticsEntity");
            return null;
        }
    }
}
