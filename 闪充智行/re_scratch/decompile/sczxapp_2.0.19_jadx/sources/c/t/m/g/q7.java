package c.t.m.g;

import android.os.Parcelable;
import com.facebook.common.callercontext.ContextChain;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentPoi;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class q7 {
    public int a;
    public final ArrayList<TencentPoi> b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public u7 f168c;

    public q7() {
    }

    public static q7 a(q7 q7Var) {
        if (q7Var == null) {
            return null;
        }
        q7 q7Var2 = new q7();
        q7Var2.a = q7Var.a;
        q7Var2.f168c = u7.a(q7Var.f168c);
        Iterator<TencentPoi> it = q7Var.b.iterator();
        while (it.hasNext()) {
            q7Var2.b.add(new t7(it.next()));
        }
        return q7Var2;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("DetailsData{subnation=");
        sb.append(this.f168c);
        sb.append(",poilist=[");
        Iterator<TencentPoi> it = this.b.iterator();
        while (it.hasNext()) {
            sb.append(it.next());
            sb.append(",");
        }
        sb.append("]}");
        return sb.toString();
    }

    public q7(JSONObject jSONObject) throws JSONException {
        this.a = jSONObject.optInt("stat");
        if (jSONObject.has("subnation")) {
            this.f168c = new u7(jSONObject.optJSONObject("subnation"));
        } else if (jSONObject.has("results")) {
            this.f168c = a(jSONObject.optJSONArray("results"));
        } else {
            this.f168c = u7.n;
            if (f8.d()) {
                f8.b("DetailsData", "DetailsData: unknown json " + jSONObject.toString());
            }
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("poilist");
        if (jSONArrayOptJSONArray != null) {
            try {
                int length = jSONArrayOptJSONArray.length();
                for (int i = 0; i < length; i++) {
                    this.b.add(new t7(jSONArrayOptJSONArray.getJSONObject(i)));
                }
            } catch (JSONException e) {
                if (f8.d()) {
                    f8.a("DetailsData", "json error", e);
                }
            }
        }
    }

    public final u7 a(JSONArray jSONArray) {
        u7 u7VarA;
        JSONObject jSONObjectOptJSONObject;
        if (jSONArray == null || (u7VarA = u7.a(u7.n)) == null) {
            return null;
        }
        int length = jSONArray.length();
        if (length > 0 && (jSONObjectOptJSONObject = jSONArray.optJSONObject(0)) != null) {
            u7VarA.a = jSONObjectOptJSONObject.optString("n", null);
            u7VarA.e = jSONObjectOptJSONObject.optString(ContextChain.TAG_PRODUCT, null);
            u7VarA.f = jSONObjectOptJSONObject.optString("c", null);
            u7VarA.g = jSONObjectOptJSONObject.optString("d", null);
            u7VarA.f190c = jSONObjectOptJSONObject.optString("adcode", null);
        }
        if (length > 1) {
            JSONObject jSONObjectOptJSONObject2 = jSONArray.optJSONObject(1);
            u7VarA.m.putString("addrdesp.name", jSONObjectOptJSONObject2.optString("address_name"));
            JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("landmark");
            JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject2.optJSONObject("second_landmark");
            if (jSONObjectOptJSONObject3 != null) {
                u7VarA.m.putParcelable(TencentLocation.EXTRA_ADDRDESP_LANDMARK, new p7(jSONObjectOptJSONObject3));
            }
            if (jSONObjectOptJSONObject4 != null) {
                u7VarA.m.putParcelable(TencentLocation.EXTRA_ADDRDESP_SECOND_LANDMARK, new p7(jSONObjectOptJSONObject4));
            }
        }
        if (length > 2) {
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            for (int i = 2; i < length; i++) {
                p7 p7Var = new p7(jSONArray.optJSONObject(i));
                arrayList.add(p7Var);
                if ("ST".equals(p7Var.b)) {
                    u7VarA.j = p7Var.a;
                } else if ("ST_NO".equals(p7Var.b)) {
                    u7VarA.k = p7Var.a;
                }
            }
            u7VarA.m.putParcelableArrayList(TencentLocation.EXTRA_ADDRDESP_OTHERS_RESULTS, arrayList);
        }
        return u7VarA;
    }
}
