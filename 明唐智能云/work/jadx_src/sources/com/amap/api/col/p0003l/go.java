package com.amap.api.col.p0003l;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p0003l.fm;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: NetReuestParam.java */
/* JADX INFO: loaded from: classes.dex */
public final class go {
    private static final String a = fv.c("SRFZHZUVZT3BOa0ZiemZRQQ");
    private static final String b = fv.c("FbGJzX3Nkaw");
    private static final String c = fv.c("SWjJuYVh2eEMwSzVmNklFSmh0UXpVb2xtOVM4eU9Ua3E");
    private static final String d = fv.c("FQU5EU0RLMTA");
    private static final String e = fv.c("FMTAw");
    private static boolean f = false;
    private String g = "";

    public static fm.a a() {
        return new fm.a() { // from class: com.amap.api.col.3l.go.1
            private go a = new go();

            @Override // com.amap.api.col.3l.fm.a
            public final id a(byte[] bArr, Map<String, String> map) {
                return new hv(bArr, map);
            }

            @Override // com.amap.api.col.3l.fm.a
            public final String a() {
                return go.c();
            }

            @Override // com.amap.api.col.3l.fm.a
            public final String a(Context context, String str) {
                return go.a(context, str);
            }

            @Override // com.amap.api.col.3l.fm.a
            public final Map<String, String> b() {
                return this.a.b();
            }

            @Override // com.amap.api.col.3l.fm.a
            public final String a(String str, String str2, String str3, String str4) {
                return this.a.a(str, str2, str3, str4);
            }
        };
    }

    public static String a(Context context, String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optInt(fv.c("UY29kZQ")) != 1) {
                return "";
            }
            String strOptString = new JSONObject(jSONObject.optString(fv.c("FZGF0YQ"))).optString(fv.c("FYWRpdQ"));
            if (TextUtils.isEmpty(strOptString)) {
                return "";
            }
            gp.a(strOptString);
            gk.a(context).a(strOptString);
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
        map.put(fv.c("FZW50"), fv.c("FMg"));
        StringBuilder sb = new StringBuilder();
        sb.append(fv.c("SY2hhbm5lbD0"));
        sb.append(b);
        sb.append(fv.c("SJmRpdj0"));
        sb.append(d);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(b);
        stringBuffer.append(d);
        stringBuffer.append(fv.c("FQA"));
        stringBuffer.append(c);
        String strA = gr.a(stringBuffer.toString());
        sb.append(fv.c("FJnNpZ249"));
        sb.append(strA.toUpperCase(Locale.US));
        sb.append(fv.c("SJm91dHB1dD1qc29u") + "\u0000");
        map.put(fv.c("FaW4"), gm.a(hs.a(sb.toString().getBytes(), a.getBytes())));
        map.put(fv.c("Sa2V5dA"), e);
        return map;
    }

    private String d() {
        if (!TextUtils.isEmpty(this.g)) {
            return this.g;
        }
        String strA = fn.a("TUpJaVFGNk5LXHtSX1ZwQlRiV1VVZmtYWU1haV1hYWHCiXJtZcKLdmp8wpFewo1/wphwwoFzZmR8aWp6X2k6XsKDwoF+WGbChGdAScKLwoVXfmNxYEvCjcKLSG7CjGNvwoZtVFZ7WMKXYMKfwo5dZcKHfzZXUG85X0hNOVJrb2U8ZlJGW8KCe8KOV8KQWllrcGrCjcKIT25lUHPCicKGVsKKeG5fwp56XsKbc8KJbUVYR0pqU09gfE5/WT5YeHNAwoDCh1Z4V8KQT3JQYmxQbcKYwpFxdG/Ci3rCmMKQwop+YVbCmWFxwpxBdW07Zjp/ODlAbcKEY1pQwoJowohbV1VmV1laWmtcYGbClXfCk2NvesKdwohdWFnCol/CjWTCmMKicG1ENnAvPFtpcXtfclhfXsKAwolgRWNbS29OwpFafV3CkMKLTcKCwolrU3DCmGnCmX9wdsKPcXDCg3LCnFpGcDVTeTxNWW07bXJePVRfQn3ChGNraFhbwpNcwpXChMKNaFVjeVF8wojChm9YbmvChGDCmHvChGVQWjo0Z3o9djleOztWcVxSfWE9woLChkZdcGTCgVzCjMKUVE12wpV5bcKVwprCnntZworCgsKfwpHCksKnwpHClURURW9YaDtwXU1bck5YX3hSVFZUYlxKWFlua1xeYm9jU8KDa3ZrwpZ5am9Za3jCknR3fA");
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
            jSONObject.put(fv.c("LdGlk"), str);
            jSONObject.put(fv.c("FZGl1"), str2);
            jSONObject.put(fv.c("AZGl1Mg"), str3);
            jSONObject.put(fv.c("EZGl1Mw"), str4);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        String string = jSONObject.toString();
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        String strA = gr.a();
        if (!TextUtils.isEmpty(strA)) {
            String strA2 = gm.a(hs.a((string + "\u0000").getBytes(), strA.getBytes()));
            if (!TextUtils.isEmpty(strA2)) {
                try {
                    return fv.c("Fa2V5PQ") + URLEncoder.encode(gm.a(gq.a(strA.getBytes("utf-8"), gq.a(d())))) + fv.c("SJmRhdGE9") + URLEncoder.encode(strA2);
                } catch (Throwable th2) {
                    th2.printStackTrace();
                }
            }
        }
        return null;
    }

    public static String c() {
        return gp.a();
    }
}
