package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.geocoder.GeocodeAddress;
import com.amap.api.services.geocoder.GeocodeQuery;
import java.util.ArrayList;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fw */
/* JADX INFO: compiled from: GeocodingHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0650fw extends AbstractC0636fi<GeocodeQuery, ArrayList<GeocodeAddress>> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1923c(str);
    }

    public C0650fw(Context context, GeocodeQuery geocodeQuery) {
        super(context, geocodeQuery);
    }

    /* JADX INFO: renamed from: c */
    private static ArrayList<GeocodeAddress> m1923c(String str) throws AMapException {
        ArrayList<GeocodeAddress> arrayList = new ArrayList<>();
        try {
            JSONObject jSONObject = new JSONObject(str);
            return (jSONObject.has("count") && jSONObject.getInt("count") > 0) ? C0652fy.m1994i(jSONObject) : arrayList;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "GeocodingHandler", "paseJSONJSONException");
            return arrayList;
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "GeocodingHandler", "paseJSONException");
            return arrayList;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/geocode/geo?";
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("output=json&address=");
        stringBuffer.append(m1874b(((GeocodeQuery) this.f1027b).getLocationName()));
        String city = ((GeocodeQuery) this.f1027b).getCity();
        if (!C0652fy.m1995i(city)) {
            stringBuffer.append("&city=").append(m1874b(city));
        }
        if (!C0652fy.m1995i(((GeocodeQuery) this.f1027b).getCountry())) {
            stringBuffer.append("&country=").append(m1874b(((GeocodeQuery) this.f1027b).getCountry()));
        }
        stringBuffer.append("&key=" + C0716ih.m2415f(this.f1030e));
        return stringBuffer.toString();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: e */
    protected final C0670gp.b mo1873e() {
        C0670gp.b bVar = new C0670gp.b();
        bVar.f1139a = getURL() + mo1842c() + "language=" + ServiceSettings.getInstance().getLanguage();
        return bVar;
    }
}
