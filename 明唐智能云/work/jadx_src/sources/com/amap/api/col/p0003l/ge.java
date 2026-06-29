package com.amap.api.col.p0003l;

import android.text.TextUtils;
import com.umeng.analytics.pro.d;
import com.umeng.umcrash.UMCrash;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: AMapLogEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class ge {
    public static int a = 1;
    public static int b = 2;
    private String c;
    private int d;
    private long e = System.currentTimeMillis();
    private String f;

    private ge(int i, String str, String str2) {
        this.c = str2;
        this.d = i;
        this.f = str;
    }

    public static ge a(String str, String str2) {
        return new ge(a, str, str2);
    }

    public static ge b(String str, String str2) {
        return new ge(b, str, str2);
    }

    public final int a() {
        return this.d;
    }

    public final String b() {
        new JSONObject();
        return this.c;
    }

    private String d() {
        return this.f;
    }

    public final String c() {
        return a(this.d);
    }

    public static String a(int i) {
        return i == b ? "error" : "info";
    }

    public static boolean a(ge geVar) {
        return (geVar == null || TextUtils.isEmpty(geVar.b())) ? false : true;
    }

    private static String b(ge geVar) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("info", geVar.b());
            jSONObject.put(d.aw, geVar.d());
            jSONObject.put(UMCrash.SP_KEY_TIMESTAMP, geVar.e);
            return jSONObject.toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    public static String a(List<ge> list) {
        if (list != null) {
            try {
                if (list.size() != 0) {
                    JSONArray jSONArray = new JSONArray();
                    Iterator<ge> it = list.iterator();
                    while (it.hasNext()) {
                        String strB = b(it.next());
                        if (!TextUtils.isEmpty(strB)) {
                            jSONArray.put(strB);
                        }
                    }
                    return jSONArray.toString();
                }
            } catch (Throwable unused) {
            }
        }
        return "";
    }
}
