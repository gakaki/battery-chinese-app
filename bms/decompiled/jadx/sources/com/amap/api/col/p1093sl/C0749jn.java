package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0720il;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jn */
/* JADX INFO: compiled from: NetReuestParam.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0749jn {

    /* JADX INFO: renamed from: a */
    private static final String f1842a = C0729iu.m2670c("SRFZHZUVZT3BOa0ZiemZRQQ");

    /* JADX INFO: renamed from: b */
    private static final String f1843b = C0729iu.m2670c("FbGJzX3Nkaw");

    /* JADX INFO: renamed from: c */
    private static final String f1844c = C0729iu.m2670c("SWjJuYVh2eEMwSzVmNklFSmh0UXpVb2xtOVM4eU9Ua3E");

    /* JADX INFO: renamed from: d */
    private static final String f1845d = C0729iu.m2670c("FQU5EU0RLMTA");

    /* JADX INFO: renamed from: e */
    private static final String f1846e = C0729iu.m2670c("FMTAw");

    /* JADX INFO: renamed from: f */
    private static boolean f1847f = false;

    /* JADX INFO: renamed from: g */
    private String f1848g = "";

    /* JADX INFO: renamed from: a */
    public static C0720il.a m2828a() {
        return new C0720il.a() { // from class: com.amap.api.col.3sl.jn.1

            /* JADX INFO: renamed from: a */
            private C0749jn f1849a = new C0749jn();

            @Override // com.amap.api.col.p1093sl.C0720il.a
            /* JADX INFO: renamed from: a */
            public final AbstractC0792lc mo2557a(byte[] bArr, Map<String, String> map) {
                return new C0783ku(bArr, map);
            }

            @Override // com.amap.api.col.p1093sl.C0720il.a
            /* JADX INFO: renamed from: a */
            public final String mo2558a() {
                return C0749jn.m2830c();
            }

            @Override // com.amap.api.col.p1093sl.C0720il.a
            /* JADX INFO: renamed from: a */
            public final String mo2559a(Context context, String str) {
                return C0749jn.m2829a(context, str);
            }

            @Override // com.amap.api.col.p1093sl.C0720il.a
            /* JADX INFO: renamed from: b */
            public final Map<String, String> mo2561b() {
                return this.f1849a.m2833b();
            }

            @Override // com.amap.api.col.p1093sl.C0720il.a
            /* JADX INFO: renamed from: a */
            public final String mo2560a(String str, String str2, String str3, String str4) {
                return this.f1849a.m2832a(str, str2, str3, str4);
            }
        };
    }

    /* JADX INFO: renamed from: a */
    public static String m2829a(Context context, String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optInt(C0729iu.m2670c("UY29kZQ")) != 1) {
                return "";
            }
            String strOptString = new JSONObject(jSONObject.optString(C0729iu.m2670c("FZGF0YQ"))).optString(C0729iu.m2670c("FYWRpdQ"));
            if (TextUtils.isEmpty(strOptString)) {
                return "";
            }
            C0750jo.m2835a(strOptString);
            C0745jj.m2809a(context).m2811a(strOptString);
            return strOptString;
        } catch (JSONException e) {
            e.printStackTrace();
            return "";
        }
    }

    /* JADX INFO: renamed from: b */
    public final synchronized Map<String, String> m2833b() {
        if (f1847f) {
            return null;
        }
        f1847f = true;
        HashMap map = new HashMap();
        map.put(C0729iu.m2670c("FZW50"), C0729iu.m2670c("FMg"));
        StringBuilder sb = new StringBuilder();
        sb.append(C0729iu.m2670c("SY2hhbm5lbD0"));
        String str = f1843b;
        sb.append(str);
        sb.append(C0729iu.m2670c("SJmRpdj0"));
        String str2 = f1845d;
        sb.append(str2);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str).append(str2).append(C0729iu.m2670c("FQA")).append(f1844c);
        String strM2841a = C0752jq.m2841a(stringBuffer.toString());
        sb.append(C0729iu.m2670c("FJnNpZ249"));
        sb.append(strM2841a.toUpperCase(Locale.US));
        sb.append(C0729iu.m2670c("SJm91dHB1dD1qc29u") + "\u0000");
        map.put(C0729iu.m2670c("FaW4"), C0747jl.m2819a(C0780kr.m2996a(sb.toString().getBytes(), f1842a.getBytes())));
        map.put(C0729iu.m2670c("Sa2V5dA"), f1846e);
        return map;
    }

    /* JADX INFO: renamed from: d */
    private String m2831d() {
        if (!TextUtils.isEmpty(this.f1848g)) {
            return this.f1848g;
        }
        String strM2563a = C0721im.m2563a("TUpJaVFGNk5LXHtSX1ZwQlRiV1VVZmtYWU1haV1hYWHCiXJtZcKLdmp8wpFewo1/wphwwoFzZmR8aWp6X2k6XsKDwoF+WGbChGdAScKLwoVXfmNxYEvCjcKLSG7CjGNvwoZtVFZ7WMKXYMKfwo5dZcKHfzZXUG85X0hNOVJrb2U8ZlJGW8KCe8KOV8KQWllrcGrCjcKIT25lUHPCicKGVsKKeG5fwp56XsKbc8KJbUVYR0pqU09gfE5/WT5YeHNAwoDCh1Z4V8KQT3JQYmxQbcKYwpFxdG/Ci3rCmMKQwop+YVbCmWFxwpxBdW07Zjp/ODlAbcKEY1pQwoJowohbV1VmV1laWmtcYGbClXfCk2NvesKdwohdWFnCol/CjWTCmMKicG1ENnAvPFtpcXtfclhfXsKAwolgRWNbS29OwpFafV3CkMKLTcKCwolrU3DCmGnCmX9wdsKPcXDCg3LCnFpGcDVTeTxNWW07bXJePVRfQn3ChGNraFhbwpNcwpXChMKNaFVjeVF8wojChm9YbmvChGDCmHvChGVQWjo0Z3o9djleOztWcVxSfWE9woLChkZdcGTCgVzCjMKUVE12wpV5bcKVwprCnntZworCgsKfwpHCksKnwpHClURURW9YaDtwXU1bck5YX3hSVFZUYlxKWFlua1xeYm9jU8KDa3ZrwpZ5am9Za3jCknR3fA");
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < strM2563a.length(); i++) {
            stringBuffer.append((char) (strM2563a.charAt(i) - (i % 48)));
        }
        String string = stringBuffer.toString();
        StringBuffer stringBuffer2 = new StringBuffer();
        for (int i2 = 0; i2 < string.length() / 2; i2++) {
            stringBuffer2.append((char) ((string.charAt(i2) + string.charAt((string.length() - 1) - i2)) / 2));
        }
        String string2 = stringBuffer2.toString();
        this.f1848g = string2;
        return string2;
    }

    /* JADX INFO: renamed from: a */
    public final String m2832a(String str, String str2, String str3, String str4) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(C0729iu.m2670c("LdGlk"), str);
            jSONObject.put(C0729iu.m2670c("FZGl1"), str2);
            jSONObject.put(C0729iu.m2670c("AZGl1Mg"), str3);
            jSONObject.put(C0729iu.m2670c("EZGl1Mw"), str4);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        String string = jSONObject.toString();
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        String strM2839a = C0752jq.m2839a();
        if (!TextUtils.isEmpty(strM2839a)) {
            String strM2819a = C0747jl.m2819a(C0780kr.m2996a((string + "\u0000").getBytes(), strM2839a.getBytes()));
            if (!TextUtils.isEmpty(strM2819a)) {
                try {
                    return C0729iu.m2670c("Fa2V5PQ") + URLEncoder.encode(C0747jl.m2819a(C0751jp.m2837a(strM2839a.getBytes("utf-8"), C0751jp.m2836a(m2831d())))) + C0729iu.m2670c("SJmRhdGE9") + URLEncoder.encode(strM2819a);
                } catch (Throwable th2) {
                    th2.printStackTrace();
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    public static String m2830c() {
        return C0750jo.m2834a();
    }
}
