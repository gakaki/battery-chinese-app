package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.district.DistrictResult;
import com.amap.api.services.district.DistrictSearchQuery;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fs */
/* JADX INFO: compiled from: DistrictServerHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0646fs extends AbstractC0636fi<DistrictSearchQuery, DistrictResult> {
    public C0646fs(Context context, DistrictSearchQuery districtSearchQuery) {
        super(context, districtSearchQuery);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("output=json&page=");
        stringBuffer.append(((DistrictSearchQuery) this.f1027b).getPageNum());
        stringBuffer.append("&offset=").append(((DistrictSearchQuery) this.f1027b).getPageSize());
        if (((DistrictSearchQuery) this.f1027b).isShowBoundary()) {
            stringBuffer.append("&extensions=all");
        } else {
            stringBuffer.append("&extensions=base");
        }
        if (((DistrictSearchQuery) this.f1027b).checkKeyWords()) {
            stringBuffer.append("&keywords=").append(m1874b(((DistrictSearchQuery) this.f1027b).getKeywords()));
        }
        stringBuffer.append("&key=" + C0716ih.m2415f(this.f1030e));
        stringBuffer.append("&subdistrict=" + String.valueOf(((DistrictSearchQuery) this.f1027b).getSubDistrict()));
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public DistrictResult mo1841a(String str) throws AMapException {
        ArrayList arrayList = new ArrayList();
        DistrictResult districtResult = new DistrictResult((DistrictSearchQuery) this.f1027b, arrayList);
        try {
            JSONObject jSONObject = new JSONObject(str);
            districtResult.setPageCount(jSONObject.optInt("count"));
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("districts");
            if (jSONArrayOptJSONArray == null) {
                return districtResult;
            }
            C0652fy.m1959a(jSONArrayOptJSONArray, arrayList, null);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "DistrictServerHandler", "paseJSONJSONException");
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "DistrictServerHandler", "paseJSONException");
        }
        return districtResult;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/config/district?";
    }
}
