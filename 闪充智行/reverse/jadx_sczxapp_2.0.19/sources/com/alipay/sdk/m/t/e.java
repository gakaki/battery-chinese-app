package com.alipay.sdk.m.t;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.alipay.sdk.m.s.b;
import com.alipay.sdk.m.y.f;
import com.alipay.sdk.m.y.n;
import com.alipay.sdk.m.y.o;
import com.bumptech.glide.BuildConfig;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f332c = "msp-gzip";
    public static final String d = "Msp-Param";
    public static final String e = "Operation-Type";
    public static final String f = "content-type";
    public static final String g = "Version";
    public static final String h = "AppId";
    public static final String i = "des-mode";
    public static final String j = "namespace";
    public static final String k = "api_name";
    public static final String l = "api_version";
    public static final String m = "data";
    public static final String n = "params";
    public static final String o = "public_key";
    public static final String p = "device";
    public static final String q = "action";
    public static final String r = "type";
    public static final String s = "method";
    public boolean a = true;
    public boolean b = true;

    public Map<String, String> a(boolean z, String str) {
        HashMap map = new HashMap();
        map.put(f332c, String.valueOf(z));
        map.put(e, "alipay.msp.cashier.dispatch.bytes");
        map.put(f, "application/octet-stream");
        map.put(g, "2.0");
        map.put(h, "TAOBAO");
        map.put(d, a.a(str));
        map.put(i, "CBC");
        return map;
    }

    public abstract JSONObject a() throws JSONException;

    public String b() {
        return BuildConfig.VERSION_NAME;
    }

    public abstract boolean c();

    public String a(com.alipay.sdk.m.w.a aVar) throws JSONException {
        HashMap<String, String> map = new HashMap<>();
        map.put(p, Build.MODEL);
        map.put("namespace", "com.alipay.mobilecashier");
        map.put(k, "com.alipay.mcpay");
        map.put(l, b());
        return a(aVar, map, new HashMap<>());
    }

    public static JSONObject a(String str, String str2) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        jSONObject2.put("type", str);
        jSONObject2.put("method", str2);
        jSONObject.put("action", jSONObject2);
        return jSONObject;
    }

    public String a(com.alipay.sdk.m.w.a aVar, String str, JSONObject jSONObject) {
        com.alipay.sdk.m.w.b bVarC = com.alipay.sdk.m.w.b.c();
        com.alipay.sdk.m.x.a aVarA = com.alipay.sdk.m.x.a.a(bVarC.b());
        JSONObject jSONObjectA = com.alipay.sdk.m.y.e.a(new JSONObject(), jSONObject);
        try {
            jSONObjectA.put(com.alipay.sdk.m.n.b.d, str);
            jSONObjectA.put("tid", aVarA.f());
            jSONObjectA.put(com.alipay.sdk.m.n.b.b, bVarC.a().a(aVar, aVarA, c()));
            jSONObjectA.put(com.alipay.sdk.m.n.b.e, o.a(aVar, bVarC.b(), com.alipay.sdk.m.l.a.d, false));
            jSONObjectA.put(com.alipay.sdk.m.n.b.f, o.h(bVarC.b()));
            jSONObjectA.put(com.alipay.sdk.m.n.b.h, com.alipay.sdk.m.n.a.h);
            jSONObjectA.put(com.alipay.sdk.m.n.b.g, bVarC.d());
            jSONObjectA.put(com.alipay.sdk.m.n.b.j, aVarA.e());
            jSONObjectA.put(com.alipay.sdk.m.n.b.k, com.alipay.sdk.m.o.c.b(bVarC.b()));
        } catch (Throwable th) {
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, "BodyErr", th);
            f.a(th);
        }
        return jSONObjectA.toString();
    }

    public static boolean a(b.C0033b c0033b) {
        return Boolean.valueOf(a(c0033b, f332c)).booleanValue();
    }

    public static String a(b.C0033b c0033b, String str) {
        Map<String, List<String>> map;
        List<String> list;
        if (c0033b == null || str == null || (map = c0033b.a) == null || (list = map.get(str)) == null) {
            return null;
        }
        return TextUtils.join(",", list);
    }

    public String a(com.alipay.sdk.m.w.a aVar, HashMap<String, String> map, HashMap<String, String> map2) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        if (map != null) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                jSONObject2.put(entry.getKey(), entry.getValue());
            }
        }
        if (map2 != null) {
            JSONObject jSONObject3 = new JSONObject();
            for (Map.Entry<String, String> entry2 : map2.entrySet()) {
                jSONObject3.put(entry2.getKey(), entry2.getValue());
            }
            jSONObject2.put("params", jSONObject3);
        }
        jSONObject.put("data", jSONObject2);
        return jSONObject.toString();
    }

    public static boolean a(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            JSONObject jSONObject = new JSONObject(str).getJSONObject("data");
            if (!jSONObject.has("params")) {
                return false;
            }
            String strOptString = jSONObject.getJSONObject("params").optString(o, null);
            if (!TextUtils.isEmpty(strOptString)) {
                com.alipay.sdk.m.o.c.a(strOptString);
                return true;
            }
        } catch (JSONException e2) {
            f.a(e2);
        }
        return false;
    }

    public b a(com.alipay.sdk.m.w.a aVar, Context context) throws Throwable {
        return a(aVar, context, "");
    }

    public b a(com.alipay.sdk.m.w.a aVar, Context context, String str) throws Throwable {
        return a(aVar, context, str, n.b(context));
    }

    public b a(com.alipay.sdk.m.w.a aVar, Context context, String str, String str2) throws Throwable {
        return a(aVar, context, str, str2, true);
    }

    public b a(com.alipay.sdk.m.w.a aVar, Context context, String str, String str2, boolean z) throws Throwable {
        f.b(com.alipay.sdk.m.n.a.B, "Packet: " + str2);
        c cVar = new c(this.b);
        b bVar = new b(a(aVar), a(aVar, str, a()));
        Map<String, String> mapA = a(false, str);
        d dVarA = cVar.a(bVar, this.a, mapA.get("iSr"));
        b.C0033b c0033bA = com.alipay.sdk.m.s.b.a(context, new b.a(str2, a(dVarA.b(), str), dVarA.a()));
        if (c0033bA != null) {
            b bVarA = cVar.a(new d(a(c0033bA), c0033bA.f330c), mapA.get("iSr"));
            return (bVarA != null && a(bVarA.b()) && z) ? a(aVar, context, str, str2, false) : bVarA;
        }
        throw new RuntimeException("Response is null.");
    }
}
