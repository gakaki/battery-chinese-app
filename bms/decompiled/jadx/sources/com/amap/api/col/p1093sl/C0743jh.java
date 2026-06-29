package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.facebook.common.util.UriUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jh */
/* JADX INFO: compiled from: SPConfigUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0743jh {

    /* JADX INFO: renamed from: a */
    private C0728it f1802a;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jh$a */
    /* JADX INFO: compiled from: SPConfigUtil.java */
    static class a {

        /* JADX INFO: renamed from: a */
        public static Map<String, C0743jh> f1803a = new HashMap();
    }

    /* JADX INFO: renamed from: a */
    public static C0743jh m2792a(C0728it c0728it) {
        if (c0728it == null || TextUtils.isEmpty(c0728it.m2633a())) {
            return null;
        }
        if (a.f1803a.get(c0728it.m2633a()) == null) {
            a.f1803a.put(c0728it.m2633a(), new C0743jh(c0728it));
        }
        return a.f1803a.get(c0728it.m2633a());
    }

    private C0743jh(C0728it c0728it) {
        this.f1802a = c0728it;
    }

    /* JADX INFO: renamed from: a */
    public final String m2797a(Context context, String str, String str2, String str3) {
        C0728it c0728it;
        if (context != null && (c0728it = this.f1802a) != null && !TextUtils.isEmpty(c0728it.m2633a())) {
            List<b> listM2802a = b.m2802a(m2793a(context, this.f1802a.m2633a(), str3));
            if (listM2802a.size() == 0) {
                return "";
            }
            for (int i = 0; i < listM2802a.size(); i++) {
                b bVar = listM2802a.get(i);
                if (bVar.m2805a(str, str2)) {
                    return bVar.f1806c;
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public final void m2798a(Context context, String str, String str2, String str3, String str4) {
        C0728it c0728it;
        if (context == null || (c0728it = this.f1802a) == null || TextUtils.isEmpty(c0728it.m2633a())) {
            return;
        }
        List<b> listM2802a = b.m2802a(m2793a(context, this.f1802a.m2633a(), str3));
        for (int i = 0; i < listM2802a.size(); i++) {
            b bVar = listM2802a.get(i);
            if (bVar.m2805a(str, str2)) {
                bVar.f1806c = str4;
                m2795b(context, this.f1802a.m2633a(), str3, b.m2803a(listM2802a).toString());
                return;
            }
        }
        listM2802a.add(new b(str, str2, str4));
        m2795b(context, this.f1802a.m2633a(), str3, b.m2803a(listM2802a).toString());
    }

    /* JADX INFO: renamed from: b */
    private static void m2795b(Context context, String str, String str2, String str3) {
        if (str3 == null || TextUtils.isEmpty(str)) {
            return;
        }
        m2796c(context, "C7ADB20F22F238708BA5EE26D0401DB9" + C0724ip.m2591b(str), "ik".concat(String.valueOf(str2)), str3);
    }

    /* JADX INFO: renamed from: a */
    private static String m2793a(Context context, String str, String str2) {
        return m2794b(context, "C7ADB20F22F238708BA5EE26D0401DB9" + C0724ip.m2591b(str), "ik".concat(String.valueOf(str2)));
    }

    /* JADX INFO: renamed from: c */
    private static void m2796c(Context context, String str, String str2, String str3) {
        if (context == null || TextUtils.isEmpty(str2) || TextUtils.isEmpty(str) || TextUtils.isEmpty(str3)) {
            return;
        }
        String strM2680g = C0729iu.m2680g(C0714if.m2389a(C0729iu.m2664a(str3)));
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putString(str2, strM2680g);
        editorEdit.commit();
    }

    /* JADX INFO: renamed from: b */
    private static String m2794b(Context context, String str, String str2) {
        return (context == null || TextUtils.isEmpty(str2)) ? "" : C0729iu.m2657a(C0714if.m2391b(C0729iu.m2674d(context.getSharedPreferences(str, 0).getString(str2, ""))));
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jh$b */
    /* JADX INFO: compiled from: SPConfigUtil.java */
    private static class b {

        /* JADX INFO: renamed from: a */
        private String f1804a;

        /* JADX INFO: renamed from: b */
        private String f1805b;

        /* JADX INFO: renamed from: c */
        private String f1806c;

        public b(String str, String str2, String str3) {
            this.f1804a = str;
            this.f1805b = str2;
            this.f1806c = str3;
        }

        /* JADX INFO: renamed from: a */
        public final boolean m2805a(String str, String str2) {
            if (TextUtils.isEmpty(str)) {
                str = this.f1804a;
            }
            if (TextUtils.isEmpty(str2)) {
                str2 = this.f1805b;
            }
            return this.f1804a.equals(str) && this.f1805b.equals(str2);
        }

        /* JADX INFO: renamed from: a */
        private JSONObject m2804a() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("sdkVersion", this.f1804a);
                jSONObject.put("cpuType", this.f1805b);
                jSONObject.put(UriUtil.LOCAL_CONTENT_SCHEME, this.f1806c);
                return jSONObject;
            } catch (Throwable unused) {
                return new JSONObject();
            }
        }

        /* JADX INFO: renamed from: a */
        public static JSONArray m2803a(List<b> list) {
            if (list == null) {
                return new JSONArray();
            }
            JSONArray jSONArray = new JSONArray();
            for (b bVar : list) {
                if (bVar != null && bVar != null && !TextUtils.isEmpty(bVar.f1806c)) {
                    jSONArray.put(bVar.m2804a());
                }
            }
            return jSONArray;
        }

        /* JADX INFO: renamed from: a */
        private static b m2799a(JSONObject jSONObject) {
            try {
                return new b(jSONObject.optString("sdkVersion"), jSONObject.optString("cpuType"), jSONObject.optString(UriUtil.LOCAL_CONTENT_SCHEME));
            } catch (Throwable unused) {
                return null;
            }
        }

        /* JADX INFO: renamed from: a */
        public static List<b> m2802a(String str) {
            if (TextUtils.isEmpty(str)) {
                return new ArrayList();
            }
            ArrayList arrayList = new ArrayList();
            try {
                JSONArray jSONArray = new JSONArray(str);
                for (int i = 0; i < jSONArray.length(); i++) {
                    arrayList.add(m2799a(jSONArray.getJSONObject(i)));
                }
                return arrayList;
            } catch (Throwable unused) {
                return new ArrayList();
            }
        }
    }
}
