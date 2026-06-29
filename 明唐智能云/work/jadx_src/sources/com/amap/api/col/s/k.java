package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.services.cloud.CloudItemDetail;
import com.amap.api.services.core.AMapException;
import java.util.Hashtable;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: CloudSearchIdHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class k extends j<ai, CloudItemDetail> {
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        return null;
    }

    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    public final /* synthetic */ Object a(String str) throws AMapException {
        return c(str);
    }

    public k(Context context, ai aiVar) {
        super(context, aiVar);
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return m.e() + "/datasearch/id";
    }

    private static CloudItemDetail c(String str) throws AMapException {
        if (str == null || str.equals("")) {
            return null;
        }
        try {
            return d(new JSONObject(str));
        } catch (JSONException e) {
            e.printStackTrace();
            return null;
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    private static CloudItemDetail d(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayA = a(jSONObject);
        if (jSONArrayA == null || jSONArrayA.length() <= 0) {
            return null;
        }
        JSONObject jSONObject2 = jSONArrayA.getJSONObject(0);
        CloudItemDetail cloudItemDetailC = c(jSONObject2);
        a(cloudItemDetailC, jSONObject2);
        return cloudItemDetailC;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e, com.amap.api.col.s.dz
    public final Map<String, String> f() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put("key", bw.f(this.e));
        hashtable.put("layerId", ((ai) this.b).a);
        hashtable.put("output", "json");
        hashtable.put("id", ((ai) this.b).b);
        String strA = bz.a();
        String strA2 = bz.a(this.e, strA, ci.b(hashtable));
        hashtable.put("ts", strA);
        hashtable.put("scode", strA2);
        return hashtable;
    }
}
