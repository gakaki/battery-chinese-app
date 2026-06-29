package com.alipay.sdk.m.y;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class j {
    public static final String a = "pref_trade_token";
    public static final String b = ";";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f349c = "result={";
    public static final String d = "}";
    public static final String e = "trade_token=\"";
    public static final String f = "\"";
    public static final String g = "trade_token=";

    public static void a(com.alipay.sdk.m.w.a aVar, Context context, String str) {
        try {
            String strA = a(str);
            f.b(com.alipay.sdk.m.n.a.B, "trade token: " + strA);
            if (TextUtils.isEmpty(strA)) {
                return;
            }
            k.b(aVar, context, a, strA);
        } catch (Throwable th) {
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.I, th);
            f.a(th);
        }
    }

    public static String a(String str) {
        String strSubstring = null;
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        String[] strArrSplit = str.split(b);
        for (int i = 0; i < strArrSplit.length; i++) {
            if (strArrSplit[i].startsWith(f349c) && strArrSplit[i].endsWith("}")) {
                String[] strArrSplit2 = strArrSplit[i].substring(8, r3.length() - 1).split(com.alipay.sdk.m.w.a.p);
                int i2 = 0;
                while (true) {
                    if (i2 >= strArrSplit2.length) {
                        break;
                    }
                    if (strArrSplit2[i2].startsWith(e) && strArrSplit2[i2].endsWith("\"")) {
                        strSubstring = strArrSplit2[i2].substring(13, r1.length() - 1);
                        break;
                    }
                    if (strArrSplit2[i2].startsWith(g)) {
                        strSubstring = strArrSplit2[i2].substring(12);
                        break;
                    }
                    i2++;
                }
            }
        }
        return strSubstring;
    }

    public static String a(com.alipay.sdk.m.w.a aVar, Context context) {
        String strA = k.a(aVar, context, a, "");
        f.b(com.alipay.sdk.m.n.a.B, "get trade token: " + strA);
        return strA;
    }
}
