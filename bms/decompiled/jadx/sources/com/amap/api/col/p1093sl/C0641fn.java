package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.cloud.CloudItemDetail;
import com.amap.api.services.core.AMapException;
import io.dcloud.common.DHInterface.IApp;
import java.util.Hashtable;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fn */
/* JADX INFO: compiled from: CloudSearchIdHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0641fn extends AbstractC0640fm<C0666gl, CloudItemDetail> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    public final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1884c(str);
    }

    public C0641fn(Context context, C0666gl c0666gl) {
        super(context, c0666gl);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1900e() + "/datasearch/id";
    }

    /* JADX INFO: renamed from: c */
    private static CloudItemDetail m1884c(String str) throws AMapException {
        if (str == null || str.equals("")) {
            return null;
        }
        try {
            return m1885d(new JSONObject(str));
        } catch (JSONException e) {
            e.printStackTrace();
            return null;
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: d */
    private static CloudItemDetail m1885d(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayA = m1879a(jSONObject);
        if (jSONArrayA == null || jSONArrayA.length() <= 0) {
            return null;
        }
        JSONObject jSONObject2 = jSONArrayA.getJSONObject(0);
        CloudItemDetail cloudItemDetailC = m1882c(jSONObject2);
        m1880a(cloudItemDetailC, jSONObject2);
        return cloudItemDetailC;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1030e));
        hashtable.put("layerId", ((C0666gl) this.f1027b).f1126a);
        hashtable.put("output", "json");
        hashtable.put("id", ((C0666gl) this.f1027b).f1127b);
        String strM2481a = C0719ik.m2481a();
        String strM2483a = C0719ik.m2483a(this.f1030e, strM2481a, C0729iu.m2667b(hashtable));
        hashtable.put("ts", strM2481a);
        hashtable.put("scode", strM2483a);
        return hashtable;
    }
}
