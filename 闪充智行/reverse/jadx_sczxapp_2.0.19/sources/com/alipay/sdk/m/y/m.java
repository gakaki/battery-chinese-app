package com.alipay.sdk.m.y;

import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class m {
    public static final String a = "resultStatus";
    public static final String b = "memo";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f351c = "result";
    public static final String d = "externalSdkData";

    public static Map<String, String> a(com.alipay.sdk.m.w.a aVar, String str) {
        Map<String, String> mapA = a();
        try {
            return a(str);
        } catch (Throwable th) {
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.q, th);
            return mapA;
        }
    }

    public static String b(String str, String str2) {
        String strSubstring = null;
        try {
            for (String str3 : str.split(j.b)) {
                String[] strArrSplit = str3.split("=", 2);
                if (strArrSplit.length == 2) {
                    String strTrim = strArrSplit[0].trim();
                    String strTrim2 = strArrSplit[1].trim();
                    if (TextUtils.equals(strTrim, str2)) {
                        strSubstring = strTrim2.substring(1, strTrim2.length() - 1);
                    }
                }
            }
            return strSubstring;
        } catch (Throwable th) {
            f.a(th);
            return strSubstring;
        }
    }

    public static String c(String str, String str2) {
        String str3 = str2 + "={";
        return str.substring(str.indexOf(str3) + str3.length(), str.lastIndexOf("}"));
    }

    public static Map<String, String> a() {
        com.alipay.sdk.m.l.c cVarA = com.alipay.sdk.m.l.c.a(com.alipay.sdk.m.l.c.CANCELED.b());
        HashMap map = new HashMap();
        map.put(a, Integer.toString(cVarA.b()));
        map.put(b, cVarA.a());
        map.put("result", "");
        return map;
    }

    public static Map<String, String> a(String str) {
        String[] strArrSplit = str.split(j.b);
        HashMap map = new HashMap();
        for (String str2 : strArrSplit) {
            String strSubstring = str2.substring(0, str2.indexOf("={"));
            map.put(strSubstring, c(str2, strSubstring));
        }
        return map;
    }

    public static String a(String str, String str2) {
        try {
            Matcher matcher = Pattern.compile("(^|;)" + str2 + "=\\{([^}]*?)\\}").matcher(str);
            return matcher.find() ? matcher.group(2) : Operators.CONDITION_IF_STRING;
        } catch (Throwable th) {
            f.a(th);
            return Operators.CONDITION_IF_STRING;
        }
    }
}
