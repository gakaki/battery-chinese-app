package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.cloud.CloudItem;
import com.amap.api.services.cloud.CloudItemDetail;
import com.amap.api.services.cloud.CloudResult;
import com.amap.api.services.cloud.CloudSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.district.DistrictSearchQuery;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Hashtable;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fo */
/* JADX INFO: compiled from: CloudSearchKeywordsHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0642fo extends AbstractC0640fm<CloudSearch.Query, CloudResult> {

    /* JADX INFO: renamed from: g */
    private int f1036g;

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return null;
    }

    public C0642fo(Context context, CloudSearch.Query query) {
        super(context, query);
        this.f1036g = 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        String str = C0643fp.m1900e() + "/datasearch";
        String shape = ((CloudSearch.Query) this.f1027b).getBound().getShape();
        if (shape.equals("Bound")) {
            return str + "/around";
        }
        if (shape.equals("Polygon") || shape.equals("Rectangle")) {
            return str + "/polygon";
        }
        if (!shape.equals(CloudSearch.SearchBound.LOCAL_SHAPE)) {
            return str;
        }
        return str + "/local";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public CloudResult mo1841a(String str) throws AMapException {
        ArrayList<CloudItem> arrayListM1890d = null;
        if (str == null || str.equals("")) {
            return CloudResult.createPagedResult((CloudSearch.Query) this.f1027b, this.f1036g, ((CloudSearch.Query) this.f1027b).getBound(), ((CloudSearch.Query) this.f1027b).getPageSize(), null);
        }
        try {
            arrayListM1890d = m1890d(new JSONObject(str));
        } catch (JSONException e) {
            e.printStackTrace();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return CloudResult.createPagedResult((CloudSearch.Query) this.f1027b, this.f1036g, ((CloudSearch.Query) this.f1027b).getBound(), ((CloudSearch.Query) this.f1027b).getPageSize(), arrayListM1890d);
    }

    /* JADX INFO: renamed from: d */
    private ArrayList<CloudItem> m1890d(JSONObject jSONObject) throws JSONException {
        ArrayList<CloudItem> arrayList = new ArrayList<>();
        JSONArray jSONArrayA = m1879a(jSONObject);
        if (jSONArrayA == null) {
            return arrayList;
        }
        this.f1036g = m1881b(jSONObject);
        for (int i = 0; i < jSONArrayA.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayA.optJSONObject(i);
            CloudItemDetail cloudItemDetailC = m1882c(jSONObjectOptJSONObject);
            m1880a(cloudItemDetailC, jSONObjectOptJSONObject);
            arrayList.add(cloudItemDetailC);
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1030e));
        hashtable.put("output", "json");
        if (((CloudSearch.Query) this.f1027b).getBound() != null) {
            if (((CloudSearch.Query) this.f1027b).getBound().getShape().equals("Bound")) {
                hashtable.put("center", C0644fq.m1903a(((CloudSearch.Query) this.f1027b).getBound().getCenter().getLongitude()) + "," + C0644fq.m1903a(((CloudSearch.Query) this.f1027b).getBound().getCenter().getLatitude()));
                StringBuilder sb = new StringBuilder();
                sb.append(((CloudSearch.Query) this.f1027b).getBound().getRange());
                hashtable.put(Constant.Name.RADIUS, sb.toString());
            } else if (((CloudSearch.Query) this.f1027b).getBound().getShape().equals("Rectangle")) {
                LatLonPoint lowerLeft = ((CloudSearch.Query) this.f1027b).getBound().getLowerLeft();
                LatLonPoint upperRight = ((CloudSearch.Query) this.f1027b).getBound().getUpperRight();
                double dM1903a = C0644fq.m1903a(lowerLeft.getLatitude());
                double dM1903a2 = C0644fq.m1903a(lowerLeft.getLongitude());
                double dM1903a3 = C0644fq.m1903a(upperRight.getLatitude());
                hashtable.put("polygon", dM1903a2 + "," + dM1903a + ";" + C0644fq.m1903a(upperRight.getLongitude()) + "," + dM1903a3);
            } else if (((CloudSearch.Query) this.f1027b).getBound().getShape().equals("Polygon")) {
                List<LatLonPoint> polyGonList = ((CloudSearch.Query) this.f1027b).getBound().getPolyGonList();
                if (polyGonList != null && polyGonList.size() > 0) {
                    hashtable.put("polygon", C0644fq.m1909a(polyGonList, ";"));
                }
            } else if (((CloudSearch.Query) this.f1027b).getBound().getShape().equals(CloudSearch.SearchBound.LOCAL_SHAPE)) {
                hashtable.put(DistrictSearchQuery.KEYWORDS_CITY, ((CloudSearch.Query) this.f1027b).getBound().getCity());
            }
        }
        hashtable.put("layerId", ((CloudSearch.Query) this.f1027b).getTableID());
        if (!C0644fq.m1912a(m1892f())) {
            hashtable.put("sortrule", m1892f());
        }
        String strM1894g = m1894g();
        if (!C0644fq.m1912a(strM1894g)) {
            hashtable.put(Constants.Name.FILTER, strM1894g);
        }
        String queryString = ((CloudSearch.Query) this.f1027b).getQueryString();
        if (queryString != null && !"".equals(queryString)) {
            hashtable.put("keywords", queryString);
        } else {
            hashtable.put("keywords", "");
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(((CloudSearch.Query) this.f1027b).getPageSize());
        hashtable.put(Constants.Name.PAGE_SIZE, sb2.toString());
        StringBuilder sb3 = new StringBuilder();
        sb3.append(((CloudSearch.Query) this.f1027b).getPageNum());
        hashtable.put("pageNum", sb3.toString());
        String strM2481a = C0719ik.m2481a();
        String strM2483a = C0719ik.m2483a(this.f1030e, strM2481a, m1886a(hashtable));
        hashtable.put("ts", strM2481a);
        hashtable.put("scode", strM2483a);
        return hashtable;
    }

    /* JADX INFO: renamed from: d */
    private static String m1889d(String str) {
        return str != null ? str.replace(Operators.AND, "%26%26") : str;
    }

    /* JADX INFO: renamed from: e */
    private static String m1891e(String str) {
        return str != null ? str.replace("%26%26", Operators.AND) : str;
    }

    /* JADX INFO: renamed from: a */
    private static String m1886a(Map<String, String> map) {
        return m1893f(m1887b(map));
    }

    /* JADX INFO: renamed from: f */
    private static String m1893f(String str) {
        try {
            if (TextUtils.isEmpty(str)) {
                return "";
            }
            str = m1889d(str);
            String[] strArrSplit = str.split("&");
            Arrays.sort(strArrSplit);
            StringBuffer stringBuffer = new StringBuffer();
            for (String str2 : strArrSplit) {
                stringBuffer.append(str2);
                stringBuffer.append("&");
            }
            String strM1891e = m1891e(stringBuffer.toString());
            if (strM1891e.length() > 1) {
                return (String) strM1891e.subSequence(0, strM1891e.length() - 1);
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "ut", "sPa");
        }
        return str;
    }

    /* JADX INFO: renamed from: b */
    private static String m1887b(Map<String, String> map) {
        if (map == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (sb.length() > 0) {
                sb.append("&");
            }
            sb.append(entry.getKey());
            sb.append("=");
            sb.append(entry.getValue());
        }
        return sb.toString();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: f */
    private String m1892f() {
        return ((CloudSearch.Query) this.f1027b).getSortingrules() != null ? ((CloudSearch.Query) this.f1027b).getSortingrules().toString() : "";
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: g */
    private String m1894g() {
        StringBuffer stringBuffer = new StringBuffer();
        String filterString = ((CloudSearch.Query) this.f1027b).getFilterString();
        String filterNumString = ((CloudSearch.Query) this.f1027b).getFilterNumString();
        stringBuffer.append(filterString);
        if (!C0644fq.m1912a(filterString) && !C0644fq.m1912a(filterNumString)) {
            stringBuffer.append(Operators.AND);
        }
        stringBuffer.append(filterNumString);
        return stringBuffer.toString();
    }
}
