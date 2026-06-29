package c.t.m.g;

import android.os.Bundle;
import android.text.TextUtils;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class u7 {
    public static final u7 n = new u7();
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f190c;
    public String d;
    public String e;
    public String f;
    public String g;
    public String h;
    public String i;
    public String j;
    public String k;
    public String l;
    public final Bundle m;

    public u7() {
        this.m = new Bundle();
    }

    public static u7 a(u7 u7Var) {
        if (u7Var == null) {
            return null;
        }
        return new u7(u7Var);
    }

    public String toString() {
        return "SubnationData{name=" + this.b + ",address=" + this.l + ",code=" + this.f190c + ",phCode=" + this.d + ",nation=" + this.a + ",province=" + this.e + ",city=" + this.f + ",district=" + this.g + ",town=" + this.h + ",village=" + this.i + ",street=" + this.j + ",street_no=" + this.k + ",bundle" + this.m + ",}";
    }

    public u7(u7 u7Var) {
        Bundle bundle = new Bundle();
        this.m = bundle;
        if (u7Var.m.size() > 0) {
            bundle.putAll(u7Var.m);
            return;
        }
        this.a = u7Var.a;
        this.b = u7Var.b;
        this.f190c = u7Var.f190c;
        this.d = u7Var.d;
        this.e = u7Var.e;
        this.f = u7Var.f;
        this.g = u7Var.g;
        this.h = u7Var.h;
        this.i = u7Var.i;
        this.j = u7Var.j;
        this.k = u7Var.k;
        this.l = u7Var.l;
    }

    public u7(JSONObject jSONObject) throws JSONException {
        Bundle bundle = new Bundle();
        this.m = bundle;
        if (jSONObject.has("admin_level_1")) {
            String strOptString = jSONObject.optString("nation");
            String strOptString2 = jSONObject.optString("admin_level_1");
            String strOptString3 = jSONObject.optString("admin_level_2");
            String strOptString4 = jSONObject.optString("admin_level_3");
            String strOptString5 = jSONObject.optString("locality");
            String strOptString6 = jSONObject.optString("sublocality");
            String strOptString7 = jSONObject.optString("route");
            bundle.putString("nation", strOptString);
            bundle.putString("admin_level_1", strOptString2);
            bundle.putString("admin_level_2", strOptString3);
            bundle.putString("admin_level_3", strOptString4);
            bundle.putString("locality", strOptString5);
            bundle.putString("sublocality", strOptString6);
            bundle.putString("route", strOptString7);
            return;
        }
        this.b = jSONObject.optString("name", null);
        this.f190c = jSONObject.optString("code", null);
        this.d = jSONObject.optString("pncode", null);
        this.a = jSONObject.optString("nation", null);
        this.e = jSONObject.optString("province", null);
        this.f = jSONObject.optString("city", null);
        this.g = jSONObject.optString("district", null);
        this.h = jSONObject.optString("town", null);
        this.i = jSONObject.optString("village", null);
        this.j = jSONObject.optString("street", null);
        this.k = jSONObject.optString("street_no", null);
        String strOptString8 = jSONObject.optString("mergedname", null);
        String strOptString9 = jSONObject.optString("mergedaddr", null);
        if (!TextUtils.isEmpty(strOptString8)) {
            this.b = strOptString8;
        }
        if (TextUtils.isEmpty(strOptString9)) {
            return;
        }
        this.l = strOptString9;
    }
}
