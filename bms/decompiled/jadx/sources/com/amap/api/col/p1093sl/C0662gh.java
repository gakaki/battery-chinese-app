package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.poisearch.PoiSearchV2;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gh */
/* JADX INFO: compiled from: PoiSearchIdHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0662gh extends AbstractC0660gf<String, PoiItemV2> {

    /* JADX INFO: renamed from: g */
    private PoiSearchV2.Query f1116g;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    public final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2100d(str);
    }

    public C0662gh(Context context, String str, PoiSearchV2.Query query) {
        super(context, str);
        this.f1116g = query;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1898c() + "/place/detail?";
    }

    /* JADX INFO: renamed from: d */
    private static PoiItemV2 m2100d(String str) throws AMapException {
        try {
            return m2099a(new JSONObject(str));
        } catch (JSONException e) {
            C0644fq.m1911a(e, "PoiSearchIdHandlerV2", "paseJSONJSONException");
            return null;
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "PoiSearchIdHandlerV2", "paseJSONException");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static PoiItemV2 m2099a(JSONObject jSONObject) throws JSONException {
        JSONObject jSONObjectOptJSONObject;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("pois");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0 || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null) {
            return null;
        }
        return C0652fy.m1984f(jSONObjectOptJSONObject);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return m2101f();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: f */
    private String m2101f() {
        StringBuilder sb = new StringBuilder("id=");
        sb.append((String) this.f1027b);
        sb.append("&output=json");
        PoiSearchV2.Query query = this.f1116g;
        String strA = (query == null || query.getShowFields() == null) ? null : m2094a(this.f1116g.getShowFields());
        if (strA != null) {
            sb.append("&show_fields=");
            sb.append(strA);
        }
        sb.append("&key=" + C0716ih.m2415f(this.f1030e));
        String channel = this.f1116g.getChannel();
        if (!TextUtils.isEmpty(channel)) {
            sb.append("&channel=");
            sb.append(channel);
        }
        String premium = this.f1116g.getPremium();
        if (!TextUtils.isEmpty(premium)) {
            sb.append("&permium=");
            sb.append(premium);
        }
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
