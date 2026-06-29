package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.col.p1093sl.C0672gr;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.poisearch.PoiResultV2;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gj */
/* JADX INFO: compiled from: PoiSearchKeywordsHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0664gj extends AbstractC0660gf<C0668gn, PoiResultV2> {

    /* JADX INFO: renamed from: g */
    private int f1121g;

    /* JADX INFO: renamed from: h */
    private boolean f1122h;

    /* JADX INFO: renamed from: b */
    private static String m2107b(boolean z) {
        return z ? "distance" : "weight";
    }

    public C0664gj(Context context, C0668gn c0668gn) {
        super(context, c0668gn);
        this.f1121g = 0;
        this.f1122h = false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        String str = C0643fp.m1898c() + "/place";
        if (((C0668gn) this.f1027b).f1131b == null) {
            return str + "/text?";
        }
        if (((C0668gn) this.f1027b).f1131b.getShape().equals("Bound")) {
            String str2 = str + "/around?";
            this.f1122h = true;
            return str2;
        }
        if (!((C0668gn) this.f1027b).f1131b.getShape().equals("Rectangle") && !((C0668gn) this.f1027b).f1131b.getShape().equals("Polygon")) {
            return str;
        }
        return str + "/polygon?";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public PoiResultV2 mo1841a(String str) throws AMapException {
        ArrayList<PoiItemV2> arrayList = new ArrayList<>();
        if (str == null) {
            return PoiResultV2.createPagedResult(((C0668gn) this.f1027b).f1130a, ((C0668gn) this.f1027b).f1131b, this.f1121g, arrayList);
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            this.f1121g = jSONObject.optInt("count");
            arrayList = C0652fy.m1976d(jSONObject);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "PoiSearchKeywordHandler", "paseJSONJSONException");
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "PoiSearchKeywordHandler", "paseJSONException");
        }
        return PoiResultV2.createPagedResult(((C0668gn) this.f1027b).f1130a, ((C0668gn) this.f1027b).f1131b, this.f1121g, arrayList);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return m2106a(true);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    private String m2106a(boolean z) {
        List<LatLonPoint> polyGonList;
        StringBuilder sb = new StringBuilder("output=json");
        if (((C0668gn) this.f1027b).f1131b != null) {
            if (((C0668gn) this.f1027b).f1131b.getShape().equals("Bound")) {
                if (z) {
                    double dM1903a = C0644fq.m1903a(((C0668gn) this.f1027b).f1131b.getCenter().getLongitude());
                    double dM1903a2 = C0644fq.m1903a(((C0668gn) this.f1027b).f1131b.getCenter().getLatitude());
                    sb.append("&location=");
                    sb.append(dM1903a + "," + dM1903a2);
                }
                sb.append("&radius=");
                sb.append(((C0668gn) this.f1027b).f1131b.getRange());
                sb.append("&sortrule=");
                sb.append(m2107b(((C0668gn) this.f1027b).f1131b.isDistanceSort()));
            } else if (((C0668gn) this.f1027b).f1131b.getShape().equals("Rectangle")) {
                LatLonPoint lowerLeft = ((C0668gn) this.f1027b).f1131b.getLowerLeft();
                LatLonPoint upperRight = ((C0668gn) this.f1027b).f1131b.getUpperRight();
                double dM1903a3 = C0644fq.m1903a(lowerLeft.getLatitude());
                double dM1903a4 = C0644fq.m1903a(lowerLeft.getLongitude());
                double dM1903a5 = C0644fq.m1903a(upperRight.getLatitude());
                sb.append("&polygon=" + dM1903a4 + "," + dM1903a3 + ";" + C0644fq.m1903a(upperRight.getLongitude()) + "," + dM1903a5);
            } else if (((C0668gn) this.f1027b).f1131b.getShape().equals("Polygon") && (polyGonList = ((C0668gn) this.f1027b).f1131b.getPolyGonList()) != null && polyGonList.size() > 0) {
                sb.append("&polygon=" + C0644fq.m1908a(polyGonList));
            }
        }
        String city = ((C0668gn) this.f1027b).f1130a.getCity();
        if (!m2095c(city)) {
            String strB = m1874b(city);
            sb.append("&region=");
            sb.append(strB);
        }
        String strB2 = m1874b(((C0668gn) this.f1027b).f1130a.getQueryString());
        if (!m2095c(strB2)) {
            sb.append("&keywords=");
            sb.append(strB2);
        }
        sb.append("&page_size=");
        sb.append(((C0668gn) this.f1027b).f1130a.getPageSize());
        sb.append("&page_num=");
        sb.append(((C0668gn) this.f1027b).f1130a.getPageNum());
        String building = ((C0668gn) this.f1027b).f1130a.getBuilding();
        if (building != null && building.trim().length() > 0) {
            sb.append("&building=");
            sb.append(((C0668gn) this.f1027b).f1130a.getBuilding());
        }
        String strB3 = m1874b(((C0668gn) this.f1027b).f1130a.getCategory());
        if (!m2095c(strB3)) {
            sb.append("&types=");
            sb.append(strB3);
        }
        String strA = m2094a(((C0668gn) this.f1027b).f1130a.getShowFields());
        if (strA != null) {
            sb.append("&show_fields=");
            sb.append(strA);
        }
        sb.append("&key=");
        sb.append(C0716ih.m2415f(this.f1030e));
        if (((C0668gn) this.f1027b).f1130a.getCityLimit()) {
            sb.append("&citylimit=true");
        } else {
            sb.append("&citylimit=false");
        }
        if (this.f1122h) {
            if (((C0668gn) this.f1027b).f1130a.isSpecial()) {
                sb.append("&special=1");
            } else {
                sb.append("&special=0");
            }
        }
        String channel = ((C0668gn) this.f1027b).f1130a.getChannel();
        if (!TextUtils.isEmpty(channel)) {
            sb.append("&channel=");
            sb.append(channel);
        }
        String premium = ((C0668gn) this.f1027b).f1130a.getPremium();
        if (!TextUtils.isEmpty(premium)) {
            sb.append("&permium=");
            sb.append(premium);
        }
        if (((C0668gn) this.f1027b).f1131b == null && ((C0668gn) this.f1027b).f1130a.getLocation() != null) {
            sb.append("&sortrule=");
            sb.append(m2107b(((C0668gn) this.f1027b).f1130a.isDistanceSort()));
            double dM1903a6 = C0644fq.m1903a(((C0668gn) this.f1027b).f1130a.getLocation().getLongitude());
            double dM1903a7 = C0644fq.m1903a(((C0668gn) this.f1027b).f1130a.getLocation().getLatitude());
            sb.append("&location=");
            sb.append(dM1903a6 + "," + dM1903a7);
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: f */
    private static C0672gr m2109f() {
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
        if (this.f1122h) {
            C0672gr c0672grM2109f = m2109f();
            double dM2141a = c0672grM2109f != null ? c0672grM2109f.m2141a() : 0.0d;
            bVar.f1139a = getURL() + m2106a(false) + "language=" + ServiceSettings.getInstance().getLanguage();
            if (((C0668gn) this.f1027b).f1131b.getShape().equals("Bound")) {
                bVar.f1140b = new C0672gr.a(C0644fq.m1903a(((C0668gn) this.f1027b).f1131b.getCenter().getLatitude()), C0644fq.m1903a(((C0668gn) this.f1027b).f1131b.getCenter().getLongitude()), dM2141a);
            }
        } else {
            bVar.f1139a = getURL() + mo1842c() + "language=" + ServiceSettings.getInstance().getLanguage();
        }
        return bVar;
    }
}
