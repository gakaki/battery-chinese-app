package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.s.ca;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: NetReuestParam.java */
/* JADX INFO: loaded from: classes.dex */
public final class cw {
    private static final String a = ci.c("SRFZHZUVZT3BOa0ZiemZRQQ");
    private static final String b = ci.c("FbGJzX3Nkaw");
    private static final String c = ci.c("SWjJuYVh2eEMwSzVmNklFSmh0UXpVb2xtOVM4eU9Ua3E");
    private static final String d = ci.c("FQU5EU0RLMTA");
    private static final String e = ci.c("FMTAw");
    private static boolean f = false;
    private String g = "";

    public static ca.a a() {
        return new ca.a() { // from class: com.amap.api.col.s.cw.1
            private cw a = new cw();

            @Override // com.amap.api.col.s.ca.a
            public final dz a(byte[] bArr, Map<String, String> map) {
                return new ds(bArr, map);
            }

            @Override // com.amap.api.col.s.ca.a
            public final String a() {
                return cw.c();
            }

            @Override // com.amap.api.col.s.ca.a
            public final String a(Context context, String str) {
                return cw.a(context, str);
            }

            @Override // com.amap.api.col.s.ca.a
            public final Map<String, String> b() {
                return this.a.b();
            }

            @Override // com.amap.api.col.s.ca.a
            public final String a(String str, String str2, String str3, String str4) {
                return this.a.a(str, str2, str3, str4);
            }
        };
    }

    public static String a(Context context, String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optInt(ci.c("UY29kZQ")) != 1) {
                return "";
            }
            String strOptString = new JSONObject(jSONObject.optString(ci.c("FZGF0YQ"))).optString(ci.c("FYWRpdQ"));
            if (TextUtils.isEmpty(strOptString)) {
                return "";
            }
            cx.a(strOptString);
            cs.a(context).a(strOptString);
            return strOptString;
        } catch (JSONException e2) {
            e2.printStackTrace();
            return "";
        }
    }

    public final synchronized Map<String, String> b() {
        if (f) {
            return null;
        }
        f = true;
        HashMap map = new HashMap();
        map.put(ci.c("FZW50"), ci.c("FMg"));
        StringBuilder sb = new StringBuilder();
        sb.append(ci.c("SY2hhbm5lbD0"));
        sb.append(b);
        sb.append(ci.c("SJmRpdj0"));
        sb.append(d);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(b);
        stringBuffer.append(d);
        stringBuffer.append(ci.c("FQA"));
        stringBuffer.append(c);
        String strA = cz.a(stringBuffer.toString());
        sb.append(ci.c("FJnNpZ249"));
        sb.append(strA.toUpperCase(Locale.US));
        sb.append(ci.c("SJm91dHB1dD1qc29u") + "\u0000");
        map.put(ci.c("FaW4"), cu.a(dp.a(sb.toString().getBytes(), a.getBytes())));
        map.put(ci.c("Sa2V5dA"), e);
        return map;
    }

    private String d() {
        if (!TextUtils.isEmpty(this.g)) {
            return this.g;
        }
        String strA = cb.a("TUpJaVFGNk5LXHtSX1ZwQlRiV1VVZmtYWU1haV1hYWHCiXJtZcKLdmp8wpFewo1/wphwwoFzZmR8aWp6X2k6XsKDwoF+WGbChGdAScKLwoVXfmNxYEvCjcKLSG7CjGNvwoZtVFZ7WMKXYMKfwo5dZcKHfzZXUG85X0hNOVJrb2U8ZlJGW8KCe8KOV8KQWllrcGrCjcKIT25lUHPCicKGVsKKeG5fwp56XsKbc8KJbUVYR0pqU09gfE5/WT5YeHNAwoDCh1Z4V8KQT3JQYmxQbcKYwpFxdG/Ci3rCmMKQwop+YVbCmWFxwpxBdW07Zjp/ODlAbcKEY1pQwoJowohbV1VmV1laWmtcYGbClXfCk2NvesKdwohdWFnCol/CjWTCmMKicG1ENnAvPFtpcXtfclhfXsKAwolgRWNbS29OwpFafV3CkMKLTcKCwolrU3DCmGnCmX9wdsKPcXDCg3LCnFpGcDVTeTxNWW07bXJePVRfQn3ChGNraFhbwpNcwpXChMKNaFVjeVF8wojChm9YbmvChGDCmHvChGVQWjo0Z3o9djleOztWcVxSfWE9woLChkZdcGTCgVzCjMKUVE12wpV5bcKVwprCnntZworCgsKfwpHCksKnwpHClURURW9YaDtwXU1bck5YX3hSVFZUYlxKWFlua1xeYm9jU8KDa3ZrwpZ5am9Za3jCknR3fA");
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < strA.length(); i++) {
            stringBuffer.append((char) (strA.charAt(i) - (i % 48)));
        }
        String string = stringBuffer.toString();
        StringBuffer stringBuffer2 = new StringBuffer();
        for (int i2 = 0; i2 < string.length() / 2; i2++) {
            stringBuffer2.append((char) ((string.charAt(i2) + string.charAt((string.length() - 1) - i2)) / 2));
        }
        String string2 = stringBuffer2.toString();
        this.g = string2;
        return string2;
    }

    public final String a(String str, String str2, String str3, String str4) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ci.c("LdGlk"), str);
            jSONObject.put(ci.c("FZGl1"), str2);
            jSONObject.put(ci.c("AZGl1Mg"), str3);
            jSONObject.put(ci.c("EZGl1Mw"), str4);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        String string = jSONObject.toString();
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        String strA = cz.a();
        if (!TextUtils.isEmpty(strA)) {
            String strA2 = cu.a(dp.a((string + "\u0000").getBytes(), strA.getBytes()));
            if (!TextUtils.isEmpty(strA2)) {
                try {
                    return ci.c("Fa2V5PQ") + URLEncoder.encode(cu.a(cy.a(strA.getBytes("utf-8"), cy.a(d())))) + ci.c("SJmRhdGE9") + URLEncoder.encode(strA2);
                } catch (Throwable th2) {
                    th2.printStackTrace();
                }
            }
        }
        return null;
    }

    public static String c() {
        return cx.a();
    }
}
