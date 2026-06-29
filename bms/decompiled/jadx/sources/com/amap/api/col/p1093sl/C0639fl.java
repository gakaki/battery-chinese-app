package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.busline.BusLineQuery;
import com.amap.api.services.busline.BusLineResult;
import com.amap.api.services.busline.BusStationQuery;
import com.amap.api.services.busline.BusStationResult;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.SuggestionCity;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fl */
/* JADX INFO: compiled from: BusSearchServerHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0639fl<T> extends AbstractC0636fi<T, Object> {

    /* JADX INFO: renamed from: g */
    private int f1033g;

    /* JADX INFO: renamed from: h */
    private List<String> f1034h;

    /* JADX INFO: renamed from: i */
    private List<SuggestionCity> f1035i;

    public C0639fl(Context context, T t) {
        super(context, t);
        this.f1033g = 0;
        this.f1034h = new ArrayList();
        this.f1035i = new ArrayList();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        String str;
        if (!(this.f1027b instanceof BusLineQuery)) {
            str = "stopname";
        } else if (((BusLineQuery) this.f1027b).getCategory() == BusLineQuery.SearchType.BY_LINE_ID) {
            str = "lineid";
        } else {
            str = ((BusLineQuery) this.f1027b).getCategory() == BusLineQuery.SearchType.BY_LINE_NAME ? "linename" : "";
        }
        return C0643fp.m1896a() + "/bus/" + str + Operators.CONDITION_IF_STRING;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final Object mo1841a(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("suggestion");
            if (jSONObjectOptJSONObject != null) {
                this.f1035i = C0652fy.m1947a(jSONObjectOptJSONObject);
                this.f1034h = C0652fy.m1963b(jSONObjectOptJSONObject);
            }
            this.f1033g = jSONObject.optInt("count");
            if (this.f1027b instanceof BusLineQuery) {
                return BusLineResult.createPagedResult((BusLineQuery) this.f1027b, this.f1033g, this.f1035i, this.f1034h, C0652fy.m1992h(jSONObject));
            }
            return BusStationResult.createPagedResult((BusStationQuery) this.f1027b, this.f1033g, this.f1035i, this.f1034h, C0652fy.m1989g(jSONObject));
        } catch (Exception e) {
            C0644fq.m1911a(e, "BusSearchServerHandler", "paseJSON");
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuilder sb = new StringBuilder("output=json");
        if (this.f1027b instanceof BusLineQuery) {
            BusLineQuery busLineQuery = (BusLineQuery) this.f1027b;
            if (!TextUtils.isEmpty(busLineQuery.getExtensions())) {
                sb.append("&extensions=");
                sb.append(busLineQuery.getExtensions());
            } else {
                sb.append("&extensions=base");
            }
            if (busLineQuery.getCategory() == BusLineQuery.SearchType.BY_LINE_ID) {
                sb.append("&id=");
                sb.append(m1874b(((BusLineQuery) this.f1027b).getQueryString()));
            } else {
                String city = busLineQuery.getCity();
                if (!C0652fy.m1995i(city)) {
                    String strB = m1874b(city);
                    sb.append("&city=");
                    sb.append(strB);
                }
                sb.append("&keywords=" + m1874b(busLineQuery.getQueryString()));
                sb.append("&offset=" + busLineQuery.getPageSize());
                sb.append("&page=" + busLineQuery.getPageNumber());
            }
        } else {
            BusStationQuery busStationQuery = (BusStationQuery) this.f1027b;
            String city2 = busStationQuery.getCity();
            if (!C0652fy.m1995i(city2)) {
                String strB2 = m1874b(city2);
                sb.append("&city=");
                sb.append(strB2);
            }
            sb.append("&keywords=" + m1874b(busStationQuery.getQueryString()));
            sb.append("&offset=" + busStationQuery.getPageSize());
            sb.append("&page=" + busStationQuery.getPageNumber());
        }
        sb.append("&key=" + C0716ih.m2415f(this.f1030e));
        return sb.toString();
    }
}
