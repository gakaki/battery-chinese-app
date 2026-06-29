package com.amap.api.col.p0003l;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p0003l.fu;
import com.umeng.analytics.pro.ak;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: SDKSPUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class he {
    private fu a;

    public he(String str) {
        this.a = null;
        try {
            this.a = new fu.a(str, "1.0", "1.0.0").a(new String[]{"info"}).a();
        } catch (fi unused) {
        }
    }

    public final void a(Context context, fu fuVar) {
        JSONArray jSONArray;
        if (fuVar == null) {
            return;
        }
        ArrayList<fu> arrayList = new ArrayList();
        arrayList.add(fuVar);
        if (arrayList.size() == 0) {
            jSONArray = new JSONArray();
        } else {
            jSONArray = new JSONArray();
            for (fu fuVar2 : arrayList) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put(ak.av, fuVar2.a());
                    jSONObject.put("b", fuVar2.b());
                    jSONObject.put(ak.aF, fuVar2.c());
                    JSONArray jSONArray2 = new JSONArray();
                    for (int i = 0; fuVar2.f() != null && i < fuVar2.f().length; i++) {
                        jSONArray2.put(fuVar2.f()[i]);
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
        hd.a(context, this.a, "rbck", string);
    }

    public final List<fu> a(Context context) {
        try {
            JSONArray jSONArray = new JSONArray(hd.a(context, this.a, "rbck"));
            if (jSONArray.length() == 0) {
                return new ArrayList();
            }
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < jSONArray.length(); i++) {
                fu fuVarA = null;
                try {
                    fuVarA = a(jSONArray.getJSONObject(i));
                } catch (JSONException unused) {
                }
                if (fuVarA != null) {
                    arrayList.add(fuVarA);
                }
            }
            return arrayList;
        } catch (JSONException unused2) {
            return new ArrayList();
        }
    }

    private static fu a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return null;
        }
        try {
            String strOptString = jSONObject.optString(ak.av);
            String strOptString2 = jSONObject.optString("b");
            String strOptString3 = jSONObject.optString(ak.aF);
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("d");
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                arrayList.add(jSONArrayOptJSONArray.getString(i));
            }
            return new fu.a(strOptString, strOptString2, strOptString).a(strOptString3).a((String[]) arrayList.toArray(new String[0])).a();
        } catch (Throwable unused) {
            return null;
        }
    }
}
