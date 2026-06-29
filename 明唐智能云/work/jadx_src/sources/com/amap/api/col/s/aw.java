package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.xiaomi.mipush.sdk.Constants;
import org.android.agoo.message.MessageService;

/* JADX INFO: compiled from: StatisticsUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class aw {
    static ef a;

    public static void a(Context context, String str, long j, boolean z) {
        try {
            String strA = a(str, j, z);
            if (strA != null && strA.length() > 0) {
                if (a == null) {
                    a = new ef(context, "sea", "9.7.0", "O002");
                }
                a.a(strA);
                eg.a(a, context);
            }
        } catch (Throwable th) {
            n.a(th, "StatisticsUtil", "recordResponseAction");
        }
    }

    private static String a(String str, long j, boolean z) {
        try {
            return "{\"RequestPath\":\"" + str + "\"" + Constants.ACCEPT_TIME_SEPARATOR_SP + "\"ResponseTime\":" + j + Constants.ACCEPT_TIME_SEPARATOR_SP + "\"Success\":" + z + "}";
        } catch (Throwable th) {
            n.a(th, "StatisticsUtil", "generateNetWorkResponseStatisticsEntity");
            return null;
        }
    }

    public static void a(String str, String str2, AMapException aMapException) {
        if (str != null) {
            String errorType = aMapException.getErrorType();
            String strA = a(aMapException);
            if (strA == null || strA.length() <= 0) {
                return;
            }
            df.a(m.a(true), str, errorType, str2, strA);
        }
    }

    private static String a(AMapException aMapException) {
        if (aMapException == null) {
            return null;
        }
        if (aMapException.getErrorLevel() == 0) {
            int errorCode = aMapException.getErrorCode();
            if (errorCode == 0) {
                return MessageService.MSG_ACCS_READY_REPORT;
            }
            int iPow = (int) Math.pow(10.0d, Math.floor(Math.log10(errorCode)));
            return String.valueOf((errorCode % iPow) + (iPow * 4));
        }
        StringBuilder sb = new StringBuilder();
        sb.append(aMapException.getErrorCode());
        return sb.toString();
    }

    public static void a(Context context, String str, boolean z) {
        try {
            String strA = a(str, z);
            if (strA != null && strA.length() > 0) {
                ef efVar = new ef(context, "sea", "9.7.0", "O006");
                efVar.a(strA);
                eg.a(efVar, context);
            }
        } catch (Throwable th) {
            n.a(th, "StatisticsUtil", "recordResponseAction");
        }
    }

    private static String a(String str, boolean z) {
        String strSubstring;
        try {
            strSubstring = "";
            int iIndexOf = str.indexOf("?");
            int length = str.length();
            if (iIndexOf > 0) {
                String strSubstring2 = str.substring(0, iIndexOf);
                int i = iIndexOf + 1;
                strSubstring = i < length ? str.substring(i) : "";
                str = strSubstring2;
            }
            return "{\"RequestPath\":\"" + str + "\"" + Constants.ACCEPT_TIME_SEPARATOR_SP + "\"RequestParm\":\"" + strSubstring + "\"" + Constants.ACCEPT_TIME_SEPARATOR_SP + "\"IsCacheRequest\":" + z + "}";
        } catch (Throwable th) {
            n.a(th, "StatisticsUtil", "generateNetWorkResponseStatisticsEntity");
            return null;
        }
    }
}
