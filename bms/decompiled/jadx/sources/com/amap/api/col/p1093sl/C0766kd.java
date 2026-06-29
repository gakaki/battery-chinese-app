package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0728it;
import io.dcloud.feature.p054ui.nativeui.C2286c;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kd */
/* JADX INFO: compiled from: SDKSPUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0766kd {

    /* JADX INFO: renamed from: a */
    private C0728it f1967a;

    public C0766kd(String str) {
        this.f1967a = null;
        try {
            this.f1967a = new C0728it.a(str, "1.0", "1.0.0").m2649a(new String[]{"info"}).m2650a();
        } catch (C0715ig unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2953a(Context context, C0728it c0728it) {
        JSONArray jSONArray;
        if (c0728it == null) {
            return;
        }
        ArrayList<C0728it> arrayList = new ArrayList();
        arrayList.add(c0728it);
        if (arrayList.size() == 0) {
            jSONArray = new JSONArray();
        } else {
            jSONArray = new JSONArray();
            for (C0728it c0728it2 : arrayList) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("a", c0728it2.m2633a());
                    jSONObject.put("b", c0728it2.m2635b());
                    jSONObject.put(C2286c.f6186a, c0728it2.m2636c());
                    JSONArray jSONArray2 = new JSONArray();
                    for (int i = 0; c0728it2.m2639f() != null && i < c0728it2.m2639f().length; i++) {
                        jSONArray2.put(c0728it2.m2639f()[i]);
                    }
                    jSONObject.put("d", jSONArray2);
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                jSONArray.put(jSONObject);
            }
        }
        String string = jSONArray.toString();
        if (TextUtils.isEmpty(string)) {
            return;
        }
        C0765kc.m2950a(context, this.f1967a, "rbck", string);
    }

    /* JADX INFO: renamed from: a */
    public final List<C0728it> m2952a(Context context) {
        C0728it c0728itM2951a;
        try {
            JSONArray jSONArray = new JSONArray(C0765kc.m2949a(context, this.f1967a, "rbck"));
            if (jSONArray.length() == 0) {
                return new ArrayList();
            }
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < jSONArray.length(); i++) {
                try {
                    c0728itM2951a = m2951a(jSONArray.getJSONObject(i));
                } catch (JSONException unused) {
                    c0728itM2951a = null;
                }
                if (c0728itM2951a != null) {
                    arrayList.add(c0728itM2951a);
                }
            }
            return arrayList;
        } catch (JSONException unused2) {
            return new ArrayList();
        }
    }

    /* JADX INFO: renamed from: a */
    private static C0728it m2951a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return null;
        }
        try {
            String strOptString = jSONObject.optString("a");
            String strOptString2 = jSONObject.optString("b");
            String strOptString3 = jSONObject.optString(C2286c.f6186a);
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("d");
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                arrayList.add(jSONArrayOptJSONArray.getString(i));
            }
            return new C0728it.a(strOptString, strOptString2, strOptString).m2647a(strOptString3).m2649a((String[]) arrayList.toArray(new String[0])).m2650a();
        } catch (Throwable unused) {
            return null;
        }
    }
}
