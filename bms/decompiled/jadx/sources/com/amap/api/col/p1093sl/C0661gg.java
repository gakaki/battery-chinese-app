package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.poisearch.PoiSearch;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gg */
/* JADX INFO: compiled from: PoiSearchIdHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0661gg extends AbstractC0660gf<String, PoiItem> {

    /* JADX INFO: renamed from: g */
    private PoiSearch.Query f1115g;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    public final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2097d(str);
    }

    public C0661gg(Context context, String str, PoiSearch.Query query) {
        super(context, str);
        this.f1115g = query;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/place/detail?";
    }

    /* JADX INFO: renamed from: d */
    private static PoiItem m2097d(String str) throws AMapException {
        try {
            return m2096a(new JSONObject(str));
        } catch (JSONException e) {
            C0644fq.m1911a(e, "PoiSearchIdHandler", "paseJSONJSONException");
            return null;
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "PoiSearchIdHandler", "paseJSONException");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static PoiItem m2096a(JSONObject jSONObject) throws JSONException {
        JSONObject jSONObjectOptJSONObject;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("pois");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0 || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null) {
            return null;
        }
        return C0652fy.m1980e(jSONObjectOptJSONObject);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return m2098f();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: f */
    private String m2098f() {
        StringBuilder sb = new StringBuilder("id=");
        sb.append((String) this.f1027b);
        sb.append("&output=json");
        PoiSearch.Query query = this.f1115g;
        if (query != null && !m2095c(query.getExtensions())) {
            sb.append("&extensions=");
            sb.append(this.f1115g.getExtensions());
        } else {
            sb.append("&extensions=base");
        }
        sb.append("&children=1");
        sb.append("&key=" + C0716ih.m2415f(this.f1030e));
        return sb.toString();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: e */
    protected final C0670gp.b mo1873e() {
        C0670gp.b bVar = new C0670gp.b();
        bVar.f1139a = getURL() + mo1842c() + "language=" + ServiceSettings.getInstance().getLanguage();
        return bVar;
    }
}
