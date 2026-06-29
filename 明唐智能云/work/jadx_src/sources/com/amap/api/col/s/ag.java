package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.s.am;
import com.amap.api.col.s.ao;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.poisearch.PoiResultV2;
import com.xiaomi.mipush.sdk.Constants;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: PoiSearchKeywordsHandlerV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class ag extends ac<ak, PoiResultV2> {
    private int g;
    private boolean h;

    private static String b(boolean z) {
        return z ? "distance" : "weight";
    }

    public ag(Context context, ak akVar) {
        super(context, akVar);
        this.g = 0;
        this.h = false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.dz
    public final String b() {
        String str = m.c() + "/place";
        if (((ak) this.b).b == null) {
            return str + "/text?";
        }
        if (((ak) this.b).b.getShape().equals("Bound")) {
            String str2 = str + "/around?";
            this.h = true;
            return str2;
        }
        if (!((ak) this.b).b.getShape().equals("Rectangle") && !((ak) this.b).b.getShape().equals("Polygon")) {
            return str;
        }
        return str + "/polygon?";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public PoiResultV2 a(String str) throws AMapException {
        ArrayList<PoiItemV2> arrayList = new ArrayList<>();
        if (str == null) {
            return PoiResultV2.createPagedResult(((ak) this.b).a, ((ak) this.b).b, this.g, arrayList);
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            this.g = jSONObject.optInt("count");
            arrayList = v.d(jSONObject);
        } catch (JSONException e) {
            n.a(e, "PoiSearchKeywordHandler", "paseJSONJSONException");
        } catch (Exception e2) {
            n.a(e2, "PoiSearchKeywordHandler", "paseJSONException");
        }
        return PoiResultV2.createPagedResult(((ak) this.b).a, ((ak) this.b).b, this.g, arrayList);
    }

    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        return a(true);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private String a(boolean z) {
        List<LatLonPoint> polyGonList;
        StringBuilder sb = new StringBuilder();
        sb.append("output=json");
        if (((ak) this.b).b != null) {
            if (((ak) this.b).b.getShape().equals("Bound")) {
                if (z) {
                    double dA = n.a(((ak) this.b).b.getCenter().getLongitude());
                    double dA2 = n.a(((ak) this.b).b.getCenter().getLatitude());
                    sb.append("&location=");
                    sb.append(dA + Constants.ACCEPT_TIME_SEPARATOR_SP + dA2);
                }
                sb.append("&radius=");
                sb.append(((ak) this.b).b.getRange());
                sb.append("&sortrule=");
                sb.append(b(((ak) this.b).b.isDistanceSort()));
            } else if (((ak) this.b).b.getShape().equals("Rectangle")) {
                LatLonPoint lowerLeft = ((ak) this.b).b.getLowerLeft();
                LatLonPoint upperRight = ((ak) this.b).b.getUpperRight();
                double dA3 = n.a(lowerLeft.getLatitude());
                double dA4 = n.a(lowerLeft.getLongitude());
                double dA5 = n.a(upperRight.getLatitude());
                sb.append("&polygon=" + dA4 + Constants.ACCEPT_TIME_SEPARATOR_SP + dA3 + ";" + n.a(upperRight.getLongitude()) + Constants.ACCEPT_TIME_SEPARATOR_SP + dA5);
            } else if (((ak) this.b).b.getShape().equals("Polygon") && (polyGonList = ((ak) this.b).b.getPolyGonList()) != null && polyGonList.size() > 0) {
                sb.append("&polygon=" + n.a(polyGonList));
            }
        }
        String city = ((ak) this.b).a.getCity();
        if (!c(city)) {
            String strB = b(city);
            sb.append("&region=");
            sb.append(strB);
        }
        String strB2 = b(((ak) this.b).a.getQueryString());
        if (!c(strB2)) {
            sb.append("&keywords=");
            sb.append(strB2);
        }
        sb.append("&page_size=");
        sb.append(((ak) this.b).a.getPageSize());
        sb.append("&page_num=");
        sb.append(((ak) this.b).a.getPageNum());
        String building = ((ak) this.b).a.getBuilding();
        if (building != null && building.trim().length() > 0) {
            sb.append("&building=");
            sb.append(((ak) this.b).a.getBuilding());
        }
        String strB3 = b(((ak) this.b).a.getCategory());
        if (!c(strB3)) {
            sb.append("&types=");
            sb.append(strB3);
        }
        String strA = a(((ak) this.b).a.getShowFields());
        if (strA != null) {
            sb.append("&show_fields=");
            sb.append(strA);
        }
        sb.append("&key=");
        sb.append(bw.f(this.e));
        if (((ak) this.b).a.getCityLimit()) {
            sb.append("&citylimit=true");
        } else {
            sb.append("&citylimit=false");
        }
        if (this.h) {
            if (((ak) this.b).a.isSpecial()) {
                sb.append("&special=1");
            } else {
                sb.append("&special=0");
            }
        }
        String channel = ((ak) this.b).a.getChannel();
        if (!TextUtils.isEmpty(channel)) {
            sb.append("&channel=");
            sb.append(channel);
        }
        String premium = ((ak) this.b).a.getPremium();
        if (!TextUtils.isEmpty(premium)) {
            sb.append("&permium=");
            sb.append(premium);
        }
        if (((ak) this.b).b == null && ((ak) this.b).a.getLocation() != null) {
            sb.append("&sortrule=");
            sb.append(b(((ak) this.b).a.isDistanceSort()));
            double dA6 = n.a(((ak) this.b).a.getLocation().getLongitude());
            double dA7 = n.a(((ak) this.b).a.getLocation().getLatitude());
            sb.append("&location=");
            sb.append(dA6 + Constants.ACCEPT_TIME_SEPARATOR_SP + dA7);
        }
        return sb.toString();
    }

    private static ao j() {
        an anVarA = am.a().a("regeo");
        if (anVarA == null) {
            return null;
        }
        return (ao) anVarA;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.e
    protected final am.b e() {
        am.b bVar = new am.b();
        if (this.h) {
            ao aoVarJ = j();
            double dA = aoVarJ != null ? aoVarJ.a() : 0.0d;
            bVar.a = b() + a(false) + "language=" + ServiceSettings.getInstance().getLanguage();
            if (((ak) this.b).b.getShape().equals("Bound")) {
                bVar.b = new ao.a(n.a(((ak) this.b).b.getCenter().getLatitude()), n.a(((ak) this.b).b.getCenter().getLongitude()), dA);
            }
        } else {
            bVar.a = b() + a_() + "language=" + ServiceSettings.getInstance().getLanguage();
        }
        return bVar;
    }
}
