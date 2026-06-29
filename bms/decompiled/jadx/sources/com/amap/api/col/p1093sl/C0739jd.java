package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jd */
/* JADX INFO: compiled from: AMapLogEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0739jd {

    /* JADX INFO: renamed from: a */
    public static int f1765a = 1;

    /* JADX INFO: renamed from: b */
    public static int f1766b = 2;

    /* JADX INFO: renamed from: c */
    private String f1767c;

    /* JADX INFO: renamed from: d */
    private int f1768d;

    /* JADX INFO: renamed from: e */
    private long f1769e = System.currentTimeMillis();

    /* JADX INFO: renamed from: f */
    private String f1770f;

    /* JADX INFO: renamed from: a */
    public static String m2746a(int i) {
        return i == f1766b ? "error" : "info";
    }

    /* JADX INFO: renamed from: d */
    private String m2751d() {
        return this.f1770f;
    }

    /* JADX INFO: renamed from: a */
    public final int m2752a() {
        return this.f1768d;
    }

    private C0739jd(int i, String str, String str2) {
        this.f1767c = str2;
        this.f1768d = i;
        this.f1770f = str;
    }

    /* JADX INFO: renamed from: a */
    public static C0739jd m2745a(String str, String str2) {
        return new C0739jd(f1765a, str, str2);
    }

    /* JADX INFO: renamed from: b */
    public static C0739jd m2749b(String str, String str2) {
        return new C0739jd(f1766b, str, str2);
    }

    /* JADX INFO: renamed from: b */
    public final String m2753b() {
        new JSONObject();
        return this.f1767c;
    }

    /* JADX INFO: renamed from: c */
    public final String m2754c() {
        return m2746a(this.f1768d);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m2748a(C0739jd c0739jd) {
        return (c0739jd == null || TextUtils.isEmpty(c0739jd.m2753b())) ? false : true;
    }

    /* JADX INFO: renamed from: b */
    private static String m2750b(C0739jd c0739jd) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("info", c0739jd.m2753b());
            jSONObject.put("session", c0739jd.m2751d());
            jSONObject.put("timestamp", c0739jd.f1769e);
            return jSONObject.toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2747a(List<C0739jd> list) {
        if (list != null) {
            try {
                if (list.size() != 0) {
                    JSONArray jSONArray = new JSONArray();
                    Iterator<C0739jd> it = list.iterator();
                    while (it.hasNext()) {
                        String strM2750b = m2750b(it.next());
                        if (!TextUtils.isEmpty(strM2750b)) {
                            jSONArray.put(strM2750b);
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
