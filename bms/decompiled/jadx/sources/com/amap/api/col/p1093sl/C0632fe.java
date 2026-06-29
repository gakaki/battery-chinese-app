package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.auto.AutoTChargeStationResult;
import com.amap.api.services.auto.AutoTSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fe */
/* JADX INFO: compiled from: AutoTPoiSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0632fe extends AbstractC0636fi<AutoTSearch.Query, AutoTChargeStationResult> {

    /* JADX INFO: renamed from: g */
    private C0631fd f1025g;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1840c(str);
    }

    public C0632fe(Context context, AutoTSearch.Query query) {
        super(context, query);
        this.f1025g = null;
        this.f1025g = new C0631fd(context);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuilder sb = new StringBuilder(this.f1025g.m1839a());
        String adCode = ((AutoTSearch.Query) this.f1027b).getAdCode();
        if (!TextUtils.isEmpty(adCode)) {
            sb.append("&adcode=");
            sb.append(m1874b(adCode));
        }
        String city = ((AutoTSearch.Query) this.f1027b).getCity();
        if (!TextUtils.isEmpty(city)) {
            sb.append("&city=");
            sb.append(m1874b(city));
        }
        String dataType = ((AutoTSearch.Query) this.f1027b).getDataType();
        if (!TextUtils.isEmpty(dataType)) {
            sb.append("&data_type=");
            sb.append(m1874b(dataType));
        }
        String geoObj = ((AutoTSearch.Query) this.f1027b).getGeoObj();
        if (!TextUtils.isEmpty(geoObj)) {
            sb.append("&geoobj=");
            sb.append(m1874b(geoObj));
        }
        String keywords = ((AutoTSearch.Query) this.f1027b).getKeywords();
        if (!TextUtils.isEmpty(keywords)) {
            sb.append("&keywords=");
            sb.append(m1874b(keywords));
        }
        sb.append("&pagenum=");
        sb.append(((AutoTSearch.Query) this.f1027b).getPageNum());
        sb.append("&pagesize=");
        sb.append(((AutoTSearch.Query) this.f1027b).getPageSize());
        sb.append("&qii=");
        sb.append(((AutoTSearch.Query) this.f1027b).isQii());
        String queryType = ((AutoTSearch.Query) this.f1027b).getQueryType();
        if (!TextUtils.isEmpty(queryType)) {
            sb.append("&query_type=");
            sb.append(m1874b(queryType));
        }
        sb.append("&range=");
        sb.append(((AutoTSearch.Query) this.f1027b).getRange());
        LatLonPoint latLonPoint = ((AutoTSearch.Query) this.f1027b).getLatLonPoint();
        if (latLonPoint != null) {
            sb.append("&longitude=");
            sb.append(latLonPoint.getLongitude());
            sb.append("&latitude=");
            sb.append(latLonPoint.getLatitude());
        }
        String userLoc = ((AutoTSearch.Query) this.f1027b).getUserLoc();
        if (!TextUtils.isEmpty(userLoc)) {
            sb.append("&user_loc=");
            sb.append(m1874b(userLoc));
        }
        String userCity = ((AutoTSearch.Query) this.f1027b).getUserCity();
        if (!TextUtils.isEmpty(userCity)) {
            sb.append("&user_city=");
            sb.append(m1874b(userCity));
        }
        AutoTSearch.FilterBox filterBox = ((AutoTSearch.Query) this.f1027b).getFilterBox();
        if (filterBox != null) {
            String retainState = filterBox.getRetainState();
            if (!TextUtils.isEmpty(retainState)) {
                sb.append("&retain_state=");
                sb.append(m1874b(retainState));
            }
            String checkedLevel = filterBox.getCheckedLevel();
            if (!TextUtils.isEmpty(checkedLevel)) {
                sb.append("&checked_level=");
                sb.append(m1874b(checkedLevel));
            }
            String classifyV2Data = filterBox.getClassifyV2Data();
            if (!TextUtils.isEmpty(classifyV2Data)) {
                sb.append("&classify_v2_data=");
                sb.append(m1874b(classifyV2Data));
            }
            String classifyV2Level2Data = filterBox.getClassifyV2Level2Data();
            if (!TextUtils.isEmpty(classifyV2Level2Data)) {
                sb.append("&classify_v2_level2_data=");
                sb.append(m1874b(classifyV2Level2Data));
            }
            String classifyV2Level3Data = filterBox.getClassifyV2Level3Data();
            if (!TextUtils.isEmpty(classifyV2Level3Data)) {
                sb.append("&classify_v2_level3_data=");
                sb.append(m1874b(classifyV2Level3Data));
            }
        }
        return sb.toString();
    }

    /* JADX INFO: renamed from: c */
    private static AutoTChargeStationResult m1840c(String str) throws AMapException {
        try {
            return C0633ff.m1843a(new JSONObject(str));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        try {
            String strM1862a = C0634fg.m1862a(new HashMap(), ((AutoTSearch.Query) this.f1027b).getAccessKey());
            return C0643fp.m1901f() + "/ws/mapapi/poi/infolite/auto?" + strM1862a + "&Signature=" + C0634fg.m1861a("POST", strM1862a, ((AutoTSearch.Query) this.f1027b).getSecretKey());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
