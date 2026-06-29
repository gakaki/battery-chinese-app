package io.dcloud.p093js.map.amap.adapter;

import android.os.Handler;
import android.os.Message;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.api.services.geocoder.GeocodeAddress;
import com.amap.api.services.geocoder.GeocodeQuery;
import com.amap.api.services.geocoder.GeocodeResult;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.amap.api.services.geocoder.RegeocodeQuery;
import com.amap.api.services.geocoder.RegeocodeResult;
import com.amap.api.services.poisearch.PoiResult;
import com.amap.api.services.poisearch.PoiSearch;
import com.amap.api.services.route.BusPath;
import com.amap.api.services.route.BusRouteResult;
import com.amap.api.services.route.DrivePath;
import com.amap.api.services.route.DriveRouteResult;
import com.amap.api.services.route.DriveStep;
import com.amap.api.services.route.RideRouteResult;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.WalkPath;
import com.amap.api.services.route.WalkRouteResult;
import com.facebook.common.callercontext.ContextChain;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.p093js.map.amap.JsMapManager;
import io.dcloud.p093js.map.amap.JsMapRoute;
import io.dcloud.p093js.map.amap.MapJsUtil;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class MapSearch {
    private static final int BUS_MODE_SEARCH = 0;
    private static final int DRIVING_MODE_SEARCH = 1;
    private static final int POISEARCH_TYPE = 0;
    private static final int ROUTESEARCH_TYPE = 1;
    private static final int SEARCH_ACTION = 10000;
    private static final int WALK_MODE_SEARCH = 2;
    private ArrayList<AMapSearchResultData> mCallResultDatas;
    public String mCallbackId;
    private IWebview mIWebview;
    private int mPageCapacity;
    private RouteSearch mSearchHandler;
    private int mIndex = 0;
    private int busMode = 0;
    private int drivingMode = 0;
    private int walkMode = 0;
    private Handler mHandler = new Handler() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.1
        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            super.handleMessage(msg);
            if (msg.what != 10000) {
                return;
            }
            AMapSearchResultData aMapSearchResultData = (AMapSearchResultData) msg.obj;
            if ((aMapSearchResultData.pStart instanceof LatLonPoint) && (aMapSearchResultData.pEnd instanceof LatLonPoint)) {
                int i = aMapSearchResultData.type;
                if (i == 0) {
                    MapSearch.this.transitSearch(aMapSearchResultData.pStart, aMapSearchResultData.pEnd, aMapSearchResultData.endCity);
                } else if (i == 1) {
                    MapSearch.this.drivingSearch(aMapSearchResultData.pStart, aMapSearchResultData.startCity, aMapSearchResultData.pEnd, aMapSearchResultData.endCity);
                } else {
                    if (i != 2) {
                        return;
                    }
                    MapSearch.this.walkingSearch(aMapSearchResultData.pStart, aMapSearchResultData.startCity, aMapSearchResultData.pEnd, aMapSearchResultData.endCity);
                }
            }
        }
    };
    DHMapView mMapView = null;
    RouteSearch.OnRouteSearchListener mRouteSearchListener = new RouteSearch.OnRouteSearchListener() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.6
        @Override // com.amap.api.services.route.RouteSearch.OnRouteSearchListener
        public void onRideRouteSearched(RideRouteResult rideRouteResult, int i) {
        }

        @Override // com.amap.api.services.route.RouteSearch.OnRouteSearchListener
        public void onWalkRouteSearched(WalkRouteResult walkRouteResult, int iError) {
            int i = iError == 1000 ? 0 : iError;
            if (i == 0) {
                if (walkRouteResult == null || walkRouteResult.getPaths() == null || walkRouteResult.getPaths().size() <= 0) {
                    MapSearch.this.route_error_callback_js(-1, "对不起，没有搜索到相关数据！");
                    return;
                }
                List<WalkPath> paths = walkRouteResult.getPaths();
                MapPoint mapPoint = MapSearch.this.getMapPoint(walkRouteResult.getStartPos());
                MapPoint mapPoint2 = MapSearch.this.getMapPoint(walkRouteResult.getTargetPos());
                route_callback_js(mapPoint, mapPoint2, paths.size(), i, MapSearch.this.toWalkRouteArray(paths, mapPoint, mapPoint2));
                return;
            }
            if (i == 27 || i == 1804) {
                MapSearch.this.route_error_callback_js(i, DOMException.MSG_NETWORK_ERROR);
            } else if (i == 32 || i == 1001) {
                MapSearch.this.route_error_callback_js(i, "签名错误");
            } else {
                MapSearch.this.route_error_callback_js(i, DOMException.MSG_UNKNOWN_ERROR);
            }
        }

        @Override // com.amap.api.services.route.RouteSearch.OnRouteSearchListener
        public void onDriveRouteSearched(DriveRouteResult driveRouteResult, int iError) {
            int i = iError == 1000 ? 0 : iError;
            if (i == 0) {
                if (driveRouteResult == null || driveRouteResult.getPaths() == null || driveRouteResult.getPaths().size() <= 0) {
                    MapSearch.this.route_error_callback_js(-1, "对不起，没有搜索到相关数据！");
                    return;
                }
                List<DrivePath> paths = driveRouteResult.getPaths();
                MapPoint mapPoint = MapSearch.this.getMapPoint(driveRouteResult.getStartPos());
                MapPoint mapPoint2 = MapSearch.this.getMapPoint(driveRouteResult.getTargetPos());
                route_callback_js(mapPoint, mapPoint2, paths.size(), i, MapSearch.this.toDriveRouteArray(paths, mapPoint, mapPoint2));
                return;
            }
            if (i == 27 || i == 1804) {
                MapSearch.this.route_error_callback_js(i, DOMException.MSG_NETWORK_ERROR);
            } else if (i == 32 || i == 1001) {
                MapSearch.this.route_error_callback_js(i, "签名错误");
            } else {
                MapSearch.this.route_error_callback_js(i, DOMException.MSG_UNKNOWN_ERROR);
            }
        }

        @Override // com.amap.api.services.route.RouteSearch.OnRouteSearchListener
        public void onBusRouteSearched(BusRouteResult busRouteResult, int iError) {
            int i = iError == 1000 ? 0 : iError;
            if (i == 0) {
                if (busRouteResult == null || busRouteResult.getPaths() == null || busRouteResult.getPaths().size() <= 0) {
                    MapSearch.this.route_error_callback_js(-1, "对不起，没有搜索到相关数据！");
                    return;
                }
                List<BusPath> paths = busRouteResult.getPaths();
                MapPoint mapPoint = MapSearch.this.getMapPoint(busRouteResult.getStartPos());
                MapPoint mapPoint2 = MapSearch.this.getMapPoint(busRouteResult.getTargetPos());
                route_callback_js(mapPoint, mapPoint2, paths.size(), i, MapSearch.this.toBusRouteArray(paths, mapPoint, mapPoint2));
                return;
            }
            if (i == 27 || i == 1804) {
                MapSearch.this.route_error_callback_js(i, DOMException.MSG_NETWORK_ERROR);
            } else if (i == 32 || i == 1001) {
                MapSearch.this.route_error_callback_js(i, "签名错误");
            } else {
                MapSearch.this.route_error_callback_js(i, DOMException.MSG_UNKNOWN_ERROR);
            }
        }

        private void route_callback_js(MapPoint sPoint, MapPoint ePoint, int routeNumber, int state, JSONArray routeList) {
            StringBuffer stringBuffer = new StringBuffer();
            MapSearch.this.create_js_SearchRouteResult_Obj("srr", stringBuffer);
            MapJsUtil.assignJsVar(stringBuffer, "srr", "__state__", state);
            MapJsUtil.assignJsVar(stringBuffer, "srr", "__type__", 1.0d);
            MapJsUtil.assignJsVar(stringBuffer, "srr", "startPosition", MapJsUtil.wrapJsEvalString(MapSearch.this.create_js_Position_Obj(sPoint, "startPosition"), "startPosition"), false);
            MapJsUtil.assignJsVar(stringBuffer, "srr", "endPosition", MapJsUtil.wrapJsEvalString(MapSearch.this.create_js_Position_Obj(ePoint, "endPosition"), "endPosition"), false);
            MapJsUtil.assignJsVar(stringBuffer, "srr", "routeNumber", routeNumber);
            MapJsUtil.assignJsVar(stringBuffer, "srr", "routeList", routeList);
            MapSearch.this.onSearchComplete(1, MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "srr"));
        }
    };
    PoiSearch.OnPoiSearchListener mPoiSearchListener = new PoiSearch.OnPoiSearchListener() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.7
        @Override // com.amap.api.services.poisearch.PoiSearch.OnPoiSearchListener
        public void onPoiItemSearched(PoiItem poiItem, int i) {
        }

        @Override // com.amap.api.services.poisearch.PoiSearch.OnPoiSearchListener
        public void onPoiSearched(PoiResult poiResult, int code) {
            ArrayList<PoiItem> arrayList;
            int size;
            int pageCount;
            int pageNum;
            if (code == 1000) {
                code = 0;
            }
            StringBuffer stringBuffer = new StringBuffer();
            MapSearch.this.create_js_SearchPoiResult_Obj("spr", stringBuffer);
            MapJsUtil.assignJsVar(stringBuffer, "spr", "__state__", code);
            MapJsUtil.assignJsVar(stringBuffer, "spr", "__type__", 0.0d);
            if (code != 0) {
                if (code == 27 || code == 1804) {
                    MapJsUtil.assignJsVar(stringBuffer, "spr", "errorMsg", DOMException.MSG_NETWORK_ERROR);
                    MapSearch.this.onSearchComplete(0, MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "spr"));
                    return;
                } else if (code == 32 || code == 1001) {
                    MapJsUtil.assignJsVar(stringBuffer, "spr", "errorMsg", "签名错误");
                    MapSearch.this.onSearchComplete(0, MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "spr"));
                    return;
                } else {
                    MapJsUtil.assignJsVar(stringBuffer, "spr", "errorMsg", DOMException.MSG_UNKNOWN_ERROR);
                    MapSearch.this.onSearchComplete(0, MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "spr"));
                    return;
                }
            }
            if (poiResult != null) {
                size = poiResult.getPois().size();
                pageCount = poiResult.getPageCount();
                pageNum = poiResult.getQuery().getPageNum();
                arrayList = poiResult.getPois();
            } else {
                arrayList = new ArrayList<>();
                size = 0;
                pageCount = 0;
                pageNum = 0;
            }
            MapJsUtil.assignJsVar(stringBuffer, "spr", "currentNumber", size);
            MapJsUtil.assignJsVar(stringBuffer, "spr", "pageNumber", pageCount);
            MapJsUtil.assignJsVar(stringBuffer, "spr", "pageIndex", pageNum);
            MapJsUtil.assignJsVar(stringBuffer, "spr", "poiList", MapSearch.this.toPositionArray(arrayList));
            MapSearch.this.onSearchComplete(0, MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "spr"));
        }
    };

    public int getPageCapacity() {
        return this.mPageCapacity;
    }

    public void setDrivingPolicy(int pDrivingPolicy) {
        this.drivingMode = pDrivingPolicy;
    }

    public void setMapView(DHMapView pMapView) {
        this.mMapView = pMapView;
    }

    public void setTransitPolicy(int pTransitPolicy) {
        this.busMode = pTransitPolicy;
    }

    public void setWalkPolicy(int walkPolicy) {
        this.walkMode = walkPolicy;
    }

    public MapSearch(IWebview pIWebview) {
        try {
            this.mIWebview = pIWebview;
            RouteSearch routeSearch = new RouteSearch(pIWebview.getActivity());
            this.mSearchHandler = routeSearch;
            routeSearch.setRouteSearchListener(this.mRouteSearchListener);
        } catch (Exception unused) {
        }
    }

    public void setPageCapacity(String pageCapacity) {
        this.mPageCapacity = PdrUtil.parseInt(pageCapacity, 10);
    }

    public void poiSearchInCity(String pCity, String pKeyCode, String index) {
        PoiSearch.Query query = new PoiSearch.Query(pKeyCode, "", pCity);
        int i = PdrUtil.parseInt(index, 0);
        this.mIndex = i;
        query.setPageNum(i + 1);
        query.setPageSize(this.mPageCapacity);
        try {
            PoiSearch poiSearch = new PoiSearch(this.mIWebview.getContext(), query);
            poiSearch.setOnPoiSearchListener(this.mPoiSearchListener);
            poiSearch.searchPOIAsyn();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void poiSearchNearBy(final String pKeyCode, final MapPoint pCenter, String pRadius, final String index) {
        final int i = PdrUtil.parseInt(pRadius, 0);
        getCityKey(new RegeocodeQuery(pCenter.getLatLngPoint(), i, GeocodeSearch.AMAP), new ICallBack() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.2
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int pType, Object pArgs) {
                if (pArgs == null) {
                    return null;
                }
                try {
                    PoiSearch.Query query = new PoiSearch.Query(pKeyCode, "", (String) pArgs);
                    query.setPageSize(MapSearch.this.mPageCapacity);
                    MapSearch.this.mIndex = PdrUtil.parseInt(index, 0);
                    query.setPageNum(MapSearch.this.mIndex + 1);
                    PoiSearch poiSearch = new PoiSearch(MapSearch.this.mIWebview.getContext(), query);
                    poiSearch.setBound(new PoiSearch.SearchBound(pCenter.getLatLngPoint(), i));
                    poiSearch.setOnPoiSearchListener(MapSearch.this.mPoiSearchListener);
                    poiSearch.searchPOIAsyn();
                    return null;
                } catch (Exception e) {
                    e.printStackTrace();
                    return null;
                }
            }
        });
    }

    public void poiSearchInbounds(final String pKeyCode, final MapPoint ptLB, final MapPoint ptRT, final String index) {
        getCityKey(new RegeocodeQuery(ptLB.getLatLngPoint(), 200.0f, GeocodeSearch.AMAP), new ICallBack() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.3
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int pType, Object pArgs) {
                if (pArgs == null) {
                    return null;
                }
                try {
                    PoiSearch.Query query = new PoiSearch.Query(pKeyCode, "", (String) pArgs);
                    query.setPageSize(MapSearch.this.mPageCapacity);
                    MapSearch.this.mIndex = PdrUtil.parseInt(index, 0);
                    query.setPageNum(MapSearch.this.mIndex + 1);
                    PoiSearch poiSearch = new PoiSearch(MapSearch.this.mIWebview.getContext(), query);
                    poiSearch.setBound(new PoiSearch.SearchBound(ptLB.getLatLngPoint(), ptRT.getLatLngPoint()));
                    poiSearch.setOnPoiSearchListener(MapSearch.this.mPoiSearchListener);
                    poiSearch.searchPOIAsyn();
                    return null;
                } catch (Exception e) {
                    e.printStackTrace();
                    return null;
                }
            }
        });
    }

    public boolean setTransitPolicy(String pPolicy) {
        if ("TRANSIT_FEE_FIRST".equals(pPolicy)) {
            this.busMode = 1;
            return true;
        }
        if ("TRANSIT_TIME_FIRST".equals(pPolicy)) {
            this.busMode = 0;
            return true;
        }
        if ("TRANSIT_TRANSFER_FIRST".equals(pPolicy)) {
            this.busMode = 2;
            return true;
        }
        if (!"TRANSIT_WALK_FIRST".equals(pPolicy)) {
            return false;
        }
        this.busMode = 3;
        return true;
    }

    public boolean setDrivingPolicy(String pPolicy) {
        if ("DRIVING_DIS_FIRST".equals(pPolicy)) {
            this.drivingMode = 2;
            return true;
        }
        if ("DRIVING_FEE_FIRST".equals(pPolicy)) {
            this.drivingMode = 1;
            return true;
        }
        if (!"DRIVING_NO_EXPRESSWAY".equals(pPolicy)) {
            return false;
        }
        this.drivingMode = 6;
        return true;
    }

    public void transitSearch(Object pStart, Object pEnd, String city) {
        AMapSearchResultData aMapSearchResultData = new AMapSearchResultData(0, pStart, null, pEnd, city);
        LatLonPoint latLonPoint = getLatLonPoint(pStart, city, aMapSearchResultData, 1);
        LatLonPoint latLonPoint2 = getLatLonPoint(pEnd, city, aMapSearchResultData, 2);
        if (latLonPoint == null || latLonPoint2 == null) {
            return;
        }
        this.mSearchHandler.calculateBusRouteAsyn(new RouteSearch.BusRouteQuery(new RouteSearch.FromAndTo(latLonPoint, latLonPoint2), this.busMode, city, 0));
    }

    public void drivingSearch(Object pStart, String startCity, Object pEnd, String endCity) {
        AMapSearchResultData aMapSearchResultData = new AMapSearchResultData(1, pStart, startCity, pEnd, endCity);
        LatLonPoint latLonPoint = getLatLonPoint(pStart, startCity, aMapSearchResultData, 1);
        LatLonPoint latLonPoint2 = getLatLonPoint(pEnd, endCity, aMapSearchResultData, 2);
        if (latLonPoint == null || latLonPoint2 == null) {
            return;
        }
        this.mSearchHandler.calculateDriveRouteAsyn(new RouteSearch.DriveRouteQuery(new RouteSearch.FromAndTo(latLonPoint, latLonPoint2), this.drivingMode, null, null, ""));
    }

    public void walkingSearch(Object pStart, String startCity, Object pEnd, String endCity) {
        AMapSearchResultData aMapSearchResultData = new AMapSearchResultData(2, pStart, startCity, pEnd, endCity);
        LatLonPoint latLonPoint = getLatLonPoint(pStart, startCity, aMapSearchResultData, 1);
        LatLonPoint latLonPoint2 = getLatLonPoint(pEnd, endCity, aMapSearchResultData, 2);
        if (latLonPoint == null || latLonPoint2 == null) {
            return;
        }
        this.mSearchHandler.calculateWalkRouteAsyn(new RouteSearch.WalkRouteQuery(new RouteSearch.FromAndTo(latLonPoint, latLonPoint2), this.walkMode));
    }

    private LatLonPoint getLatLonPoint(Object lonPoint, String city, AMapSearchResultData data, int pointType) {
        if (lonPoint instanceof LatLonPoint) {
            return (LatLonPoint) lonPoint;
        }
        if (lonPoint instanceof MapPoint) {
            if (pointType == 1) {
                data.pStart = ((MapPoint) lonPoint).getLatLngPoint();
            } else {
                data.pEnd = ((MapPoint) lonPoint).getLatLngPoint();
            }
            return ((MapPoint) lonPoint).getLatLngPoint();
        }
        getGeocodeLatLon(new GeocodeQuery((String) lonPoint, city), data, pointType);
        return null;
    }

    private void getGeocodeLatLon(GeocodeQuery query, final AMapSearchResultData data, final int pointType) {
        try {
            GeocodeSearch geocodeSearch = new GeocodeSearch(this.mIWebview.getContext());
            geocodeSearch.getFromLocationNameAsyn(query);
            geocodeSearch.setOnGeocodeSearchListener(new GeocodeSearch.OnGeocodeSearchListener() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.4
                @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                public void onRegeocodeSearched(RegeocodeResult regeocodeResult, int i) {
                }

                @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                public void onGeocodeSearched(GeocodeResult geocodeResult, int i) {
                    if (i == 1000) {
                        List<GeocodeAddress> geocodeAddressList = geocodeResult.getGeocodeAddressList();
                        if (geocodeAddressList != null) {
                            GeocodeAddress geocodeAddress = geocodeAddressList.get(0);
                            if (pointType == 1) {
                                data.pStart = geocodeAddress.getLatLonPoint();
                            } else {
                                data.pEnd = geocodeAddress.getLatLonPoint();
                            }
                            Message message = new Message();
                            message.what = 10000;
                            message.obj = data;
                            MapSearch.this.mHandler.sendMessage(message);
                        }
                    } else {
                        MapSearch.this.route_error_callback_js(-1, DOMException.MSG_PARAMETER_ERROR + "(原错误号" + i + ", 相关SDK官网查询具体错误原因)");
                    }
                    Logger.m5247e("map", "onGeocodeSearched" + geocodeResult.getGeocodeAddressList().size() + "   code=" + i);
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void getCityKey(RegeocodeQuery regeocodeQuery, final ICallBack callBack) {
        try {
            GeocodeSearch geocodeSearch = new GeocodeSearch(this.mIWebview.getContext());
            geocodeSearch.setOnGeocodeSearchListener(new GeocodeSearch.OnGeocodeSearchListener() { // from class: io.dcloud.js.map.amap.adapter.MapSearch.5
                @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                public void onGeocodeSearched(GeocodeResult geocodeResult, int i) {
                }

                @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                public void onRegeocodeSearched(RegeocodeResult regeocodeResult, int i) {
                    if (regeocodeResult != null && regeocodeResult.getRegeocodeAddress() != null) {
                        callBack.onCallBack(1, regeocodeResult.getRegeocodeAddress().getCity());
                    } else {
                        callBack.onCallBack(-1, null);
                    }
                }
            });
            geocodeSearch.getFromLocationAsyn(regeocodeQuery);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSearchComplete(int searchType, String pScript) {
        if (searchType == 0) {
            MapJsUtil.execCallback(this.mIWebview, this.mCallbackId, pScript);
        } else if (searchType == 1) {
            MapJsUtil.execCallback(this.mIWebview, this.mCallbackId, pScript);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StringBuffer create_js_SearchPoiResult_Obj(String pName, StringBuffer pRet) {
        MapJsUtil.create_Js_Var(pRet, pName, "plus.maps.__SearchPoiResult__", null);
        return pRet;
    }

    private String create_js_Position_Obj(PoiItem poi) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(create_js_Point_Obj(getMapPoint(poi.getLatLonPoint()), ContextChain.TAG_PRODUCT));
        MapJsUtil.create_Js_Var(stringBuffer, "pos", "plus.maps.Position", ContextChain.TAG_PRODUCT);
        MapJsUtil.assignJsVar(stringBuffer, "pos", "address", PdrUtil.makeQueryStringAllRegExp(poi.getSnippet()));
        MapJsUtil.assignJsVar(stringBuffer, "pos", DistrictSearchQuery.KEYWORDS_CITY, PdrUtil.makeQueryStringAllRegExp(poi.getCityName()));
        MapJsUtil.assignJsVar(stringBuffer, "pos", "name", PdrUtil.makeQueryStringAllRegExp(poi.getTitle()));
        MapJsUtil.assignJsVar(stringBuffer, "pos", "phone", poi.getTel());
        MapJsUtil.assignJsVar(stringBuffer, "pos", "postcode", poi.getPostcode());
        return MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "pos");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String create_js_Position_Obj(MapPoint pt, String posName) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(create_js_Point_Obj(pt, ContextChain.TAG_PRODUCT));
        MapJsUtil.create_Js_Var(stringBuffer, posName, "plus.maps.Position", ContextChain.TAG_PRODUCT);
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONArray toPositionArray(ArrayList<PoiItem> list) {
        JSONArray jSONArray = new JSONArray();
        Iterator<PoiItem> it = list.iterator();
        while (it.hasNext()) {
            jSONArray.put(create_js_Position_Obj(it.next()));
        }
        return jSONArray;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StringBuffer create_js_SearchRouteResult_Obj(String pName, StringBuffer pRet) {
        MapJsUtil.create_Js_Var(pRet, pName, "plus.maps.__SearchRouteResult__", null);
        return pRet;
    }

    private String create_js_Point_Obj(MapPoint pPoint, String pName) {
        StringBuffer stringBuffer = new StringBuffer();
        float latitude = (float) pPoint.getLatitude();
        MapJsUtil.create_Js_Var(stringBuffer, pName, "plus.maps.Point", ((float) pPoint.getLongitude()) + "," + latitude);
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONArray toWalkRouteArray(List<WalkPath> list, MapPoint startp, MapPoint endp) {
        JSONArray jSONArray = new JSONArray();
        Iterator<WalkPath> it = list.iterator();
        while (it.hasNext()) {
            jSONArray.put(create_jsWalkRouteObject(it.next(), startp, endp));
        }
        return jSONArray;
    }

    private String create_jsWalkRouteObject(WalkPath walkPath, MapPoint startp, MapPoint endp) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(create_js_Point_Obj(startp, "sp"));
        stringBuffer.append(create_js_Point_Obj(endp, "ep"));
        MapJsUtil.create_Js_Var(stringBuffer, "route", "plus.maps.Route", "sp,ep,false");
        MapJsUtil.assignJsVar(stringBuffer, "route", "pointCount", walkPath.getSteps().get(0).getPolyline().size());
        MapJsUtil.assignJsVar(stringBuffer, "route", "distance", walkPath.getSteps().get(0).getDistance());
        MapJsUtil.assignJsVar(stringBuffer, "route", "routeTip", walkPath.getSteps().get(0).getInstruction());
        String str = "Route_" + walkPath.hashCode();
        MapJsUtil.assignJsVar(stringBuffer, "route", "_UUID_", str);
        JsMapRoute jsMapRoute = new JsMapRoute(this.mIWebview);
        jsMapRoute.setRoute(walkPath);
        jsMapRoute.setPoint(startp, endp);
        JsMapManager.getJsMapManager().putJsObject(str, jsMapRoute);
        return MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "route");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONArray toDriveRouteArray(List<DrivePath> list, MapPoint startp, MapPoint endp) {
        JSONArray jSONArray = new JSONArray();
        Iterator<DrivePath> it = list.iterator();
        while (it.hasNext()) {
            jSONArray.put(create_jsDriveRouteObject(it.next(), startp, endp));
        }
        return jSONArray;
    }

    private String create_jsDriveRouteObject(DrivePath dp, MapPoint startp, MapPoint endp) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(create_js_Point_Obj(startp, "sp"));
        stringBuffer.append(create_js_Point_Obj(endp, "ep"));
        MapJsUtil.create_Js_Var(stringBuffer, "route", "plus.maps.Route", "sp,ep,false");
        MapJsUtil.assignJsVar(stringBuffer, "route", "pointCount", dp.getSteps().get(0).getPolyline().size());
        MapJsUtil.assignJsVar(stringBuffer, "route", "distance", dp.getSteps().get(0).getDistance());
        MapJsUtil.assignJsVar(stringBuffer, "route", "routeTip", dp.getSteps().get(0).getInstruction());
        String str = "Route_" + dp.hashCode();
        MapJsUtil.assignJsVar(stringBuffer, "route", "_UUID_", str);
        JsMapRoute jsMapRoute = new JsMapRoute(this.mIWebview);
        jsMapRoute.setRoute(dp);
        jsMapRoute.setPoint(startp, endp);
        JsMapManager.getJsMapManager().putJsObject(str, jsMapRoute);
        JSONArray jSONArray = new JSONArray();
        Iterator<DriveStep> it = dp.getSteps().iterator();
        while (it.hasNext()) {
            Iterator<LatLonPoint> it2 = it.next().getPolyline().iterator();
            while (it2.hasNext()) {
                jSONArray.put(create_js_Point_Obj(getMapPoint(it2.next()), null));
            }
        }
        MapJsUtil.assignJsVar(stringBuffer, "route", "pointList", jSONArray);
        return MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "route");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONArray toBusRouteArray(List<BusPath> list, MapPoint startp, MapPoint endp) {
        JSONArray jSONArray = new JSONArray();
        Iterator<BusPath> it = list.iterator();
        while (it.hasNext()) {
            jSONArray.put(create_jsBusRouteObject(it.next(), startp, endp));
        }
        return jSONArray;
    }

    private String create_jsBusRouteObject(BusPath path, MapPoint startp, MapPoint endp) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(create_js_Point_Obj(startp, "sp"));
        stringBuffer.append(create_js_Point_Obj(endp, "ep"));
        MapJsUtil.create_Js_Var(stringBuffer, "route", "plus.maps.Route", "sp,ep,false");
        MapJsUtil.assignJsVar(stringBuffer, "route", "distance", path.getDistance());
        MapJsUtil.assignJsVar(stringBuffer, "route", "routeTip", "");
        String str = "Route_" + path.hashCode();
        MapJsUtil.assignJsVar(stringBuffer, "route", "_UUID_", str);
        JsMapRoute jsMapRoute = new JsMapRoute(this.mIWebview);
        jsMapRoute.setRoute(path);
        jsMapRoute.setPoint(startp, endp);
        JsMapManager.getJsMapManager().putJsObject(str, jsMapRoute);
        return MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "route");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void route_error_callback_js(int state, String msg) {
        StringBuffer stringBuffer = new StringBuffer();
        create_js_SearchRouteResult_Obj("srr", stringBuffer);
        MapJsUtil.assignJsVar(stringBuffer, "srr", "__state__", state);
        MapJsUtil.assignJsVar(stringBuffer, "srr", "__type__", 1.0d);
        onSearchComplete(1, MapJsUtil.wrapJsEvalString(stringBuffer.toString(), "srr"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public MapPoint getMapPoint(LatLonPoint point) {
        return new MapPoint(point.getLatitude() + "", point.getLongitude() + "");
    }
}
