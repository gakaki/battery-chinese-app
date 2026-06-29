package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.col.p1093sl.C0672gr;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.core.SuggestionCity;
import com.amap.api.services.poisearch.PoiResult;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gi */
/* JADX INFO: compiled from: PoiSearchKeywordsHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0663gi extends AbstractC0660gf<C0667gm, PoiResult> {

    /* JADX INFO: renamed from: g */
    private int f1117g;

    /* JADX INFO: renamed from: h */
    private boolean f1118h;

    /* JADX INFO: renamed from: i */
    private List<String> f1119i;

    /* JADX INFO: renamed from: j */
    private List<SuggestionCity> f1120j;

    /* JADX INFO: renamed from: b */
    private static String m2103b(boolean z) {
        return z ? "distance" : "weight";
    }

    public C0663gi(Context context, C0667gm c0667gm) {
        super(context, c0667gm);
        this.f1117g = 0;
        this.f1118h = false;
        this.f1119i = new ArrayList();
        this.f1120j = new ArrayList();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        String str = C0643fp.m1896a() + "/place";
        if (((C0667gm) this.f1027b).f1129b == null) {
            return str + "/text?";
        }
        if (((C0667gm) this.f1027b).f1129b.getShape().equals("Bound")) {
            String str2 = str + "/around?";
            this.f1118h = true;
            return str2;
        }
        if (!((C0667gm) this.f1027b).f1129b.getShape().equals("Rectangle") && !((C0667gm) this.f1027b).f1129b.getShape().equals("Polygon")) {
            return str;
        }
        return str + "/polygon?";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public PoiResult mo1841a(String str) throws AMapException {
        JSONObject jSONObject;
        ArrayList<PoiItem> arrayList = new ArrayList<>();
        if (str == null) {
            return PoiResult.createPagedResult(((C0667gm) this.f1027b).f1128a, ((C0667gm) this.f1027b).f1129b, this.f1119i, this.f1120j, ((C0667gm) this.f1027b).f1128a.getPageSize(), this.f1117g, arrayList);
        }
        try {
            jSONObject = new JSONObject(str);
            this.f1117g = jSONObject.optInt("count");
            arrayList = C0652fy.m1971c(jSONObject);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "PoiSearchKeywordHandler", "paseJSONJSONException");
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "PoiSearchKeywordHandler", "paseJSONException");
        }
        if (!jSONObject.has("suggestion")) {
            return PoiResult.createPagedResult(((C0667gm) this.f1027b).f1128a, ((C0667gm) this.f1027b).f1129b, this.f1119i, this.f1120j, ((C0667gm) this.f1027b).f1128a.getPageSize(), this.f1117g, arrayList);
        }
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("suggestion");
        if (jSONObjectOptJSONObject == null) {
            return PoiResult.createPagedResult(((C0667gm) this.f1027b).f1128a, ((C0667gm) this.f1027b).f1129b, this.f1119i, this.f1120j, ((C0667gm) this.f1027b).f1128a.getPageSize(), this.f1117g, arrayList);
        }
        this.f1120j = C0652fy.m1947a(jSONObjectOptJSONObject);
        this.f1119i = C0652fy.m1963b(jSONObjectOptJSONObject);
        return PoiResult.createPagedResult(((C0667gm) this.f1027b).f1128a, ((C0667gm) this.f1027b).f1129b, this.f1119i, this.f1120j, ((C0667gm) this.f1027b).f1128a.getPageSize(), this.f1117g, arrayList);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return m2102a(true);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    private String m2102a(boolean z) {
        List<LatLonPoint> polyGonList;
        StringBuilder sb = new StringBuilder("output=json");
        if (((C0667gm) this.f1027b).f1129b != null) {
            if (((C0667gm) this.f1027b).f1129b.getShape().equals("Bound")) {
                if (z) {
                    double dM1903a = C0644fq.m1903a(((C0667gm) this.f1027b).f1129b.getCenter().getLongitude());
                    double dM1903a2 = C0644fq.m1903a(((C0667gm) this.f1027b).f1129b.getCenter().getLatitude());
                    sb.append("&location=");
                    sb.append(dM1903a + "," + dM1903a2);
                }
                sb.append("&radius=");
                sb.append(((C0667gm) this.f1027b).f1129b.getRange());
                sb.append("&sortrule=");
                sb.append(m2103b(((C0667gm) this.f1027b).f1129b.isDistanceSort()));
            } else if (((C0667gm) this.f1027b).f1129b.getShape().equals("Rectangle")) {
                LatLonPoint lowerLeft = ((C0667gm) this.f1027b).f1129b.getLowerLeft();
                LatLonPoint upperRight = ((C0667gm) this.f1027b).f1129b.getUpperRight();
                double dM1903a3 = C0644fq.m1903a(lowerLeft.getLatitude());
                double dM1903a4 = C0644fq.m1903a(lowerLeft.getLongitude());
                double dM1903a5 = C0644fq.m1903a(upperRight.getLatitude());
                sb.append("&polygon=" + dM1903a4 + "," + dM1903a3 + ";" + C0644fq.m1903a(upperRight.getLongitude()) + "," + dM1903a5);
            } else if (((C0667gm) this.f1027b).f1129b.getShape().equals("Polygon") && (polyGonList = ((C0667gm) this.f1027b).f1129b.getPolyGonList()) != null && polyGonList.size() > 0) {
                sb.append("&polygon=" + C0644fq.m1908a(polyGonList));
            }
        }
        String city = ((C0667gm) this.f1027b).f1128a.getCity();
        if (!m2095c(city)) {
            String strB = m1874b(city);
            sb.append("&city=");
            sb.append(strB);
        }
        String strB2 = m1874b(((C0667gm) this.f1027b).f1128a.getQueryString());
        if (!m2095c(strB2)) {
            sb.append("&keywords=");
            sb.append(strB2);
        }
        sb.append("&offset=");
        sb.append(((C0667gm) this.f1027b).f1128a.getPageSize());
        sb.append("&page=");
        sb.append(((C0667gm) this.f1027b).f1128a.getPageNum());
        String building = ((C0667gm) this.f1027b).f1128a.getBuilding();
        if (building != null && building.trim().length() > 0) {
            sb.append("&building=");
            sb.append(((C0667gm) this.f1027b).f1128a.getBuilding());
        }
        String strB3 = m1874b(((C0667gm) this.f1027b).f1128a.getCategory());
        if (!m2095c(strB3)) {
            sb.append("&types=");
            sb.append(strB3);
        }
        if (!m2095c(((C0667gm) this.f1027b).f1128a.getExtensions())) {
            sb.append("&extensions=");
            sb.append(((C0667gm) this.f1027b).f1128a.getExtensions());
        } else {
            sb.append("&extensions=base");
        }
        sb.append("&key=");
        sb.append(C0716ih.m2415f(this.f1030e));
        if (((C0667gm) this.f1027b).f1128a.getCityLimit()) {
            sb.append("&citylimit=true");
        } else {
            sb.append("&citylimit=false");
        }
        if (((C0667gm) this.f1027b).f1128a.isRequireSubPois()) {
            sb.append("&children=1");
        } else {
            sb.append("&children=0");
        }
        if (this.f1118h) {
            if (((C0667gm) this.f1027b).f1128a.isSpecial()) {
                sb.append("&special=1");
            } else {
                sb.append("&special=0");
            }
        }
        if (((C0667gm) this.f1027b).f1129b == null && ((C0667gm) this.f1027b).f1128a.getLocation() != null) {
            sb.append("&sortrule=");
            sb.append(m2103b(((C0667gm) this.f1027b).f1128a.isDistanceSort()));
            double dM1903a6 = C0644fq.m1903a(((C0667gm) this.f1027b).f1128a.getLocation().getLongitude());
            double dM1903a7 = C0644fq.m1903a(((C0667gm) this.f1027b).f1128a.getLocation().getLatitude());
            sb.append("&location=");
            sb.append(dM1903a6 + "," + dM1903a7);
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: f */
    private static C0672gr m2105f() {
        C0671gq c0671gqM2116a = C0670gp.m2114a().m2116a("regeo");
        if (c0671gqM2116a == null) {
            return null;
        }
        return (C0672gr) c0671gqM2116a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: e */
    protected final C0670gp.b mo1873e() {
        C0670gp.b bVar = new C0670gp.b();
        if (this.f1118h) {
            C0672gr c0672grM2105f = m2105f();
            double dM2141a = c0672grM2105f != null ? c0672grM2105f.m2141a() : 0.0d;
            bVar.f1139a = getURL() + m2102a(false) + "language=" + ServiceSettings.getInstance().getLanguage();
            if (((C0667gm) this.f1027b).f1129b.getShape().equals("Bound")) {
                bVar.f1140b = new C0672gr.a(C0644fq.m1903a(((C0667gm) this.f1027b).f1129b.getCenter().getLatitude()), C0644fq.m1903a(((C0667gm) this.f1027b).f1129b.getCenter().getLongitude()), dM2141a);
            }
        } else {
            bVar.f1139a = getURL() + mo1842c() + "language=" + ServiceSettings.getInstance().getLanguage();
        }
        return bVar;
    }
}
