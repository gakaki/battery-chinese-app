package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import androidtranscoder.format.MediaFormatExtraConstants;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.amap.api.services.busline.BusLineItem;
import com.amap.api.services.busline.BusStationItem;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.core.SuggestionCity;
import com.amap.api.services.district.DistrictItem;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.api.services.geocoder.AoiItem;
import com.amap.api.services.geocoder.BusinessArea;
import com.amap.api.services.geocoder.GeocodeAddress;
import com.amap.api.services.geocoder.RegeocodeAddress;
import com.amap.api.services.geocoder.RegeocodeRoad;
import com.amap.api.services.geocoder.StreetNumber;
import com.amap.api.services.help.Tip;
import com.amap.api.services.nearby.NearbyInfo;
import com.amap.api.services.poisearch.Business;
import com.amap.api.services.poisearch.IndoorData;
import com.amap.api.services.poisearch.IndoorDataV2;
import com.amap.api.services.poisearch.Photo;
import com.amap.api.services.poisearch.PoiItemExtension;
import com.amap.api.services.poisearch.PoiNavi;
import com.amap.api.services.poisearch.SubPoiItem;
import com.amap.api.services.poisearch.SubPoiItemV2;
import com.amap.api.services.road.Crossroad;
import com.amap.api.services.route.BusPath;
import com.amap.api.services.route.BusPathV2;
import com.amap.api.services.route.BusRouteResult;
import com.amap.api.services.route.BusRouteResultV2;
import com.amap.api.services.route.BusStep;
import com.amap.api.services.route.BusStepV2;
import com.amap.api.services.route.ChargeStationInfo;
import com.amap.api.services.route.Cost;
import com.amap.api.services.route.DistanceItem;
import com.amap.api.services.route.DistanceResult;
import com.amap.api.services.route.District;
import com.amap.api.services.route.Doorway;
import com.amap.api.services.route.DrivePath;
import com.amap.api.services.route.DrivePathV2;
import com.amap.api.services.route.DrivePlanPath;
import com.amap.api.services.route.DrivePlanStep;
import com.amap.api.services.route.DriveRoutePlanResult;
import com.amap.api.services.route.DriveRouteResult;
import com.amap.api.services.route.DriveRouteResultV2;
import com.amap.api.services.route.DriveStep;
import com.amap.api.services.route.DriveStepV2;
import com.amap.api.services.route.ElecConsumeInfo;
import com.amap.api.services.route.Navi;
import com.amap.api.services.route.Path;
import com.amap.api.services.route.Railway;
import com.amap.api.services.route.RailwaySpace;
import com.amap.api.services.route.RailwayStationItem;
import com.amap.api.services.route.RidePath;
import com.amap.api.services.route.RideRouteResult;
import com.amap.api.services.route.RideRouteResultV2;
import com.amap.api.services.route.RideStep;
import com.amap.api.services.route.RouteBusLineItem;
import com.amap.api.services.route.RouteBusWalkItem;
import com.amap.api.services.route.RouteRailwayItem;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.RouteSearchCity;
import com.amap.api.services.route.TMC;
import com.amap.api.services.route.TaxiItem;
import com.amap.api.services.route.TaxiItemV2;
import com.amap.api.services.route.TimeInfo;
import com.amap.api.services.route.TimeInfosElement;
import com.amap.api.services.route.TruckPath;
import com.amap.api.services.route.TruckRouteRestult;
import com.amap.api.services.route.TruckStep;
import com.amap.api.services.route.WalkPath;
import com.amap.api.services.route.WalkRouteResult;
import com.amap.api.services.route.WalkRouteResultV2;
import com.amap.api.services.route.WalkStep;
import com.amap.api.services.routepoisearch.RoutePOIItem;
import com.amap.api.services.weather.LocalDayWeatherForecast;
import com.amap.api.services.weather.LocalWeatherForecast;
import com.amap.api.services.weather.LocalWeatherLive;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.richtext.node.RichTextNode;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fy */
/* JADX INFO: compiled from: JSONHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0652fy {

    /* JADX INFO: renamed from: a */
    private static String[] f1041a = {"010", "021", "022", "023", "1852", "1853"};

    /* JADX WARN: Removed duplicated region for block: B:14:0x0047  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static ArrayList<NearbyInfo> m1948a(JSONObject jSONObject, boolean z) throws JSONException {
        double dM2018u;
        double dM2018u2;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("datas");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() == 0) {
            return new ArrayList<>();
        }
        ArrayList<NearbyInfo> arrayList = new ArrayList<>();
        int length = jSONArrayOptJSONArray.length();
        for (int i = 0; i < length; i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            String strM1946a = m1946a(jSONObjectOptJSONObject, "userid");
            String strM1946a2 = m1946a(jSONObjectOptJSONObject, "location");
            if (strM1946a2 != null) {
                String[] strArrSplit = strM1946a2.split(",");
                if (strArrSplit.length == 2) {
                    dM2018u = m2018u(strArrSplit[0]);
                    dM2018u2 = m2018u(strArrSplit[1]);
                } else {
                    dM2018u = 0.0d;
                    dM2018u2 = 0.0d;
                }
            }
            String strM1946a3 = m1946a(jSONObjectOptJSONObject, "distance");
            long jM2020v = m2020v(m1946a(jSONObjectOptJSONObject, "updatetime"));
            int iM2014s = m2014s(strM1946a3);
            LatLonPoint latLonPoint = new LatLonPoint(dM2018u2, dM2018u);
            NearbyInfo nearbyInfo = new NearbyInfo();
            nearbyInfo.setUserID(strM1946a);
            nearbyInfo.setTimeStamp(jM2020v);
            nearbyInfo.setPoint(latLonPoint);
            if (z) {
                nearbyInfo.setDrivingDistance(iM2014s);
            } else {
                nearbyInfo.setDistance(iM2014s);
            }
            arrayList.add(nearbyInfo);
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public static ArrayList<SuggestionCity> m1947a(JSONObject jSONObject) throws JSONException, NumberFormatException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList<SuggestionCity> arrayList = new ArrayList<>();
        if (!jSONObject.has("cities") || (jSONArrayOptJSONArray = jSONObject.optJSONArray("cities")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(new SuggestionCity(m1946a(jSONObjectOptJSONObject, "name"), m1946a(jSONObjectOptJSONObject, "citycode"), m1946a(jSONObjectOptJSONObject, "adcode"), m2014s(m1946a(jSONObjectOptJSONObject, "num"))));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: b */
    public static ArrayList<String> m1963b(JSONObject jSONObject) throws JSONException {
        ArrayList<String> arrayList = new ArrayList<>();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("keywords");
        if (jSONArrayOptJSONArray == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            arrayList.add(jSONArrayOptJSONArray.optString(i));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: c */
    public static ArrayList<PoiItem> m1971c(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList<PoiItem> arrayList = new ArrayList<>();
        if (jSONObject != null && (jSONArrayOptJSONArray = jSONObject.optJSONArray("pois")) != null && jSONArrayOptJSONArray.length() != 0) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    arrayList.add(m1980e(jSONObjectOptJSONObject));
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: d */
    public static ArrayList<PoiItemV2> m1976d(JSONObject jSONObject) throws JSONException {
        ArrayList<PoiItemV2> arrayList = new ArrayList<>();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("pois");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() != 0) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    arrayList.add(m1984f(jSONObjectOptJSONObject));
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: e */
    public static PoiItem m1980e(JSONObject jSONObject) throws JSONException {
        PoiItem poiItem = new PoiItem(m1946a(jSONObject, "id"), m1969c(jSONObject, "location"), m1946a(jSONObject, "name"), m1946a(jSONObject, "address"));
        poiItem.setAdCode(m1946a(jSONObject, "adcode"));
        poiItem.setProvinceName(m1946a(jSONObject, "pname"));
        poiItem.setCityName(m1946a(jSONObject, "cityname"));
        poiItem.setAdName(m1946a(jSONObject, "adname"));
        poiItem.setCityCode(m1946a(jSONObject, "citycode"));
        poiItem.setProvinceCode(m1946a(jSONObject, "pcode"));
        poiItem.setDirection(m1946a(jSONObject, "direction"));
        if (jSONObject.has("distance")) {
            String strM1946a = m1946a(jSONObject, "distance");
            if (!m1995i(strM1946a)) {
                try {
                    poiItem.setDistance((int) Float.parseFloat(strM1946a));
                } catch (NumberFormatException e) {
                    C0644fq.m1911a(e, "JSONHelper", "parseBasePoi");
                } catch (Exception e2) {
                    C0644fq.m1911a(e2, "JSONHelper", "parseBasePoi");
                }
            }
        }
        poiItem.setTel(m1946a(jSONObject, Constants.Value.TEL));
        poiItem.setTypeDes(m1946a(jSONObject, "type"));
        poiItem.setEnter(m1969c(jSONObject, "entr_location"));
        poiItem.setExit(m1969c(jSONObject, "exit_location"));
        poiItem.setWebsite(m1946a(jSONObject, "website"));
        poiItem.setPostcode(m1946a(jSONObject, "postcode"));
        String strM1946a2 = m1946a(jSONObject, "business_area");
        if (m1995i(strM1946a2)) {
            strM1946a2 = m1946a(jSONObject, "businessarea");
        }
        poiItem.setBusinessArea(strM1946a2);
        poiItem.setEmail(m1946a(jSONObject, "email"));
        if (m2013r(m1946a(jSONObject, "indoor_map"))) {
            poiItem.setIndoorMap(false);
        } else {
            poiItem.setIndoorMap(true);
        }
        poiItem.setParkingType(m1946a(jSONObject, "parking_type"));
        ArrayList arrayList = new ArrayList();
        if (jSONObject.has(RichTextNode.CHILDREN)) {
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(RichTextNode.CHILDREN);
            if (jSONArrayOptJSONArray != null) {
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        arrayList.add(m2000l(jSONObjectOptJSONObject));
                    }
                }
            }
            poiItem.setSubPois(arrayList);
        }
        poiItem.setIndoorDate(m1981e(jSONObject, "indoor_data"));
        poiItem.setPoiExtension(m1993i(jSONObject, "biz_ext"));
        poiItem.setTypeCode(m1946a(jSONObject, "typecode"));
        poiItem.setShopID(m1946a(jSONObject, "shopid"));
        m1950a(poiItem, jSONObject);
        return poiItem;
    }

    /* JADX INFO: renamed from: f */
    public static PoiItemV2 m1984f(JSONObject jSONObject) throws JSONException {
        PoiItemV2 poiItemV2 = new PoiItemV2(m1946a(jSONObject, "id"), m1969c(jSONObject, "location"), m1946a(jSONObject, "name"), m1946a(jSONObject, "address"));
        poiItemV2.setTypeDes(m1946a(jSONObject, "type"));
        poiItemV2.setTypeCode(m1946a(jSONObject, "typecode"));
        poiItemV2.setProvinceName(m1946a(jSONObject, "pname"));
        poiItemV2.setCityName(m1946a(jSONObject, "cityname"));
        poiItemV2.setAdName(m1946a(jSONObject, "adname"));
        poiItemV2.setProvinceCode(m1946a(jSONObject, "pcode"));
        poiItemV2.setAdCode(m1946a(jSONObject, "adcode"));
        poiItemV2.setCityCode(m1946a(jSONObject, "citycode"));
        ArrayList arrayList = new ArrayList();
        if (jSONObject.has(RichTextNode.CHILDREN)) {
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(RichTextNode.CHILDREN);
            if (jSONArrayOptJSONArray != null) {
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        arrayList.add(m2002m(jSONObjectOptJSONObject));
                    }
                }
            }
            poiItemV2.setSubPois(arrayList);
        }
        poiItemV2.setBusiness(m1987g(jSONObject, "business"));
        poiItemV2.setIndoorData(m1985f(jSONObject, "indoor"));
        poiItemV2.setPoiNavi(m1990h(jSONObject, "navi"));
        m1951a(poiItemV2, jSONObject);
        return poiItemV2;
    }

    /* JADX INFO: renamed from: l */
    private static SubPoiItem m2000l(JSONObject jSONObject) throws JSONException {
        SubPoiItem subPoiItem = new SubPoiItem(m1946a(jSONObject, "id"), m1969c(jSONObject, "location"), m1946a(jSONObject, "name"), m1946a(jSONObject, "address"));
        subPoiItem.setSubName(m1946a(jSONObject, "sname"));
        subPoiItem.setSubTypeDes(m1946a(jSONObject, "subtype"));
        if (jSONObject.has("distance")) {
            String strM1946a = m1946a(jSONObject, "distance");
            if (!m1995i(strM1946a)) {
                try {
                    subPoiItem.setDistance((int) Float.parseFloat(strM1946a));
                } catch (NumberFormatException e) {
                    C0644fq.m1911a(e, "JSONHelper", "parseSubPoiItem");
                } catch (Exception e2) {
                    C0644fq.m1911a(e2, "JSONHelper", "parseSubPoiItem");
                }
            }
        }
        return subPoiItem;
    }

    /* JADX INFO: renamed from: m */
    private static SubPoiItemV2 m2002m(JSONObject jSONObject) throws JSONException {
        SubPoiItemV2 subPoiItemV2 = new SubPoiItemV2(m1946a(jSONObject, "id"), m1969c(jSONObject, "location"), m1946a(jSONObject, "name"), m1946a(jSONObject, "address"));
        subPoiItemV2.setSubTypeDes(m1946a(jSONObject, "subtype"));
        subPoiItemV2.setTypeCode(m1946a(jSONObject, "typecode"));
        return subPoiItemV2;
    }

    /* JADX INFO: renamed from: g */
    public static ArrayList<BusStationItem> m1989g(JSONObject jSONObject) throws JSONException {
        ArrayList<BusStationItem> arrayList = new ArrayList<>();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("busstops");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() != 0) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    arrayList.add(m2004n(jSONObjectOptJSONObject));
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: n */
    private static BusStationItem m2004n(JSONObject jSONObject) throws JSONException {
        BusStationItem busStationItemM2006o = m2006o(jSONObject);
        busStationItemM2006o.setAdCode(m1946a(jSONObject, "adcode"));
        busStationItemM2006o.setCityCode(m1946a(jSONObject, "citycode"));
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("buslines");
        ArrayList arrayList = new ArrayList();
        if (jSONArrayOptJSONArray == null) {
            busStationItemM2006o.setBusLineItems(arrayList);
            return busStationItemM2006o;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m2008p(jSONObjectOptJSONObject));
            }
        }
        busStationItemM2006o.setBusLineItems(arrayList);
        return busStationItemM2006o;
    }

    /* JADX INFO: renamed from: o */
    private static BusStationItem m2006o(JSONObject jSONObject) throws JSONException {
        BusStationItem busStationItem = new BusStationItem();
        busStationItem.setBusStationId(m1946a(jSONObject, "id"));
        busStationItem.setLatLonPoint(m1969c(jSONObject, "location"));
        busStationItem.setBusStationName(m1946a(jSONObject, "name"));
        return busStationItem;
    }

    /* JADX INFO: renamed from: p */
    private static BusLineItem m2008p(JSONObject jSONObject) throws JSONException {
        BusLineItem busLineItem = new BusLineItem();
        busLineItem.setBusLineId(m1946a(jSONObject, "id"));
        busLineItem.setBusLineType(m1946a(jSONObject, "type"));
        busLineItem.setBusLineName(m1946a(jSONObject, "name"));
        busLineItem.setDirectionsCoordinates(m1977d(jSONObject, Constant.Name.POLYLINE));
        busLineItem.setCityCode(m1946a(jSONObject, "citycode"));
        busLineItem.setOriginatingStation(m1946a(jSONObject, "start_stop"));
        busLineItem.setTerminalStation(m1946a(jSONObject, "end_stop"));
        return busLineItem;
    }

    /* JADX INFO: renamed from: h */
    public static ArrayList<BusLineItem> m1992h(JSONObject jSONObject) throws JSONException {
        ArrayList<BusLineItem> arrayList = new ArrayList<>();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("buslines");
        if (jSONArrayOptJSONArray == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m2010q(jSONObjectOptJSONObject));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: q */
    private static BusLineItem m2010q(JSONObject jSONObject) throws JSONException {
        BusLineItem busLineItemM2008p = m2008p(jSONObject);
        busLineItemM2008p.setFirstBusTime(C0644fq.m1916d(m1946a(jSONObject, "start_time")));
        busLineItemM2008p.setLastBusTime(C0644fq.m1916d(m1946a(jSONObject, "end_time")));
        busLineItemM2008p.setBusCompany(m1946a(jSONObject, "company"));
        busLineItemM2008p.setDistance(m2016t(m1946a(jSONObject, "distance")));
        busLineItemM2008p.setBasicPrice(m2016t(m1946a(jSONObject, "basic_price")));
        busLineItemM2008p.setTotalPrice(m2016t(m1946a(jSONObject, "total_price")));
        busLineItemM2008p.setBounds(m1977d(jSONObject, "bounds"));
        ArrayList arrayList = new ArrayList();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("busstops");
        if (jSONArrayOptJSONArray == null) {
            busLineItemM2008p.setBusStations(arrayList);
            return busLineItemM2008p;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m2006o(jSONObjectOptJSONObject));
            }
        }
        busLineItemM2008p.setBusStations(arrayList);
        return busLineItemM2008p;
    }

    /* JADX INFO: renamed from: r */
    private static DistrictItem m2012r(JSONObject jSONObject) throws JSONException {
        String strOptString;
        DistrictItem districtItem = new DistrictItem();
        districtItem.setCitycode(m1946a(jSONObject, "citycode"));
        districtItem.setAdcode(m1946a(jSONObject, "adcode"));
        districtItem.setName(m1946a(jSONObject, "name"));
        districtItem.setLevel(m1946a(jSONObject, MediaFormatExtraConstants.KEY_LEVEL));
        districtItem.setCenter(m1969c(jSONObject, "center"));
        if (jSONObject.has(Constant.Name.POLYLINE) && (strOptString = jSONObject.optString(Constant.Name.POLYLINE)) != null && strOptString.length() > 0) {
            districtItem.setDistrictBoundary(strOptString.split("\\|"));
        }
        m1959a(jSONObject.optJSONArray("districts"), new ArrayList(), districtItem);
        return districtItem;
    }

    /* JADX INFO: renamed from: a */
    public static void m1959a(JSONArray jSONArray, ArrayList<DistrictItem> arrayList, DistrictItem districtItem) throws JSONException {
        if (jSONArray == null) {
            return;
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m2012r(jSONObjectOptJSONObject));
            }
        }
        if (districtItem != null) {
            districtItem.setSubDistrict(arrayList);
        }
    }

    /* JADX INFO: renamed from: i */
    public static ArrayList<GeocodeAddress> m1994i(JSONObject jSONObject) throws JSONException {
        ArrayList<GeocodeAddress> arrayList = new ArrayList<>();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("geocodes");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() != 0) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    GeocodeAddress geocodeAddress = new GeocodeAddress();
                    geocodeAddress.setFormatAddress(m1946a(jSONObjectOptJSONObject, "formatted_address"));
                    geocodeAddress.setProvince(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_PROVINCE));
                    geocodeAddress.setCity(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_CITY));
                    geocodeAddress.setDistrict(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_DISTRICT));
                    geocodeAddress.setTownship(m1946a(jSONObjectOptJSONObject, "township"));
                    geocodeAddress.setNeighborhood(m1946a(jSONObjectOptJSONObject.optJSONObject("neighborhood"), "name"));
                    geocodeAddress.setBuilding(m1946a(jSONObjectOptJSONObject.optJSONObject("building"), "name"));
                    geocodeAddress.setAdcode(m1946a(jSONObjectOptJSONObject, "adcode"));
                    geocodeAddress.setLatLonPoint(m1969c(jSONObjectOptJSONObject, "location"));
                    geocodeAddress.setLevel(m1946a(jSONObjectOptJSONObject, MediaFormatExtraConstants.KEY_LEVEL));
                    geocodeAddress.setCountry(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_COUNTRY));
                    geocodeAddress.setPostcode(m1946a(jSONObjectOptJSONObject, "postcode"));
                    arrayList.add(geocodeAddress);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: j */
    public static ArrayList<Tip> m1997j(JSONObject jSONObject) throws JSONException {
        ArrayList<Tip> arrayList = new ArrayList<>();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("tips");
        if (jSONArrayOptJSONArray == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            Tip tip = new Tip();
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                tip.setName(m1946a(jSONObjectOptJSONObject, "name"));
                tip.setDistrict(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_DISTRICT));
                tip.setAdcode(m1946a(jSONObjectOptJSONObject, "adcode"));
                tip.setID(m1946a(jSONObjectOptJSONObject, "id"));
                tip.setAddress(m1946a(jSONObjectOptJSONObject, "address"));
                tip.setTypeCode(m1946a(jSONObjectOptJSONObject, "typecode"));
                String strM1946a = m1946a(jSONObjectOptJSONObject, "location");
                if (!TextUtils.isEmpty(strM1946a)) {
                    String[] strArrSplit = strM1946a.split(",");
                    if (strArrSplit.length == 2) {
                        tip.setPostion(new LatLonPoint(Double.parseDouble(strArrSplit[1]), Double.parseDouble(strArrSplit[0])));
                    }
                }
                arrayList.add(tip);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public static void m1958a(JSONArray jSONArray, RegeocodeAddress regeocodeAddress) throws JSONException {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            Crossroad crossroad = new Crossroad();
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                crossroad.setId(m1946a(jSONObjectOptJSONObject, "id"));
                crossroad.setDirection(m1946a(jSONObjectOptJSONObject, "direction"));
                crossroad.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
                crossroad.setCenterPoint(m1969c(jSONObjectOptJSONObject, "location"));
                crossroad.setFirstRoadId(m1946a(jSONObjectOptJSONObject, "first_id"));
                crossroad.setFirstRoadName(m1946a(jSONObjectOptJSONObject, "first_name"));
                crossroad.setSecondRoadId(m1946a(jSONObjectOptJSONObject, "second_id"));
                crossroad.setSecondRoadName(m1946a(jSONObjectOptJSONObject, "second_name"));
                arrayList.add(crossroad);
            }
        }
        regeocodeAddress.setCrossroads(arrayList);
    }

    /* JADX INFO: renamed from: b */
    public static void m1968b(JSONArray jSONArray, RegeocodeAddress regeocodeAddress) throws JSONException {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            RegeocodeRoad regeocodeRoad = new RegeocodeRoad();
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                regeocodeRoad.setId(m1946a(jSONObjectOptJSONObject, "id"));
                regeocodeRoad.setName(m1946a(jSONObjectOptJSONObject, "name"));
                regeocodeRoad.setLatLngPoint(m1969c(jSONObjectOptJSONObject, "location"));
                regeocodeRoad.setDirection(m1946a(jSONObjectOptJSONObject, "direction"));
                regeocodeRoad.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
                arrayList.add(regeocodeRoad);
            }
        }
        regeocodeAddress.setRoads(arrayList);
    }

    /* JADX INFO: renamed from: a */
    public static void m1960a(JSONObject jSONObject, RegeocodeAddress regeocodeAddress) throws JSONException {
        regeocodeAddress.setCountry(m1946a(jSONObject, DistrictSearchQuery.KEYWORDS_COUNTRY));
        regeocodeAddress.setCountryCode(m1946a(jSONObject, "countrycode"));
        regeocodeAddress.setProvince(m1946a(jSONObject, DistrictSearchQuery.KEYWORDS_PROVINCE));
        regeocodeAddress.setCity(m1946a(jSONObject, DistrictSearchQuery.KEYWORDS_CITY));
        regeocodeAddress.setCityCode(m1946a(jSONObject, "citycode"));
        regeocodeAddress.setAdCode(m1946a(jSONObject, "adcode"));
        regeocodeAddress.setDistrict(m1946a(jSONObject, DistrictSearchQuery.KEYWORDS_DISTRICT));
        regeocodeAddress.setTownship(m1946a(jSONObject, "township"));
        regeocodeAddress.setNeighborhood(m1946a(jSONObject.optJSONObject("neighborhood"), "name"));
        regeocodeAddress.setBuilding(m1946a(jSONObject.optJSONObject("building"), "name"));
        StreetNumber streetNumber = new StreetNumber();
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("streetNumber");
        streetNumber.setStreet(m1946a(jSONObjectOptJSONObject, "street"));
        streetNumber.setNumber(m1946a(jSONObjectOptJSONObject, "number"));
        streetNumber.setLatLonPoint(m1969c(jSONObjectOptJSONObject, "location"));
        streetNumber.setDirection(m1946a(jSONObjectOptJSONObject, "direction"));
        streetNumber.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
        regeocodeAddress.setStreetNumber(streetNumber);
        regeocodeAddress.setBusinessAreas(m2015s(jSONObject));
        regeocodeAddress.setTowncode(m1946a(jSONObject, "towncode"));
        m1952a(regeocodeAddress);
    }

    /* JADX INFO: renamed from: a */
    private static void m1952a(RegeocodeAddress regeocodeAddress) {
        if ((regeocodeAddress.getCity() == null || regeocodeAddress.getCity().length() <= 0) && m2007o(regeocodeAddress.getCityCode())) {
            regeocodeAddress.setCity(regeocodeAddress.getProvince());
        }
    }

    /* JADX INFO: renamed from: o */
    private static boolean m2007o(String str) {
        if (str != null && str.length() > 0) {
            for (String str2 : f1041a) {
                if (str.trim().equals(str2.trim())) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: s */
    private static List<BusinessArea> m2015s(JSONObject jSONObject) throws JSONException {
        ArrayList arrayList = new ArrayList();
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("businessAreas");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() != 0) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                BusinessArea businessArea = new BusinessArea();
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    businessArea.setCenterPoint(m1969c(jSONObjectOptJSONObject, "location"));
                    businessArea.setName(m1946a(jSONObjectOptJSONObject, "name"));
                    arrayList.add(businessArea);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public static BusRouteResult m1945a(String str) throws AMapException {
        JSONArray jSONArrayOptJSONArray;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            BusRouteResult busRouteResult = new BusRouteResult();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            if (jSONObjectOptJSONObject == null) {
                return busRouteResult;
            }
            busRouteResult.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            busRouteResult.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            busRouteResult.setTaxiCost(m2016t(m1946a(jSONObjectOptJSONObject, "taxi_cost")));
            if (!jSONObjectOptJSONObject.has("transits") || (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("transits")) == null) {
                return busRouteResult;
            }
            busRouteResult.setPaths(m1949a(jSONArrayOptJSONArray));
            return busRouteResult;
        } catch (JSONException unused) {
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: b */
    public static BusRouteResultV2 m1962b(String str) throws AMapException {
        JSONArray jSONArrayOptJSONArray;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            BusRouteResultV2 busRouteResultV2 = new BusRouteResultV2();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            if (jSONObjectOptJSONObject == null) {
                return busRouteResultV2;
            }
            busRouteResultV2.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            busRouteResultV2.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            busRouteResultV2.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("cost");
            if (jSONObjectOptJSONObject2 != null) {
                busRouteResultV2.setTaxiCost(m2016t(m1946a(jSONObjectOptJSONObject2, "taxi_fee")));
            }
            if (!jSONObjectOptJSONObject.has("transits") || (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("transits")) == null) {
                return busRouteResultV2;
            }
            busRouteResultV2.setPaths(m1964b(jSONArrayOptJSONArray));
            return busRouteResultV2;
        } catch (JSONException unused) {
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: a */
    private static List<BusPath> m1949a(JSONArray jSONArray) throws JSONException {
        BusStep busStepM2017t;
        ArrayList arrayList = new ArrayList();
        if (jSONArray == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            BusPath busPath = new BusPath();
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                busPath.setCost(m2016t(m1946a(jSONObjectOptJSONObject, "cost")));
                busPath.setDuration(m2020v(m1946a(jSONObjectOptJSONObject, "duration")));
                busPath.setNightBus(m2023w(m1946a(jSONObjectOptJSONObject, "nightflag")));
                busPath.setWalkDistance(m2016t(m1946a(jSONObjectOptJSONObject, "walking_distance")));
                busPath.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("segments");
                if (jSONArrayOptJSONArray != null) {
                    ArrayList arrayList2 = new ArrayList();
                    float distance = 0.0f;
                    float distance2 = 0.0f;
                    for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i2);
                        if (jSONObjectOptJSONObject2 != null && (busStepM2017t = m2017t(jSONObjectOptJSONObject2)) != null) {
                            arrayList2.add(busStepM2017t);
                            if (busStepM2017t.getWalk() != null) {
                                distance2 += busStepM2017t.getWalk().getDistance();
                            }
                            if (busStepM2017t.getBusLines() != null && busStepM2017t.getBusLines().size() > 0) {
                                distance += busStepM2017t.getBusLines().get(0).getDistance();
                            }
                        }
                    }
                    busPath.setSteps(arrayList2);
                    busPath.setBusDistance(distance);
                    busPath.setWalkDistance(distance2);
                    arrayList.add(busPath);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: b */
    private static List<BusPathV2> m1964b(JSONArray jSONArray) throws JSONException {
        BusStepV2 busStepV2M2019u;
        ArrayList arrayList = new ArrayList();
        if (jSONArray == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            BusPathV2 busPathV2 = new BusPathV2();
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("cost");
                if (jSONObjectOptJSONObject2 != null) {
                    busPathV2.setDuration(m2020v(m1946a(jSONObjectOptJSONObject2, "duration")));
                    busPathV2.setCost(m2016t(m1946a(jSONObjectOptJSONObject2, "transit_fee")));
                }
                busPathV2.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
                busPathV2.setNightBus(m2023w(m1946a(jSONObjectOptJSONObject, "nightflag")));
                busPathV2.setWalkDistance(m2016t(m1946a(jSONObjectOptJSONObject, "walking_distance")));
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("segments");
                if (jSONArrayOptJSONArray != null) {
                    ArrayList arrayList2 = new ArrayList();
                    float distance = 0.0f;
                    float distance2 = 0.0f;
                    for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
                        JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray.optJSONObject(i2);
                        if (jSONObjectOptJSONObject3 != null && (busStepV2M2019u = m2019u(jSONObjectOptJSONObject3)) != null) {
                            arrayList2.add(busStepV2M2019u);
                            if (busStepV2M2019u.getWalk() != null) {
                                distance2 += busStepV2M2019u.getWalk().getDistance();
                            }
                            if (busStepV2M2019u.getBusLines() != null && busStepV2M2019u.getBusLines().size() > 0) {
                                distance += busStepV2M2019u.getBusLines().get(0).getDistance();
                            }
                        }
                    }
                    busPathV2.setSteps(arrayList2);
                    busPathV2.setBusDistance(distance);
                    busPathV2.setWalkDistance(distance2);
                    arrayList.add(busPathV2);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: t */
    private static BusStep m2017t(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null) {
            return null;
        }
        BusStep busStep = new BusStep();
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("walking");
        if (jSONObjectOptJSONObject != null) {
            busStep.setWalk(m2021v(jSONObjectOptJSONObject));
        }
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("bus");
        if (jSONObjectOptJSONObject2 != null) {
            busStep.setBusLines(m2024x(jSONObjectOptJSONObject2));
        }
        JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("entrance");
        if (jSONObjectOptJSONObject3 != null) {
            busStep.setEntrance(m2026z(jSONObjectOptJSONObject3));
        }
        JSONObject jSONObjectOptJSONObject4 = jSONObject.optJSONObject(BindingXConstants.STATE_EXIT);
        if (jSONObjectOptJSONObject4 != null) {
            busStep.setExit(m2026z(jSONObjectOptJSONObject4));
        }
        JSONObject jSONObjectOptJSONObject5 = jSONObject.optJSONObject("railway");
        if (jSONObjectOptJSONObject5 != null) {
            busStep.setRailway(m1931G(jSONObjectOptJSONObject5));
        }
        JSONObject jSONObjectOptJSONObject6 = jSONObject.optJSONObject("taxi");
        if (jSONObjectOptJSONObject6 != null) {
            busStep.setTaxi(m1937M(jSONObjectOptJSONObject6));
        }
        if ((busStep.getWalk() == null || busStep.getWalk().getSteps().size() == 0) && busStep.getBusLines().size() == 0 && busStep.getRailway() == null && busStep.getTaxi() == null) {
            return null;
        }
        return busStep;
    }

    /* JADX INFO: renamed from: u */
    private static BusStepV2 m2019u(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null) {
            return null;
        }
        BusStepV2 busStepV2 = new BusStepV2();
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("walking");
        if (jSONObjectOptJSONObject != null) {
            busStepV2.setWalk(m2022w(jSONObjectOptJSONObject));
        }
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("bus");
        if (jSONObjectOptJSONObject2 != null) {
            busStepV2.setBusLines(m2025y(jSONObjectOptJSONObject2));
        }
        JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("entrance");
        if (jSONObjectOptJSONObject3 != null) {
            busStepV2.setEntrance(m2026z(jSONObjectOptJSONObject3));
        }
        JSONObject jSONObjectOptJSONObject4 = jSONObject.optJSONObject(BindingXConstants.STATE_EXIT);
        if (jSONObjectOptJSONObject4 != null) {
            busStepV2.setExit(m2026z(jSONObjectOptJSONObject4));
        }
        JSONObject jSONObjectOptJSONObject5 = jSONObject.optJSONObject("railway");
        if (jSONObjectOptJSONObject5 != null) {
            busStepV2.setRailway(m1931G(jSONObjectOptJSONObject5));
        }
        JSONObject jSONObjectOptJSONObject6 = jSONObject.optJSONObject("taxi");
        if (jSONObjectOptJSONObject6 != null) {
            busStepV2.setTaxi(m1938N(jSONObjectOptJSONObject6));
        }
        if ((busStepV2.getWalk() == null || busStepV2.getWalk().getSteps().size() == 0) && busStepV2.getBusLines().size() == 0 && busStepV2.getRailway() == null && busStepV2.getTaxi() == null) {
            return null;
        }
        return busStepV2;
    }

    /* JADX INFO: renamed from: v */
    private static RouteBusWalkItem m2021v(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        if (jSONObject == null) {
            return null;
        }
        RouteBusWalkItem routeBusWalkItem = new RouteBusWalkItem();
        routeBusWalkItem.setOrigin(m1969c(jSONObject, "origin"));
        routeBusWalkItem.setDestination(m1969c(jSONObject, "destination"));
        routeBusWalkItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        routeBusWalkItem.setDuration(m2020v(m1946a(jSONObject, "duration")));
        if (!jSONObject.has("steps") || (jSONArrayOptJSONArray = jSONObject.optJSONArray("steps")) == null) {
            return routeBusWalkItem;
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m1925A(jSONObjectOptJSONObject));
            }
        }
        routeBusWalkItem.setSteps(arrayList);
        m1955a(routeBusWalkItem, arrayList);
        return routeBusWalkItem;
    }

    /* JADX INFO: renamed from: w */
    private static RouteBusWalkItem m2022w(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        if (jSONObject == null) {
            return null;
        }
        RouteBusWalkItem routeBusWalkItem = new RouteBusWalkItem();
        routeBusWalkItem.setOrigin(m1969c(jSONObject, "origin"));
        routeBusWalkItem.setDestination(m1969c(jSONObject, "destination"));
        routeBusWalkItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("cost");
        if (jSONObjectOptJSONObject != null) {
            routeBusWalkItem.setDuration(m2020v(m1946a(jSONObjectOptJSONObject, "duration")));
        }
        if (!jSONObject.has("steps") || (jSONArrayOptJSONArray = jSONObject.optJSONArray("steps")) == null) {
            return routeBusWalkItem;
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject2 != null) {
                arrayList.add(m1926B(jSONObjectOptJSONObject2));
            }
        }
        routeBusWalkItem.setSteps(arrayList);
        m1955a(routeBusWalkItem, arrayList);
        return routeBusWalkItem;
    }

    /* JADX INFO: renamed from: x */
    private static List<RouteBusLineItem> m2024x(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("buslines")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m1927C(jSONObjectOptJSONObject));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: y */
    private static List<RouteBusLineItem> m2025y(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("buslines")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m1928D(jSONObjectOptJSONObject));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: z */
    private static Doorway m2026z(JSONObject jSONObject) throws JSONException {
        Doorway doorway = new Doorway();
        doorway.setName(m1946a(jSONObject, "name"));
        doorway.setLatLonPoint(m1969c(jSONObject, "location"));
        return doorway;
    }

    /* JADX INFO: renamed from: A */
    private static WalkStep m1925A(JSONObject jSONObject) throws JSONException {
        WalkStep walkStep = new WalkStep();
        walkStep.setInstruction(m1946a(jSONObject, "instruction"));
        walkStep.setOrientation(m1946a(jSONObject, "orientation"));
        walkStep.setRoad(m1946a(jSONObject, "road"));
        walkStep.setDistance(m2016t(m1946a(jSONObject, "distance")));
        walkStep.setDuration(m2016t(m1946a(jSONObject, "duration")));
        walkStep.setPolyline(m1977d(jSONObject, Constant.Name.POLYLINE));
        walkStep.setAction(m1946a(jSONObject, "action"));
        walkStep.setAssistantAction(m1946a(jSONObject, "assistant_action"));
        return walkStep;
    }

    /* JADX INFO: renamed from: B */
    private static WalkStep m1926B(JSONObject jSONObject) throws JSONException {
        WalkStep walkStep = new WalkStep();
        walkStep.setInstruction(m1946a(jSONObject, "instruction"));
        walkStep.setOrientation(m1946a(jSONObject, "orientation"));
        walkStep.setRoad(m1946a(jSONObject, "road"));
        walkStep.setDistance(m2016t(m1946a(jSONObject, "distance")));
        walkStep.setDuration(m2016t(m1946a(jSONObject, "duration")));
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(Constant.Name.POLYLINE);
        if (jSONObjectOptJSONObject != null) {
            walkStep.setPolyline(m1977d(jSONObjectOptJSONObject, Constant.Name.POLYLINE));
        }
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("navi");
        if (jSONObjectOptJSONObject2 != null) {
            walkStep.setAction(m1946a(jSONObjectOptJSONObject2, "action"));
            walkStep.setAssistantAction(m1946a(jSONObjectOptJSONObject2, "assistant_action"));
            walkStep.setRoadType(m2014s(m1946a(jSONObjectOptJSONObject2, "walk_type")));
        }
        return walkStep;
    }

    /* JADX INFO: renamed from: C */
    private static RouteBusLineItem m1927C(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null) {
            return null;
        }
        RouteBusLineItem routeBusLineItem = new RouteBusLineItem();
        routeBusLineItem.setDepartureBusStation(m1930F(jSONObject.optJSONObject("departure_stop")));
        routeBusLineItem.setArrivalBusStation(m1930F(jSONObject.optJSONObject("arrival_stop")));
        routeBusLineItem.setBusLineName(m1946a(jSONObject, "name"));
        routeBusLineItem.setBusLineId(m1946a(jSONObject, "id"));
        routeBusLineItem.setBusLineType(m1946a(jSONObject, "type"));
        routeBusLineItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        routeBusLineItem.setDuration(m2016t(m1946a(jSONObject, "duration")));
        routeBusLineItem.setPolyline(m1977d(jSONObject, Constant.Name.POLYLINE));
        routeBusLineItem.setFirstBusTime(C0644fq.m1916d(m1946a(jSONObject, "start_time")));
        routeBusLineItem.setLastBusTime(C0644fq.m1916d(m1946a(jSONObject, "end_time")));
        routeBusLineItem.setPassStationNum(m2014s(m1946a(jSONObject, "via_num")));
        routeBusLineItem.setPassStations(m1929E(jSONObject));
        return routeBusLineItem;
    }

    /* JADX INFO: renamed from: D */
    private static RouteBusLineItem m1928D(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null) {
            return null;
        }
        RouteBusLineItem routeBusLineItem = new RouteBusLineItem();
        routeBusLineItem.setDepartureBusStation(m1930F(jSONObject.optJSONObject("departure_stop")));
        routeBusLineItem.setArrivalBusStation(m1930F(jSONObject.optJSONObject("arrival_stop")));
        routeBusLineItem.setBusLineName(m1946a(jSONObject, "name"));
        routeBusLineItem.setBusLineId(m1946a(jSONObject, "id"));
        routeBusLineItem.setBusLineType(m1946a(jSONObject, "type"));
        routeBusLineItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("cost");
        if (jSONObjectOptJSONObject != null) {
            routeBusLineItem.setDuration(m2016t(m1946a(jSONObjectOptJSONObject, "duration")));
        }
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(Constant.Name.POLYLINE);
        if (jSONObjectOptJSONObject2 != null) {
            routeBusLineItem.setPolyline(m1977d(jSONObjectOptJSONObject2, Constant.Name.POLYLINE));
        }
        routeBusLineItem.setFirstBusTime(C0644fq.m1916d(m1946a(jSONObject, "start_time")));
        routeBusLineItem.setLastBusTime(C0644fq.m1916d(m1946a(jSONObject, "end_time")));
        routeBusLineItem.setPassStationNum(m2014s(m1946a(jSONObject, "via_num")));
        routeBusLineItem.setPassStations(m1929E(jSONObject));
        return routeBusLineItem;
    }

    /* JADX INFO: renamed from: E */
    private static List<BusStationItem> m1929E(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("via_stops")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m1930F(jSONObjectOptJSONObject));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: F */
    private static BusStationItem m1930F(JSONObject jSONObject) throws JSONException {
        BusStationItem busStationItem = new BusStationItem();
        busStationItem.setBusStationName(m1946a(jSONObject, "name"));
        busStationItem.setBusStationId(m1946a(jSONObject, "id"));
        busStationItem.setLatLonPoint(m1969c(jSONObject, "location"));
        return busStationItem;
    }

    /* JADX INFO: renamed from: G */
    private static RouteRailwayItem m1931G(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null || !jSONObject.has("id") || !jSONObject.has("name")) {
            return null;
        }
        RouteRailwayItem routeRailwayItem = new RouteRailwayItem();
        routeRailwayItem.setID(m1946a(jSONObject, "id"));
        routeRailwayItem.setName(m1946a(jSONObject, "name"));
        routeRailwayItem.setTime(m1946a(jSONObject, Constants.Value.TIME));
        routeRailwayItem.setTrip(m1946a(jSONObject, "trip"));
        routeRailwayItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        routeRailwayItem.setType(m1946a(jSONObject, "type"));
        routeRailwayItem.setDeparturestop(m1932H(jSONObject.optJSONObject("departure_stop")));
        routeRailwayItem.setArrivalstop(m1932H(jSONObject.optJSONObject("arrival_stop")));
        routeRailwayItem.setViastops(m1933I(jSONObject));
        routeRailwayItem.setAlters(m1934J(jSONObject));
        routeRailwayItem.setSpaces(m1935K(jSONObject));
        return routeRailwayItem;
    }

    /* JADX INFO: renamed from: H */
    private static RailwayStationItem m1932H(JSONObject jSONObject) throws JSONException {
        RailwayStationItem railwayStationItem = new RailwayStationItem();
        railwayStationItem.setID(m1946a(jSONObject, "id"));
        railwayStationItem.setName(m1946a(jSONObject, "name"));
        railwayStationItem.setLocation(m1969c(jSONObject, "location"));
        railwayStationItem.setAdcode(m1946a(jSONObject, "adcode"));
        railwayStationItem.setTime(m1946a(jSONObject, Constants.Value.TIME));
        railwayStationItem.setisStart(m2023w(m1946a(jSONObject, "start")));
        railwayStationItem.setisEnd(m2023w(m1946a(jSONObject, "end")));
        railwayStationItem.setWait(m2016t(m1946a(jSONObject, "wait")));
        return railwayStationItem;
    }

    /* JADX INFO: renamed from: I */
    private static List<RailwayStationItem> m1933I(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("via_stops")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m1932H(jSONObjectOptJSONObject));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: J */
    private static List<Railway> m1934J(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("alters")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                Railway railway = new Railway();
                railway.setID(m1946a(jSONObjectOptJSONObject, "id"));
                railway.setName(m1946a(jSONObjectOptJSONObject, "name"));
                arrayList.add(railway);
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: K */
    private static List<RailwaySpace> m1935K(JSONObject jSONObject) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || (jSONArrayOptJSONArray = jSONObject.optJSONArray("spaces")) == null) {
            return arrayList;
        }
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                arrayList.add(m1936L(jSONObjectOptJSONObject));
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: L */
    private static RailwaySpace m1936L(JSONObject jSONObject) throws JSONException {
        return new RailwaySpace(m1946a(jSONObject, "code"), m2016t(m1946a(jSONObject, "cost")));
    }

    /* JADX INFO: renamed from: M */
    private static TaxiItem m1937M(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null) {
            return null;
        }
        TaxiItem taxiItem = new TaxiItem();
        taxiItem.setOrigin(m1969c(jSONObject, "origin"));
        taxiItem.setDestination(m1969c(jSONObject, "destination"));
        taxiItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        taxiItem.setDuration(m2016t(m1946a(jSONObject, "duration")));
        taxiItem.setSname(m1946a(jSONObject, "sname"));
        taxiItem.setTname(m1946a(jSONObject, "tname"));
        return taxiItem;
    }

    /* JADX INFO: renamed from: N */
    private static TaxiItemV2 m1938N(JSONObject jSONObject) throws JSONException {
        if (jSONObject == null) {
            return null;
        }
        TaxiItemV2 taxiItemV2 = new TaxiItemV2();
        taxiItemV2.setOrigin(m1969c(jSONObject, "startpoint"));
        taxiItemV2.setDestination(m1969c(jSONObject, "endpoint"));
        taxiItemV2.setDistance(m2016t(m1946a(jSONObject, "distance")));
        taxiItemV2.setDuration(m2016t(m1946a(jSONObject, "drivetime")));
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(Constant.Name.POLYLINE);
        if (jSONObjectOptJSONObject != null) {
            taxiItemV2.setPolyline(m1977d(jSONObjectOptJSONObject, Constant.Name.POLYLINE));
        }
        taxiItemV2.setSname(m1946a(jSONObject, "startname"));
        taxiItemV2.setTname(m1946a(jSONObject, "endname"));
        return taxiItemV2;
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x0168  */
    /* JADX INFO: renamed from: c */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static DriveRouteResult m1970c(String str) throws AMapException {
        JSONArray jSONArrayOptJSONArray;
        JSONArray jSONArray;
        JSONArray jSONArray2;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            DriveRouteResult driveRouteResult = new DriveRouteResult();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            if (jSONObjectOptJSONObject == null) {
                return driveRouteResult;
            }
            driveRouteResult.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            driveRouteResult.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            driveRouteResult.setTaxiCost(m2016t(m1946a(jSONObjectOptJSONObject, "taxi_cost")));
            if (!jSONObjectOptJSONObject.has("paths") || (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths")) == null) {
                return driveRouteResult;
            }
            ArrayList arrayList = new ArrayList();
            int i = 0;
            while (i < jSONArrayOptJSONArray.length()) {
                DrivePath drivePath = new DrivePath();
                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject2 != null) {
                    drivePath.setDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "distance")));
                    drivePath.setDuration(m2020v(m1946a(jSONObjectOptJSONObject2, "duration")));
                    drivePath.setStrategy(m1946a(jSONObjectOptJSONObject2, Constants.Name.STRATEGY));
                    drivePath.setTolls(m2016t(m1946a(jSONObjectOptJSONObject2, "tolls")));
                    drivePath.setTollDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "toll_distance")));
                    drivePath.setTotalTrafficlights(m2014s(m1946a(jSONObjectOptJSONObject2, "traffic_lights")));
                    drivePath.setRestriction(m2014s(m1946a(jSONObjectOptJSONObject2, "restriction")));
                    JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject2.optJSONArray("steps");
                    if (jSONArrayOptJSONArray2 != null) {
                        ArrayList arrayList2 = new ArrayList();
                        int i2 = 0;
                        while (i2 < jSONArrayOptJSONArray2.length()) {
                            DriveStep driveStep = new DriveStep();
                            JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray2.optJSONObject(i2);
                            if (jSONObjectOptJSONObject3 != null) {
                                jSONArray2 = jSONArrayOptJSONArray;
                                driveStep.setInstruction(m1946a(jSONObjectOptJSONObject3, "instruction"));
                                driveStep.setOrientation(m1946a(jSONObjectOptJSONObject3, "orientation"));
                                driveStep.setRoad(m1946a(jSONObjectOptJSONObject3, "road"));
                                driveStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject3, "distance")));
                                driveStep.setTolls(m2016t(m1946a(jSONObjectOptJSONObject3, "tolls")));
                                driveStep.setTollDistance(m2016t(m1946a(jSONObjectOptJSONObject3, "toll_distance")));
                                driveStep.setTollRoad(m1946a(jSONObjectOptJSONObject3, "toll_road"));
                                driveStep.setDuration(m2016t(m1946a(jSONObjectOptJSONObject3, "duration")));
                                driveStep.setPolyline(m1977d(jSONObjectOptJSONObject3, Constant.Name.POLYLINE));
                                driveStep.setAction(m1946a(jSONObjectOptJSONObject3, "action"));
                                driveStep.setAssistantAction(m1946a(jSONObjectOptJSONObject3, "assistant_action"));
                                m1965b(driveStep, jSONObjectOptJSONObject3);
                                m1954a(driveStep, jSONObjectOptJSONObject3);
                                arrayList2.add(driveStep);
                            } else {
                                jSONArray2 = jSONArrayOptJSONArray;
                            }
                            i2++;
                            jSONArrayOptJSONArray = jSONArray2;
                        }
                        jSONArray = jSONArrayOptJSONArray;
                        drivePath.setSteps(arrayList2);
                        m1966b(drivePath, arrayList2);
                        arrayList.add(drivePath);
                    } else {
                        jSONArray = jSONArrayOptJSONArray;
                    }
                }
                i++;
                jSONArrayOptJSONArray = jSONArray;
            }
            driveRouteResult.setPaths(arrayList);
            return driveRouteResult;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseDriveRoute");
            throw new AMapException("协议解析错误 - ProtocolException");
        } catch (Throwable th) {
            C0644fq.m1911a(th, "JSONHelper", "parseDriveRouteThrowable");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: d */
    public static DriveRouteResultV2 m1975d(String str) throws AMapException {
        JSONArray jSONArrayOptJSONArray;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            DriveRouteResultV2 driveRouteResultV2 = new DriveRouteResultV2();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            if (jSONObjectOptJSONObject == null) {
                return driveRouteResultV2;
            }
            driveRouteResultV2.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            driveRouteResultV2.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            driveRouteResultV2.setTaxiCost(m2016t(m1946a(jSONObjectOptJSONObject, "taxi_cost")));
            if (!jSONObjectOptJSONObject.has("paths") || (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths")) == null) {
                return driveRouteResultV2;
            }
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                DrivePathV2 drivePathV2 = new DrivePathV2();
                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject2 != null) {
                    drivePathV2.setDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "distance")));
                    drivePathV2.setStrategy(m1946a(jSONObjectOptJSONObject2, Constants.Name.STRATEGY));
                    drivePathV2.setRestriction(m2014s(m1946a(jSONObjectOptJSONObject2, "restriction")));
                    JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("cost");
                    if (jSONObjectOptJSONObject3 != null) {
                        Cost cost = new Cost();
                        m1953a(cost, jSONObjectOptJSONObject3);
                        drivePathV2.setCost(cost);
                    }
                    JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject2.optJSONObject("elec_consume_info");
                    if (jSONObjectOptJSONObject4 != null) {
                        drivePathV2.setElecConsumeInfo(m1939O(jSONObjectOptJSONObject4));
                    }
                    JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject2.optJSONArray("charge_station_info");
                    if (jSONArrayOptJSONArray2 != null) {
                        drivePathV2.setChargeStationInfo(m1972c(jSONArrayOptJSONArray2));
                    }
                    JSONArray jSONArrayOptJSONArray3 = jSONObjectOptJSONObject2.optJSONArray("steps");
                    if (jSONArrayOptJSONArray3 != null) {
                        ArrayList arrayList2 = new ArrayList();
                        for (int i2 = 0; i2 < jSONArrayOptJSONArray3.length(); i2++) {
                            DriveStepV2 driveStepV2 = new DriveStepV2();
                            JSONObject jSONObjectOptJSONObject5 = jSONArrayOptJSONArray3.optJSONObject(i2);
                            if (jSONObjectOptJSONObject5 != null) {
                                driveStepV2.setInstruction(m1946a(jSONObjectOptJSONObject5, "instruction"));
                                driveStepV2.setOrientation(m1946a(jSONObjectOptJSONObject5, "orientation"));
                                driveStepV2.setStepDistance(m2014s(m1946a(jSONObjectOptJSONObject5, "step_distance")));
                                driveStepV2.setRoad(m1946a(jSONObjectOptJSONObject5, "road_name"));
                                driveStepV2.setPolyline(m1977d(jSONObjectOptJSONObject5, Constant.Name.POLYLINE));
                                JSONObject jSONObjectOptJSONObject6 = jSONObjectOptJSONObject5.optJSONObject("cost");
                                if (jSONObjectOptJSONObject6 != null) {
                                    Cost cost2 = new Cost();
                                    m1953a(cost2, jSONObjectOptJSONObject6);
                                    driveStepV2.setCostDetail(cost2);
                                }
                                JSONObject jSONObjectOptJSONObject7 = jSONObjectOptJSONObject5.optJSONObject("navi");
                                if (jSONObjectOptJSONObject7 != null) {
                                    driveStepV2.setNavi(m1940P(jSONObjectOptJSONObject7));
                                }
                                JSONArray jSONArrayOptJSONArray4 = jSONObjectOptJSONObject5.optJSONArray("cities");
                                if (jSONArrayOptJSONArray4 != null) {
                                    driveStepV2.setRouteSearchCityList(m1983e(jSONArrayOptJSONArray4));
                                }
                                JSONArray jSONArrayOptJSONArray5 = jSONObjectOptJSONObject5.optJSONArray("tmcs");
                                if (jSONArrayOptJSONArray5 != null) {
                                    driveStepV2.setTMCs(m1978d(jSONArrayOptJSONArray5));
                                }
                                arrayList2.add(driveStepV2);
                            }
                        }
                        drivePathV2.setSteps(arrayList2);
                        m1973c(drivePathV2, arrayList2);
                        arrayList.add(drivePathV2);
                    }
                }
            }
            driveRouteResultV2.setPaths(arrayList);
            return driveRouteResultV2;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseDriveRoute");
            throw new AMapException("协议解析错误 - ProtocolException");
        } catch (Throwable th) {
            C0644fq.m1911a(th, "JSONHelper", "parseDriveRouteThrowable");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: O */
    private static ElecConsumeInfo m1939O(JSONObject jSONObject) throws AMapException {
        try {
            ElecConsumeInfo elecConsumeInfo = new ElecConsumeInfo();
            elecConsumeInfo.setRunOutPoint(m1969c(jSONObject, "runout_point"));
            elecConsumeInfo.setRunOutStepIndex(m1961b(jSONObject, "runout_step_index"));
            elecConsumeInfo.setConsumeEnergy(m1961b(jSONObject, "consume_energy"));
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("left_energy");
            if (jSONArrayOptJSONArray != null) {
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    arrayList.add(Integer.valueOf(jSONArrayOptJSONArray.optInt(i)));
                }
            }
            elecConsumeInfo.setLeftEnergy(arrayList);
            return elecConsumeInfo;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseElecConsumeInfo");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: c */
    private static List<ChargeStationInfo> m1972c(JSONArray jSONArray) throws AMapException {
        try {
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                ChargeStationInfo chargeStationInfo = new ChargeStationInfo();
                chargeStationInfo.setName(m1946a(jSONObject, "name"));
                chargeStationInfo.setPoiId(m1946a(jSONObject, "poiid"));
                chargeStationInfo.setBrandName(m1946a(jSONObject, "brand_name"));
                chargeStationInfo.setShowPoint(m1969c(jSONObject, "show_point"));
                chargeStationInfo.setProjectivePoint(m1969c(jSONObject, "projective_point"));
                chargeStationInfo.setMaxPower(m1961b(jSONObject, "max_power"));
                chargeStationInfo.setChargePercent(m1961b(jSONObject, "charge_percent"));
                chargeStationInfo.setChargeTime(m1961b(jSONObject, "charge_time"));
                chargeStationInfo.setRemainingCapacity(m1961b(jSONObject, "remaining_capacity"));
                chargeStationInfo.setVoltage(m1961b(jSONObject, "voltage"));
                chargeStationInfo.setAmperage(m1961b(jSONObject, "amperage"));
                chargeStationInfo.setStepIndex(m1961b(jSONObject, "step_index"));
                arrayList.add(chargeStationInfo);
            }
            return arrayList;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseChargeStationInfo");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1953a(Cost cost, JSONObject jSONObject) throws AMapException {
        try {
            cost.setTolls(m2016t(m1946a(jSONObject, "tolls")));
            cost.setTollDistance(m2016t(m1946a(jSONObject, "toll_distance")));
            cost.setTollRoad(m1946a(jSONObject, "toll_road"));
            cost.setDuration(m2016t(m1946a(jSONObject, "duration")));
            cost.setTrafficLights(m2014s(m1946a(jSONObject, "traffic_lights")));
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseCostDetail");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: P */
    private static Navi m1940P(JSONObject jSONObject) throws AMapException {
        try {
            Navi navi = new Navi();
            navi.setAction(m1946a(jSONObject, "action"));
            navi.setAssistantAction(m1946a(jSONObject, "assistant_action"));
            return navi;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseNavi");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: d */
    private static List<TMC> m1978d(JSONArray jSONArray) throws AMapException {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            try {
                TMC tmc = new TMC();
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    tmc.setDistance(m2014s(m1946a(jSONObjectOptJSONObject, "tmc_distance")));
                    tmc.setStatus(m1946a(jSONObjectOptJSONObject, "tmc_status"));
                    tmc.setPolyline(m1977d(jSONObjectOptJSONObject, "tmc_polyline"));
                    arrayList.add(tmc);
                }
            } catch (JSONException e) {
                C0644fq.m1911a(e, "JSONHelper", "parseTMCsV5");
                throw new AMapException("协议解析错误 - ProtocolException");
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    private static void m1954a(DriveStep driveStep, JSONObject jSONObject) throws AMapException {
        try {
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("tmcs");
            if (jSONArrayOptJSONArray == null) {
                return;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                TMC tmc = new TMC();
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    tmc.setDistance(m2014s(m1946a(jSONObjectOptJSONObject, "distance")));
                    tmc.setStatus(m1946a(jSONObjectOptJSONObject, "status"));
                    tmc.setPolyline(m1977d(jSONObjectOptJSONObject, Constant.Name.POLYLINE));
                    arrayList.add(tmc);
                }
            }
            driveStep.setTMCs(arrayList);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseTMCs");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: e */
    private static List<RouteSearchCity> m1983e(JSONArray jSONArray) throws AMapException {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            try {
                RouteSearchCity routeSearchCity = new RouteSearchCity();
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    routeSearchCity.setSearchCityName(m1946a(jSONObjectOptJSONObject, "name"));
                    routeSearchCity.setSearchCitycode(m1946a(jSONObjectOptJSONObject, "citycode"));
                    routeSearchCity.setSearchCityhAdCode(m1946a(jSONObjectOptJSONObject, "adcode"));
                    m1956a(routeSearchCity, jSONObjectOptJSONObject);
                    arrayList.add(routeSearchCity);
                }
            } catch (JSONException e) {
                C0644fq.m1911a(e, "JSONHelper", "parseCrossCity");
                throw new AMapException("协议解析错误 - ProtocolException");
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: b */
    private static void m1965b(DriveStep driveStep, JSONObject jSONObject) throws AMapException {
        try {
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("cities");
            if (jSONArrayOptJSONArray == null) {
                return;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                RouteSearchCity routeSearchCity = new RouteSearchCity();
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    routeSearchCity.setSearchCityName(m1946a(jSONObjectOptJSONObject, "name"));
                    routeSearchCity.setSearchCitycode(m1946a(jSONObjectOptJSONObject, "citycode"));
                    routeSearchCity.setSearchCityhAdCode(m1946a(jSONObjectOptJSONObject, "adcode"));
                    m1956a(routeSearchCity, jSONObjectOptJSONObject);
                    arrayList.add(routeSearchCity);
                }
            }
            driveStep.setRouteSearchCityList(arrayList);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseCrossCity");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1956a(RouteSearchCity routeSearchCity, JSONObject jSONObject) throws AMapException {
        if (jSONObject.has("districts")) {
            try {
                ArrayList arrayList = new ArrayList();
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("districts");
                if (jSONArrayOptJSONArray == null) {
                    routeSearchCity.setDistricts(arrayList);
                    return;
                }
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    District district = new District();
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        district.setDistrictName(m1946a(jSONObjectOptJSONObject, "name"));
                        district.setDistrictAdcode(m1946a(jSONObjectOptJSONObject, "adcode"));
                        arrayList.add(district);
                    }
                }
                routeSearchCity.setDistricts(arrayList);
            } catch (JSONException e) {
                C0644fq.m1911a(e, "JSONHelper", "parseCrossDistricts");
                throw new AMapException("协议解析错误 - ProtocolException");
            }
        }
    }

    /* JADX INFO: renamed from: e */
    public static WalkRouteResult m1982e(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            WalkRouteResult walkRouteResult = new WalkRouteResult();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            walkRouteResult.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            walkRouteResult.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            if (!jSONObjectOptJSONObject.has("paths")) {
                return walkRouteResult;
            }
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths");
            if (jSONArrayOptJSONArray == null) {
                walkRouteResult.setPaths(arrayList);
                return walkRouteResult;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                WalkPath walkPath = new WalkPath();
                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject2 != null) {
                    walkPath.setDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "distance")));
                    walkPath.setDuration(m2020v(m1946a(jSONObjectOptJSONObject2, "duration")));
                    if (jSONObjectOptJSONObject2.has("steps")) {
                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject2.optJSONArray("steps");
                        ArrayList arrayList2 = new ArrayList();
                        if (jSONArrayOptJSONArray2 != null) {
                            for (int i2 = 0; i2 < jSONArrayOptJSONArray2.length(); i2++) {
                                WalkStep walkStep = new WalkStep();
                                JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray2.optJSONObject(i2);
                                if (jSONObjectOptJSONObject3 != null) {
                                    walkStep.setInstruction(m1946a(jSONObjectOptJSONObject3, "instruction"));
                                    walkStep.setOrientation(m1946a(jSONObjectOptJSONObject3, "orientation"));
                                    walkStep.setRoad(m1946a(jSONObjectOptJSONObject3, "road"));
                                    walkStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject3, "distance")));
                                    walkStep.setDuration(m2016t(m1946a(jSONObjectOptJSONObject3, "duration")));
                                    walkStep.setPolyline(m1977d(jSONObjectOptJSONObject3, Constant.Name.POLYLINE));
                                    walkStep.setAction(m1946a(jSONObjectOptJSONObject3, "action"));
                                    walkStep.setAssistantAction(m1946a(jSONObjectOptJSONObject3, "assistant_action"));
                                    arrayList2.add(walkStep);
                                }
                            }
                            walkPath.setSteps(arrayList2);
                            m1955a(walkPath, arrayList2);
                            arrayList.add(walkPath);
                        }
                    } else {
                        arrayList.add(walkPath);
                    }
                }
            }
            walkRouteResult.setPaths(arrayList);
            return walkRouteResult;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseWalkRoute");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: f */
    public static WalkRouteResultV2 m1986f(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            WalkRouteResultV2 walkRouteResultV2 = new WalkRouteResultV2();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            walkRouteResultV2.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            walkRouteResultV2.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            if (!jSONObjectOptJSONObject.has("paths")) {
                return walkRouteResultV2;
            }
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths");
            if (jSONArrayOptJSONArray == null) {
                walkRouteResultV2.setPaths(arrayList);
                return walkRouteResultV2;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                WalkPath walkPath = new WalkPath();
                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject2 != null) {
                    walkPath.setDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "distance")));
                    JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("cost");
                    if (jSONObjectOptJSONObject3 != null) {
                        walkPath.setDuration(m2020v(m1946a(jSONObjectOptJSONObject3, "duration")));
                    }
                    if (jSONObjectOptJSONObject2.has("steps")) {
                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject2.optJSONArray("steps");
                        ArrayList arrayList2 = new ArrayList();
                        if (jSONArrayOptJSONArray2 != null) {
                            for (int i2 = 0; i2 < jSONArrayOptJSONArray2.length(); i2++) {
                                WalkStep walkStep = new WalkStep();
                                JSONObject jSONObjectOptJSONObject4 = jSONArrayOptJSONArray2.optJSONObject(i2);
                                if (jSONObjectOptJSONObject4 != null) {
                                    walkStep.setInstruction(m1946a(jSONObjectOptJSONObject4, "instruction"));
                                    walkStep.setOrientation(m1946a(jSONObjectOptJSONObject4, "orientation"));
                                    walkStep.setRoad(m1946a(jSONObjectOptJSONObject4, "road_name"));
                                    walkStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject4, "step_distance")));
                                    JSONObject jSONObjectOptJSONObject5 = jSONObjectOptJSONObject4.optJSONObject("cost");
                                    if (jSONObjectOptJSONObject5 != null) {
                                        walkStep.setDuration(m2016t(m1946a(jSONObjectOptJSONObject5, "duration")));
                                    }
                                    JSONObject jSONObjectOptJSONObject6 = jSONObjectOptJSONObject4.optJSONObject("navi");
                                    if (jSONObjectOptJSONObject6 != null) {
                                        walkStep.setAction(m1946a(jSONObjectOptJSONObject6, "action"));
                                        walkStep.setAssistantAction(m1946a(jSONObjectOptJSONObject6, "assistant_action"));
                                        walkStep.setRoadType(m2014s(m1946a(jSONObjectOptJSONObject6, "work_type")));
                                    }
                                    walkStep.setPolyline(m1977d(jSONObjectOptJSONObject4, Constant.Name.POLYLINE));
                                    arrayList2.add(walkStep);
                                }
                            }
                            walkPath.setSteps(arrayList2);
                            m1955a(walkPath, arrayList2);
                            arrayList.add(walkPath);
                        }
                    } else {
                        arrayList.add(walkPath);
                    }
                }
            }
            walkRouteResultV2.setPaths(arrayList);
            return walkRouteResultV2;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseWalkRoute");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: g */
    public static LocalWeatherLive m1988g(String str) throws AMapException {
        JSONObject jSONObjectOptJSONObject;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("lives")) {
                return null;
            }
            LocalWeatherLive localWeatherLive = new LocalWeatherLive();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("lives");
            if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 0 || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null) {
                return localWeatherLive;
            }
            localWeatherLive.setAdCode(m1946a(jSONObjectOptJSONObject, "adcode"));
            localWeatherLive.setProvince(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_PROVINCE));
            localWeatherLive.setCity(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_CITY));
            localWeatherLive.setWeather(m1946a(jSONObjectOptJSONObject, "weather"));
            localWeatherLive.setTemperature(m1946a(jSONObjectOptJSONObject, "temperature"));
            localWeatherLive.setWindDirection(m1946a(jSONObjectOptJSONObject, "winddirection"));
            localWeatherLive.setWindPower(m1946a(jSONObjectOptJSONObject, "windpower"));
            localWeatherLive.setHumidity(m1946a(jSONObjectOptJSONObject, "humidity"));
            localWeatherLive.setReportTime(m1946a(jSONObjectOptJSONObject, "reporttime"));
            return localWeatherLive;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "WeatherForecastResult");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: h */
    public static LocalWeatherForecast m1991h(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("forecasts")) {
                return null;
            }
            LocalWeatherForecast localWeatherForecast = new LocalWeatherForecast();
            JSONArray jSONArray = jSONObject.getJSONArray("forecasts");
            if (jSONArray != null && jSONArray.length() > 0) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(0);
                if (jSONObjectOptJSONObject == null) {
                    return localWeatherForecast;
                }
                localWeatherForecast.setCity(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_CITY));
                localWeatherForecast.setAdCode(m1946a(jSONObjectOptJSONObject, "adcode"));
                localWeatherForecast.setProvince(m1946a(jSONObjectOptJSONObject, DistrictSearchQuery.KEYWORDS_PROVINCE));
                localWeatherForecast.setReportTime(m1946a(jSONObjectOptJSONObject, "reporttime"));
                if (!jSONObjectOptJSONObject.has("casts")) {
                    return localWeatherForecast;
                }
                ArrayList arrayList = new ArrayList();
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("casts");
                if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
                    for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                        LocalDayWeatherForecast localDayWeatherForecast = new LocalDayWeatherForecast();
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject2 != null) {
                            localDayWeatherForecast.setDate(m1946a(jSONObjectOptJSONObject2, "date"));
                            localDayWeatherForecast.setWeek(m1946a(jSONObjectOptJSONObject2, "week"));
                            localDayWeatherForecast.setDayWeather(m1946a(jSONObjectOptJSONObject2, "dayweather"));
                            localDayWeatherForecast.setNightWeather(m1946a(jSONObjectOptJSONObject2, "nightweather"));
                            localDayWeatherForecast.setDayTemp(m1946a(jSONObjectOptJSONObject2, "daytemp"));
                            localDayWeatherForecast.setNightTemp(m1946a(jSONObjectOptJSONObject2, "nighttemp"));
                            localDayWeatherForecast.setDayWindDirection(m1946a(jSONObjectOptJSONObject2, "daywind"));
                            localDayWeatherForecast.setNightWindDirection(m1946a(jSONObjectOptJSONObject2, "nightwind"));
                            localDayWeatherForecast.setDayWindPower(m1946a(jSONObjectOptJSONObject2, "daypower"));
                            localDayWeatherForecast.setNightWindPower(m1946a(jSONObjectOptJSONObject2, "nightpower"));
                            arrayList.add(localDayWeatherForecast);
                        }
                    }
                    localWeatherForecast.setWeatherForecast(arrayList);
                    return localWeatherForecast;
                }
                localWeatherForecast.setWeatherForecast(arrayList);
            }
            return localWeatherForecast;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "WeatherForecastResult");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m1946a(JSONObject jSONObject, String str) throws JSONException {
        return (jSONObject == null || !jSONObject.has(str) || jSONObject.optString(str).equals("[]")) ? "" : jSONObject.optString(str).trim();
    }

    /* JADX INFO: renamed from: b */
    private static int m1961b(JSONObject jSONObject, String str) throws JSONException {
        if (jSONObject != null && jSONObject.has(str)) {
            return jSONObject.optInt(str);
        }
        return -1;
    }

    /* JADX INFO: renamed from: c */
    private static LatLonPoint m1969c(JSONObject jSONObject, String str) throws JSONException {
        if (jSONObject != null && jSONObject.has(str)) {
            return m2011q(jSONObject.optString(str));
        }
        return null;
    }

    /* JADX INFO: renamed from: d */
    private static ArrayList<LatLonPoint> m1977d(JSONObject jSONObject, String str) throws JSONException {
        if (jSONObject.has(str)) {
            return m2009p(jSONObject.optString(str));
        }
        return null;
    }

    /* JADX INFO: renamed from: p */
    private static ArrayList<LatLonPoint> m2009p(String str) {
        ArrayList<LatLonPoint> arrayList = new ArrayList<>();
        for (String str2 : str.split(";")) {
            arrayList.add(m2011q(str2));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: q */
    private static LatLonPoint m2011q(String str) {
        if (str == null || str.equals("") || str.equals("[]")) {
            return null;
        }
        String[] strArrSplit = str.split(",| ");
        if (strArrSplit.length != 2) {
            return null;
        }
        return new LatLonPoint(Double.parseDouble(strArrSplit[1]), Double.parseDouble(strArrSplit[0]));
    }

    /* JADX INFO: renamed from: r */
    private static boolean m2013r(String str) {
        return str == null || str.equals("") || str.equals(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
    }

    /* JADX INFO: renamed from: i */
    public static boolean m1995i(String str) {
        return str == null || str.equals("");
    }

    /* JADX INFO: renamed from: s */
    private static int m2014s(String str) {
        if (str == null || str.equals("") || str.equals("[]")) {
            return 0;
        }
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException e) {
            C0644fq.m1911a(e, "JSONHelper", "str2int");
            return 0;
        }
    }

    /* JADX INFO: renamed from: t */
    private static float m2016t(String str) {
        if (str == null || str.equals("") || str.equals("[]")) {
            return 0.0f;
        }
        try {
            return Float.parseFloat(str);
        } catch (NumberFormatException e) {
            C0644fq.m1911a(e, "JSONHelper", "str2float");
            return 0.0f;
        }
    }

    /* JADX INFO: renamed from: u */
    private static double m2018u(String str) {
        if (str == null || str.equals("") || str.equals("[]")) {
            return 0.0d;
        }
        try {
            return Double.parseDouble(str);
        } catch (NumberFormatException e) {
            C0644fq.m1911a(e, "JSONHelper", "str2float");
            return 0.0d;
        }
    }

    /* JADX INFO: renamed from: v */
    private static long m2020v(String str) {
        if (str == null || str.equals("") || str.equals("[]")) {
            return 0L;
        }
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException e) {
            C0644fq.m1911a(e, "JSONHelper", "str2long");
            return 0L;
        }
    }

    /* JADX INFO: renamed from: w */
    private static boolean m2023w(String str) {
        return (str == null || str.equals("") || str.equals("[]") || str.equals(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT) || !str.equals("1")) ? false : true;
    }

    /* JADX INFO: renamed from: e */
    private static IndoorData m1981e(JSONObject jSONObject, String str) throws JSONException {
        String strM1946a;
        int iM2014s;
        String strM1946a2;
        JSONObject jSONObjectOptJSONObject;
        if (jSONObject.has(str) && (jSONObjectOptJSONObject = jSONObject.optJSONObject(str)) != null && jSONObjectOptJSONObject.has("cpid") && jSONObjectOptJSONObject.has("floor")) {
            strM1946a = m1946a(jSONObjectOptJSONObject, "cpid");
            iM2014s = m2014s(m1946a(jSONObjectOptJSONObject, "floor"));
            strM1946a2 = m1946a(jSONObjectOptJSONObject, "truefloor");
        } else {
            strM1946a = "";
            iM2014s = 0;
            strM1946a2 = "";
        }
        return new IndoorData(strM1946a, iM2014s, strM1946a2);
    }

    /* JADX INFO: renamed from: f */
    private static IndoorDataV2 m1985f(JSONObject jSONObject, String str) throws JSONException {
        String strM1946a;
        String strM1946a2;
        int iM2014s;
        JSONObject jSONObjectOptJSONObject;
        if (!jSONObject.has(str) || (jSONObjectOptJSONObject = jSONObject.optJSONObject(str)) == null) {
            strM1946a = "";
            strM1946a2 = "";
            iM2014s = 0;
        } else {
            z = m2014s(m1946a(jSONObjectOptJSONObject, "indoor_map")) == 1;
            strM1946a = m1946a(jSONObjectOptJSONObject, "cpid");
            iM2014s = m2014s(m1946a(jSONObjectOptJSONObject, "floor"));
            strM1946a2 = m1946a(jSONObjectOptJSONObject, "truefloor");
        }
        return new IndoorDataV2(z, strM1946a, iM2014s, strM1946a2);
    }

    /* JADX INFO: renamed from: g */
    private static Business m1987g(JSONObject jSONObject, String str) throws JSONException {
        String strM1946a;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        JSONObject jSONObjectOptJSONObject;
        if (!jSONObject.has(str) || (jSONObjectOptJSONObject = jSONObject.optJSONObject(str)) == null) {
            strM1946a = "";
            str2 = strM1946a;
            str3 = str2;
            str4 = str3;
            str5 = str4;
            str6 = str5;
            str7 = str6;
            str8 = str7;
            str9 = str8;
            str10 = str9;
        } else {
            String strM1946a2 = m1946a(jSONObjectOptJSONObject, "business_area");
            String strM1946a3 = m1946a(jSONObjectOptJSONObject, "opentime_today");
            String strM1946a4 = m1946a(jSONObjectOptJSONObject, "opentime_week");
            String strM1946a5 = m1946a(jSONObjectOptJSONObject, Constants.Value.TEL);
            String strM1946a6 = m1946a(jSONObjectOptJSONObject, "tag");
            String strM1946a7 = m1946a(jSONObjectOptJSONObject, "rating");
            String strM1946a8 = m1946a(jSONObjectOptJSONObject, "cost");
            String strM1946a9 = m1946a(jSONObjectOptJSONObject, "parking_type");
            String strM1946a10 = m1946a(jSONObjectOptJSONObject, Constants.Name.Recycler.LIST_DATA_ITEM);
            strM1946a = m1946a(jSONObjectOptJSONObject, "cpid");
            str9 = strM1946a9;
            str10 = strM1946a10;
            str7 = strM1946a7;
            str8 = strM1946a8;
            str5 = strM1946a5;
            str6 = strM1946a6;
            str3 = strM1946a3;
            str4 = strM1946a4;
            str2 = strM1946a2;
        }
        Business business = new Business(str2, str3, str4, str5, str6, str7, str8, str9, str10);
        business.setCPID(strM1946a);
        return business;
    }

    /* JADX INFO: renamed from: h */
    private static PoiNavi m1990h(JSONObject jSONObject, String str) throws JSONException {
        String strM1946a;
        LatLonPoint latLonPointM1969c;
        String strM1946a2;
        LatLonPoint latLonPointM1969c2;
        JSONObject jSONObjectOptJSONObject;
        if (!jSONObject.has(str) || (jSONObjectOptJSONObject = jSONObject.optJSONObject(str)) == null) {
            strM1946a = "";
            latLonPointM1969c = null;
            strM1946a2 = "";
            latLonPointM1969c2 = null;
        } else {
            strM1946a = m1946a(jSONObjectOptJSONObject, "navi_poiid");
            latLonPointM1969c = m1969c(jSONObjectOptJSONObject, "entr_location");
            latLonPointM1969c2 = m1969c(jSONObjectOptJSONObject, "exit_location");
            strM1946a2 = m1946a(jSONObjectOptJSONObject, "gridcode");
        }
        return new PoiNavi(strM1946a, latLonPointM1969c, latLonPointM1969c2, strM1946a2);
    }

    /* JADX INFO: renamed from: c */
    public static void m1974c(JSONArray jSONArray, RegeocodeAddress regeocodeAddress) throws JSONException {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            AoiItem aoiItem = new AoiItem();
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            if (jSONObjectOptJSONObject != null) {
                aoiItem.setId(m1946a(jSONObjectOptJSONObject, "id"));
                aoiItem.setName(m1946a(jSONObjectOptJSONObject, "name"));
                aoiItem.setAdcode(m1946a(jSONObjectOptJSONObject, "adcode"));
                aoiItem.setLocation(m1969c(jSONObjectOptJSONObject, "location"));
                aoiItem.setArea(Float.valueOf(m2016t(m1946a(jSONObjectOptJSONObject, "area"))));
                arrayList.add(aoiItem);
            }
        }
        regeocodeAddress.setAois(arrayList);
    }

    /* JADX INFO: renamed from: a */
    private static void m1950a(PoiItem poiItem, JSONObject jSONObject) throws JSONException {
        List<Photo> listM1941Q = m1941Q(jSONObject.optJSONObject("deep_info"));
        if (listM1941Q.size() == 0) {
            listM1941Q = m1941Q(jSONObject);
        }
        poiItem.setPhotos(listM1941Q);
    }

    /* JADX INFO: renamed from: a */
    private static void m1951a(PoiItemV2 poiItemV2, JSONObject jSONObject) throws JSONException {
        poiItemV2.setPhotos(m1941Q(jSONObject));
    }

    /* JADX INFO: renamed from: Q */
    private static List<Photo> m1941Q(JSONObject jSONObject) throws JSONException {
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || !jSONObject.has("photos")) {
            return arrayList;
        }
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("photos");
        for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
            Photo photo = new Photo();
            photo.setTitle(m1946a(jSONObjectOptJSONObject, "title"));
            photo.setUrl(m1946a(jSONObjectOptJSONObject, "url"));
            arrayList.add(photo);
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: i */
    private static PoiItemExtension m1993i(JSONObject jSONObject, String str) throws JSONException {
        String strM1946a;
        String strM1946a2;
        JSONObject jSONObjectOptJSONObject;
        if (!jSONObject.has(str) || (jSONObjectOptJSONObject = jSONObject.optJSONObject(str)) == null) {
            strM1946a = "";
            strM1946a2 = "";
        } else {
            strM1946a = m1946a(jSONObjectOptJSONObject, "open_time");
            strM1946a2 = m1946a(jSONObjectOptJSONObject, "rating");
        }
        return new PoiItemExtension(strM1946a, strM1946a2);
    }

    /* JADX INFO: renamed from: k */
    public static ArrayList<RoutePOIItem> m1999k(JSONObject jSONObject) throws JSONException {
        ArrayList<RoutePOIItem> arrayList = new ArrayList<>();
        Object objOpt = jSONObject.opt("pois");
        if (objOpt instanceof JSONArray) {
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("pois");
            if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() == 0) {
                return arrayList;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    arrayList.add(m1942R(jSONObjectOptJSONObject));
                }
            }
        } else if (objOpt instanceof JSONObject) {
            arrayList.add(m1942R(((JSONObject) objOpt).optJSONObject("poi")));
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: R */
    private static RoutePOIItem m1942R(JSONObject jSONObject) throws JSONException {
        RoutePOIItem routePOIItem = new RoutePOIItem();
        routePOIItem.setID(m1946a(jSONObject, "id"));
        routePOIItem.setTitle(m1946a(jSONObject, "name"));
        routePOIItem.setPoint(m1969c(jSONObject, "location"));
        routePOIItem.setDistance(m2016t(m1946a(jSONObject, "distance")));
        routePOIItem.setDuration(m2016t(m1946a(jSONObject, "duration")));
        routePOIItem.setCPID(m1946a(jSONObject, "cpid"));
        return routePOIItem;
    }

    /* JADX INFO: renamed from: j */
    public static RideRouteResult m1996j(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("data")) {
                return null;
            }
            RideRouteResult rideRouteResult = new RideRouteResult();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
            rideRouteResult.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            rideRouteResult.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            ArrayList arrayList = new ArrayList();
            Object objOpt = jSONObjectOptJSONObject.opt("paths");
            if (objOpt == null) {
                rideRouteResult.setPaths(arrayList);
                return rideRouteResult;
            }
            if (objOpt instanceof JSONArray) {
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths");
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    RidePath ridePathM1943S = m1943S(jSONArrayOptJSONArray.optJSONObject(i));
                    if (ridePathM1943S != null) {
                        arrayList.add(ridePathM1943S);
                    }
                }
            } else if (objOpt instanceof JSONObject) {
                JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("paths");
                if (!jSONObjectOptJSONObject2.has("path")) {
                    rideRouteResult.setPaths(arrayList);
                    return rideRouteResult;
                }
                RidePath ridePathM1943S2 = m1943S(jSONObjectOptJSONObject2.optJSONObject("path"));
                if (ridePathM1943S2 != null) {
                    arrayList.add(ridePathM1943S2);
                }
            }
            rideRouteResult.setPaths(arrayList);
            return rideRouteResult;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseRideRoute");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: k */
    public static RideRouteResultV2 m1998k(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("route")) {
                return null;
            }
            RideRouteResultV2 rideRouteResultV2 = new RideRouteResultV2();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("route");
            rideRouteResultV2.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            rideRouteResultV2.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            ArrayList arrayList = new ArrayList();
            Object objOpt = jSONObjectOptJSONObject.opt("paths");
            if (objOpt == null) {
                rideRouteResultV2.setPaths(arrayList);
                return rideRouteResultV2;
            }
            if (objOpt instanceof JSONArray) {
                JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths");
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    RidePath ridePathM1944T = m1944T(jSONArrayOptJSONArray.optJSONObject(i));
                    if (ridePathM1944T != null) {
                        arrayList.add(ridePathM1944T);
                    }
                }
            }
            rideRouteResultV2.setPaths(arrayList);
            return rideRouteResultV2;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseRideRouteV2");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: S */
    private static RidePath m1943S(JSONObject jSONObject) throws AMapException {
        RidePath ridePath = new RidePath();
        if (jSONObject == null) {
            return null;
        }
        try {
            ridePath.setDistance(m2016t(m1946a(jSONObject, "distance")));
            ridePath.setDuration(m2020v(m1946a(jSONObject, "duration")));
            if (jSONObject.has("steps")) {
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("steps");
                ArrayList arrayList = new ArrayList();
                if (jSONArrayOptJSONArray == null) {
                    return null;
                }
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    RideStep rideStep = new RideStep();
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        rideStep.setInstruction(m1946a(jSONObjectOptJSONObject, "instruction"));
                        rideStep.setOrientation(m1946a(jSONObjectOptJSONObject, "orientation"));
                        rideStep.setRoad(m1946a(jSONObjectOptJSONObject, "road"));
                        rideStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "distance")));
                        rideStep.setDuration(m2016t(m1946a(jSONObjectOptJSONObject, "duration")));
                        rideStep.setPolyline(m1977d(jSONObjectOptJSONObject, Constant.Name.POLYLINE));
                        rideStep.setAction(m1946a(jSONObjectOptJSONObject, "action"));
                        rideStep.setAssistantAction(m1946a(jSONObjectOptJSONObject, "assistant_action"));
                        arrayList.add(rideStep);
                    }
                }
                ridePath.setSteps(arrayList);
                m1979d(ridePath, arrayList);
            }
            return ridePath;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseRidePath");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: T */
    private static RidePath m1944T(JSONObject jSONObject) throws AMapException {
        RidePath ridePath = new RidePath();
        if (jSONObject == null) {
            return null;
        }
        try {
            ridePath.setDistance(m2016t(m1946a(jSONObject, "distance")));
            ridePath.setDuration(m2020v(m1946a(jSONObject, "duration")));
            if (jSONObject.has("steps")) {
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("steps");
                ArrayList arrayList = new ArrayList();
                if (jSONArrayOptJSONArray == null) {
                    return null;
                }
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    RideStep rideStep = new RideStep();
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        rideStep.setInstruction(m1946a(jSONObjectOptJSONObject, "instruction"));
                        rideStep.setOrientation(m1946a(jSONObjectOptJSONObject, "orientation"));
                        rideStep.setRoad(m1946a(jSONObjectOptJSONObject, "road_name"));
                        rideStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject, "step_distance")));
                        JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("cost");
                        if (jSONObjectOptJSONObject2 != null) {
                            rideStep.setDuration(m2016t(m1946a(jSONObjectOptJSONObject2, "duration")));
                        }
                        JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject.optJSONObject("navi");
                        if (jSONObjectOptJSONObject3 != null) {
                            rideStep.setAction(m1946a(jSONObjectOptJSONObject3, "action"));
                            rideStep.setAssistantAction(m1946a(jSONObjectOptJSONObject3, "assistant_action"));
                            rideStep.setRoadType(m2014s(m1946a(jSONObjectOptJSONObject3, "work_type")));
                        }
                        rideStep.setPolyline(m1977d(jSONObjectOptJSONObject, Constant.Name.POLYLINE));
                        arrayList.add(rideStep);
                    }
                }
                ridePath.setSteps(arrayList);
                m1979d(ridePath, arrayList);
            }
            return ridePath;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseRidePathV2");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: l */
    public static DistanceResult m2001l(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("results")) {
                return null;
            }
            DistanceResult distanceResult = new DistanceResult();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("results");
            ArrayList arrayList = new ArrayList();
            int length = jSONArrayOptJSONArray.length();
            for (int i = 0; i < length; i++) {
                DistanceItem distanceItem = new DistanceItem();
                JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i);
                distanceItem.setOriginId(m2014s(m1946a(jSONObject2, "origin_id")));
                distanceItem.setDestId(m2014s(m1946a(jSONObject2, "dest_id")));
                distanceItem.setDistance(m2016t(m1946a(jSONObject2, "distance")));
                distanceItem.setDuration(m2016t(m1946a(jSONObject2, "duration")));
                String strM1946a = m1946a(jSONObject2, "info");
                if (!TextUtils.isEmpty(strM1946a)) {
                    distanceItem.setErrorInfo(strM1946a);
                    distanceItem.setErrorCode(m2014s(m1946a(jSONObject2, "code")));
                }
                arrayList.add(distanceItem);
            }
            distanceResult.setDistanceResults(arrayList);
            return distanceResult;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseRouteDistance");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: m */
    public static TruckRouteRestult m2003m(String str) throws AMapException {
        JSONArray jSONArrayOptJSONArray;
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("data")) {
                return null;
            }
            TruckRouteRestult truckRouteRestult = new TruckRouteRestult();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data").optJSONObject("route");
            truckRouteRestult.setStartPos(m1969c(jSONObjectOptJSONObject, "origin"));
            truckRouteRestult.setTargetPos(m1969c(jSONObjectOptJSONObject, "destination"));
            if (!jSONObjectOptJSONObject.has("paths") || (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths")) == null) {
                return truckRouteRestult;
            }
            ArrayList arrayList = new ArrayList();
            int length = jSONArrayOptJSONArray.length();
            for (int i = 0; i < length; i++) {
                TruckPath truckPath = new TruckPath();
                JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i);
                truckPath.setDistance(m2016t(m1946a(jSONObject2, "distance")));
                truckPath.setDuration(m2020v(m1946a(jSONObject2, "duration")));
                truckPath.setStrategy(m1946a(jSONObject2, Constants.Name.STRATEGY));
                truckPath.setTolls(m2016t(m1946a(jSONObject2, "tolls")));
                truckPath.setTollDistance(m2016t(m1946a(jSONObject2, "toll_distance")));
                truckPath.setTotalTrafficlights(m2014s(m1946a(jSONObject2, "traffic_lights")));
                truckPath.setRestriction(m2014s(m1946a(jSONObject2, "restriction")));
                JSONArray jSONArrayOptJSONArray2 = jSONObject2.optJSONArray("steps");
                if (jSONArrayOptJSONArray2 != null) {
                    ArrayList arrayList2 = new ArrayList();
                    for (int i2 = 0; i2 < jSONArrayOptJSONArray2.length(); i2++) {
                        TruckStep truckStep = new TruckStep();
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i2);
                        if (jSONObjectOptJSONObject2 != null) {
                            truckStep.setInstruction(m1946a(jSONObjectOptJSONObject2, "instruction"));
                            truckStep.setOrientation(m1946a(jSONObjectOptJSONObject2, "orientation"));
                            truckStep.setRoad(m1946a(jSONObjectOptJSONObject2, "road"));
                            truckStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "distance")));
                            truckStep.setTolls(m2016t(m1946a(jSONObjectOptJSONObject2, "tolls")));
                            truckStep.setTollDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "toll_distance")));
                            truckStep.setTollRoad(m1946a(jSONObjectOptJSONObject2, "toll_road"));
                            truckStep.setDuration(m2016t(m1946a(jSONObjectOptJSONObject2, "duration")));
                            truckStep.setPolyline(m1977d(jSONObjectOptJSONObject2, Constant.Name.POLYLINE));
                            truckStep.setAction(m1946a(jSONObjectOptJSONObject2, "action"));
                            truckStep.setAssistantAction(m1946a(jSONObjectOptJSONObject2, "assistant_action"));
                            m1957a(truckStep, jSONObjectOptJSONObject2);
                            m1967b(truckStep, jSONObjectOptJSONObject2);
                            arrayList2.add(truckStep);
                        }
                    }
                    truckPath.setSteps(arrayList2);
                    arrayList.add(truckPath);
                }
            }
            truckRouteRestult.setPaths(arrayList);
            return truckRouteRestult;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseTruckRoute");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1957a(TruckStep truckStep, JSONObject jSONObject) throws AMapException {
        try {
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("cities");
            if (jSONArrayOptJSONArray == null) {
                return;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                RouteSearchCity routeSearchCity = new RouteSearchCity();
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    routeSearchCity.setSearchCityName(m1946a(jSONObjectOptJSONObject, "name"));
                    routeSearchCity.setSearchCitycode(m1946a(jSONObjectOptJSONObject, "citycode"));
                    routeSearchCity.setSearchCityhAdCode(m1946a(jSONObjectOptJSONObject, "adcode"));
                    m1956a(routeSearchCity, jSONObjectOptJSONObject);
                    arrayList.add(routeSearchCity);
                }
            }
            truckStep.setRouteSearchCityList(arrayList);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseCrossCity");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m1967b(TruckStep truckStep, JSONObject jSONObject) throws AMapException {
        try {
            ArrayList arrayList = new ArrayList();
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("tmcs");
            if (jSONArrayOptJSONArray == null) {
                return;
            }
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                TMC tmc = new TMC();
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    tmc.setDistance(m2014s(m1946a(jSONObjectOptJSONObject, "distance")));
                    tmc.setStatus(m1946a(jSONObjectOptJSONObject, "status"));
                    tmc.setPolyline(m1977d(jSONObjectOptJSONObject, Constant.Name.POLYLINE));
                    arrayList.add(tmc);
                }
            }
            truckStep.setTMCs(arrayList);
        } catch (JSONException e) {
            C0644fq.m1911a(e, "JSONHelper", "parseTMCs");
            throw new AMapException("协议解析错误 - ProtocolException");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x00f6  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x01f2  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x020a  */
    /* JADX INFO: renamed from: n */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static DriveRoutePlanResult m2005n(String str) throws AMapException {
        String str2;
        String str3;
        JSONArray jSONArrayOptJSONArray;
        JSONArray jSONArrayOptJSONArray2;
        String str4;
        JSONArray jSONArray;
        String str5;
        JSONArray jSONArray2;
        JSONArray jSONArray3;
        JSONArray jSONArray4;
        String str6;
        JSONArray jSONArray5;
        String str7 = "starttime";
        String str8 = "协议解析错误 - ProtocolException";
        try {
            try {
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    if (jSONObject.has("errcode")) {
                        jSONObject.optInt("errcode");
                        jSONObject.optString("errmsg");
                        jSONObject.optString("errdetail");
                    }
                    if (!jSONObject.has("data")) {
                        return null;
                    }
                    DriveRoutePlanResult driveRoutePlanResult = new DriveRoutePlanResult();
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                    if (jSONObjectOptJSONObject == null || !jSONObjectOptJSONObject.has("paths") || (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("paths")) == null) {
                        return driveRoutePlanResult;
                    }
                    ArrayList arrayList = new ArrayList();
                    int i = 0;
                    while (i < jSONArrayOptJSONArray.length()) {
                        DrivePlanPath drivePlanPath = new DrivePlanPath();
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject2 != null) {
                            drivePlanPath.setDistance(m2016t(m1946a(jSONObjectOptJSONObject2, "distance")));
                            drivePlanPath.setTrafficLights(m2014s(m1946a(jSONObjectOptJSONObject2, "traffic_lights")));
                            JSONArray jSONArrayOptJSONArray3 = jSONObjectOptJSONObject2.optJSONArray("steps");
                            if (jSONArrayOptJSONArray3 != null) {
                                ArrayList arrayList2 = new ArrayList();
                                int i2 = 0;
                                while (i2 < jSONArrayOptJSONArray3.length()) {
                                    DrivePlanStep drivePlanStep = new DrivePlanStep();
                                    JSONArray jSONArray6 = jSONArrayOptJSONArray;
                                    JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray3.optJSONObject(i2);
                                    if (jSONObjectOptJSONObject3 != null) {
                                        jSONArray5 = jSONArrayOptJSONArray3;
                                        drivePlanStep.setAdCode(m1946a(jSONObjectOptJSONObject3, "adcode"));
                                        drivePlanStep.setRoad(m1946a(jSONObjectOptJSONObject3, "road"));
                                        drivePlanStep.setDistance(m2016t(m1946a(jSONObjectOptJSONObject3, "distance")));
                                        str2 = str8;
                                        try {
                                            drivePlanStep.setToll(m2014s(m1946a(jSONObjectOptJSONObject3, RouteSearch.DRIVING_EXCLUDE_TOLL)) == 1);
                                            drivePlanStep.setPolyline(m1977d(jSONObjectOptJSONObject3, Constant.Name.POLYLINE));
                                            arrayList2.add(drivePlanStep);
                                        } catch (JSONException e) {
                                            e = e;
                                        } catch (Throwable th) {
                                            th = th;
                                            C0644fq.m1911a(th, "JSONHelper", "parseDriveRouteThrowable");
                                            throw new AMapException(str2);
                                        }
                                    } else {
                                        str2 = str8;
                                        jSONArray5 = jSONArrayOptJSONArray3;
                                    }
                                    i2++;
                                    jSONArrayOptJSONArray = jSONArray6;
                                    jSONArrayOptJSONArray3 = jSONArray5;
                                    str8 = str2;
                                }
                                jSONArray4 = jSONArrayOptJSONArray;
                                str6 = str8;
                                drivePlanPath.setSteps(arrayList2);
                                arrayList.add(drivePlanPath);
                            } else {
                                jSONArray4 = jSONArrayOptJSONArray;
                                str6 = str8;
                            }
                        }
                        i++;
                        jSONArrayOptJSONArray = jSONArray4;
                        str8 = str6;
                    }
                    str2 = str8;
                    driveRoutePlanResult.setPaths(arrayList);
                    if (!jSONObjectOptJSONObject.has("time_infos") || (jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("time_infos")) == null) {
                        return driveRoutePlanResult;
                    }
                    ArrayList arrayList3 = new ArrayList();
                    int i3 = 0;
                    while (i3 < jSONArrayOptJSONArray2.length()) {
                        TimeInfo timeInfo = new TimeInfo();
                        JSONObject jSONObjectOptJSONObject4 = jSONArrayOptJSONArray2.optJSONObject(i3);
                        if (jSONObjectOptJSONObject4 == null) {
                            str4 = str7;
                            jSONArray = jSONArrayOptJSONArray2;
                        } else {
                            if (!jSONObjectOptJSONObject4.has(str7)) {
                                return driveRoutePlanResult;
                            }
                            timeInfo.setStartTime(m2020v(m1946a(jSONObjectOptJSONObject4, str7)));
                            JSONArray jSONArrayOptJSONArray4 = jSONObjectOptJSONObject4.optJSONArray("elements");
                            if (jSONArrayOptJSONArray4 != null) {
                                ArrayList arrayList4 = new ArrayList();
                                int i4 = 0;
                                while (i4 < jSONArrayOptJSONArray4.length()) {
                                    TimeInfosElement timeInfosElement = new TimeInfosElement();
                                    JSONObject jSONObjectOptJSONObject5 = jSONArrayOptJSONArray4.optJSONObject(i4);
                                    if (jSONObjectOptJSONObject5 != null) {
                                        timeInfosElement.setPathindex(m2014s(m1946a(jSONObjectOptJSONObject5, "pathindex")));
                                        timeInfosElement.setDuration(m2016t(m1946a(jSONObjectOptJSONObject5, "duration")));
                                        timeInfosElement.setTolls(m2016t(m1946a(jSONObjectOptJSONObject5, "tolls")));
                                        int iM2014s = m2014s(m1946a(jSONObjectOptJSONObject5, "restriction"));
                                        timeInfosElement.setRestriction((iM2014s == 2 || iM2014s == -1) ? 0 : 1);
                                        JSONArray jSONArrayOptJSONArray5 = jSONObjectOptJSONObject5.optJSONArray("tmcs");
                                        if (jSONArrayOptJSONArray5 != null) {
                                            ArrayList arrayList5 = new ArrayList();
                                            str5 = str7;
                                            int i5 = 0;
                                            while (i5 < jSONArrayOptJSONArray5.length()) {
                                                TMC tmc = new TMC();
                                                JSONArray jSONArray7 = jSONArrayOptJSONArray2;
                                                JSONObject jSONObjectOptJSONObject6 = jSONArrayOptJSONArray5.optJSONObject(i5);
                                                if (jSONObjectOptJSONObject6 != null) {
                                                    jSONArray3 = jSONArrayOptJSONArray5;
                                                    tmc.setStatus(m1946a(jSONObjectOptJSONObject6, "status"));
                                                    tmc.setDistance(m2014s(m1946a(jSONObjectOptJSONObject6, "distance")));
                                                    tmc.setPolyline(m1977d(jSONObjectOptJSONObject6, Constant.Name.POLYLINE));
                                                    arrayList5.add(tmc);
                                                } else {
                                                    jSONArray3 = jSONArrayOptJSONArray5;
                                                }
                                                i5++;
                                                jSONArrayOptJSONArray2 = jSONArray7;
                                                jSONArrayOptJSONArray5 = jSONArray3;
                                            }
                                            jSONArray2 = jSONArrayOptJSONArray2;
                                            timeInfosElement.setTMCs(arrayList5);
                                            arrayList4.add(timeInfosElement);
                                        } else {
                                            str5 = str7;
                                            jSONArray2 = jSONArrayOptJSONArray2;
                                        }
                                    }
                                    i4++;
                                    str7 = str5;
                                    jSONArrayOptJSONArray2 = jSONArray2;
                                }
                                str4 = str7;
                                jSONArray = jSONArrayOptJSONArray2;
                                timeInfo.setElements(arrayList4);
                                arrayList3.add(timeInfo);
                            }
                        }
                        i3++;
                        str7 = str4;
                        jSONArrayOptJSONArray2 = jSONArray;
                    }
                    driveRoutePlanResult.setTimeInfos(arrayList3);
                    return driveRoutePlanResult;
                } catch (JSONException e2) {
                    e = e2;
                    str2 = str8;
                }
                str3 = str2;
            } catch (JSONException e3) {
                e = e3;
                str3 = "协议解析错误 - ProtocolException";
            }
            C0644fq.m1911a(e, "JSONHelper", "parseDriveRoute");
            throw new AMapException(str3);
        } catch (Throwable th2) {
            th = th2;
            str2 = str8;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1955a(Path path, List<WalkStep> list) {
        List<LatLonPoint> polyline = path.getPolyline();
        if (polyline == null) {
            polyline = new ArrayList<>();
        }
        for (WalkStep walkStep : list) {
            if (walkStep != null && walkStep.getPolyline() != null) {
                polyline.addAll(walkStep.getPolyline());
            }
        }
        path.setPolyline(polyline);
    }

    /* JADX INFO: renamed from: b */
    private static void m1966b(Path path, List<DriveStep> list) {
        List<LatLonPoint> polyline = path.getPolyline();
        if (polyline == null) {
            polyline = new ArrayList<>();
        }
        for (DriveStep driveStep : list) {
            if (driveStep != null && driveStep.getPolyline() != null) {
                polyline.addAll(driveStep.getPolyline());
            }
        }
        path.setPolyline(polyline);
    }

    /* JADX INFO: renamed from: c */
    private static void m1973c(Path path, List<DriveStepV2> list) {
        List<LatLonPoint> polyline = path.getPolyline();
        if (polyline == null) {
            polyline = new ArrayList<>();
        }
        for (DriveStepV2 driveStepV2 : list) {
            if (driveStepV2 != null && driveStepV2.getPolyline() != null) {
                polyline.addAll(driveStepV2.getPolyline());
            }
        }
        path.setPolyline(polyline);
    }

    /* JADX INFO: renamed from: d */
    private static void m1979d(Path path, List<RideStep> list) {
        List<LatLonPoint> polyline = path.getPolyline();
        if (polyline == null) {
            polyline = new ArrayList<>();
        }
        for (RideStep rideStep : list) {
            if (rideStep != null && rideStep.getPolyline() != null) {
                polyline.addAll(rideStep.getPolyline());
            }
        }
        path.setPolyline(polyline);
    }
}
