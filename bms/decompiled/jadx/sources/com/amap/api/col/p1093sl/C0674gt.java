package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.col.p1093sl.C0672gr;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.ServiceSettings;
import com.amap.api.services.geocoder.RegeocodeAddress;
import com.amap.api.services.geocoder.RegeocodeQuery;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gt */
/* JADX INFO: compiled from: ReverseGeocodingHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0674gt extends AbstractC0636fi<RegeocodeQuery, RegeocodeAddress> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m2173c(str);
    }

    public C0674gt(Context context, RegeocodeQuery regeocodeQuery) {
        super(context, regeocodeQuery);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/geocode/regeo?";
    }

    /* JADX INFO: renamed from: c */
    private static RegeocodeAddress m2173c(String str) throws AMapException {
        RegeocodeAddress regeocodeAddress = new RegeocodeAddress();
        try {
            JSONObject jSONObjectOptJSONObject = new JSONObject(str).optJSONObject("regeocode");
            if (jSONObjectOptJSONObject == null) {
                return regeocodeAddress;
            }
            regeocodeAddress.setFormatAddress(C0652fy.m1946a(jSONObjectOptJSONObject, "formatted_address"));
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("addressComponent");
            if (jSONObjectOptJSONObject2 != null) {
                C0652fy.m1960a(jSONObjectOptJSONObject2, regeocodeAddress);
            }
            regeocodeAddress.setPois(C0652fy.m1971c(jSONObjectOptJSONObject));
            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("roads");
            if (jSONArrayOptJSONArray != null) {
                C0652fy.m1968b(jSONArrayOptJSONArray, regeocodeAddress);
            }
            JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("roadinters");
            if (jSONArrayOptJSONArray2 != null) {
                C0652fy.m1958a(jSONArrayOptJSONArray2, regeocodeAddress);
            }
            JSONArray jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("aois");
            if (jSONArrayOptJSONArray3 != null) {
                C0652fy.m1974c(jSONArrayOptJSONArray3, regeocodeAddress);
            }
        } catch (JSONException e) {
            C0644fq.m1911a(e, "ReverseGeocodingHandler", "paseJSON");
        }
        return regeocodeAddress;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    private String m2172a(boolean z) {
        StringBuilder sb = new StringBuilder("output=json&location=");
        if (z) {
            sb.append(C0644fq.m1903a(((RegeocodeQuery) this.f1027b).getPoint().getLongitude()));
            sb.append(",");
            sb.append(C0644fq.m1903a(((RegeocodeQuery) this.f1027b).getPoint().getLatitude()));
        }
        if (!TextUtils.isEmpty(((RegeocodeQuery) this.f1027b).getPoiType())) {
            sb.append("&poitype=");
            sb.append(((RegeocodeQuery) this.f1027b).getPoiType());
        }
        if (!TextUtils.isEmpty(((RegeocodeQuery) this.f1027b).getMode())) {
            sb.append("&mode=");
            sb.append(((RegeocodeQuery) this.f1027b).getMode());
        }
        if (!TextUtils.isEmpty(((RegeocodeQuery) this.f1027b).getExtensions())) {
            sb.append("&extensions=");
            sb.append(((RegeocodeQuery) this.f1027b).getExtensions());
        } else {
            sb.append("&extensions=base");
        }
        sb.append("&radius=");
        sb.append((int) ((RegeocodeQuery) this.f1027b).getRadius());
        sb.append("&coordsys=");
        sb.append(((RegeocodeQuery) this.f1027b).getLatLonType());
        sb.append("&key=");
        sb.append(C0716ih.m2415f(this.f1030e));
        return sb.toString();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return m2172a(true);
    }

    /* JADX INFO: renamed from: f */
    private static C0672gr m2174f() {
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
        C0672gr c0672grM2174f = m2174f();
        double dM2141a = c0672grM2174f != null ? c0672grM2174f.m2141a() : 0.0d;
        C0670gp.b bVar = new C0670gp.b();
        bVar.f1139a = getURL() + m2172a(false) + "language=" + ServiceSettings.getInstance().getLanguage();
        if (this.f1027b != 0 && ((RegeocodeQuery) this.f1027b).getPoint() != null) {
            bVar.f1140b = new C0672gr.a(((RegeocodeQuery) this.f1027b).getPoint().getLatitude(), ((RegeocodeQuery) this.f1027b).getPoint().getLongitude(), dM2141a);
        }
        return bVar;
    }
}
