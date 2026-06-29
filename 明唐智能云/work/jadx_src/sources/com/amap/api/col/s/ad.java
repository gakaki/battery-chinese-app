package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.col.s.am;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.poisearch.PoiSearch;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: PoiSearchIdHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class ad extends ac<String, PoiItem> {
    private PoiSearch.Query g;

    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    public final /* synthetic */ Object a(String str) throws AMapException {
        return e(str);
    }

    public ad(Context context, String str, PoiSearch.Query query) {
        super(context, str);
        this.g = null;
        this.g = query;
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return m.a() + "/place/detail?";
    }

    private static PoiItem e(String str) throws AMapException {
        try {
            return a(new JSONObject(str));
        } catch (JSONException e) {
            n.a(e, "PoiSearchIdHandler", "paseJSONJSONException");
            return null;
        } catch (Exception e2) {
            n.a(e2, "PoiSearchIdHandler", "paseJSONException");
            return null;
        }
    }

    private static PoiItem a(JSONObject jSONObject) throws JSONException {
        JSONObject jSONObjectOptJSONObject;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("pois");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0 || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null) {
            return null;
        }
        return v.e(jSONObjectOptJSONObject);
    }

    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        return j();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private String j() {
        StringBuilder sb = new StringBuilder();
        sb.append("id=");
        sb.append((String) this.b);
        sb.append("&output=json");
        PoiSearch.Query query = this.g;
        if (query != null && !c(query.getExtensions())) {
            sb.append("&extensions=");
            sb.append(this.g.getExtensions());
        } else {
            sb.append("&extensions=base");
        }
        sb.append("&children=1");
        sb.append("&key=" + bw.f(this.e));
        return sb.toString();
    }

    @Override // com.amap.api.col.s.e
    protected final am.b e() {
        am.b bVar = new am.b();
        bVar.a = b() + a_() + "language=" + ServiceSettings.getInstance().getLanguage();
        return bVar;
    }
}
