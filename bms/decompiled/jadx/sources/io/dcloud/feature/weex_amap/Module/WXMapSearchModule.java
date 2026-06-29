package io.dcloud.feature.weex_amap.Module;

import android.content.Context;
import android.os.RemoteException;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.api.services.geocoder.GeocodeResult;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.amap.api.services.geocoder.RegeocodeQuery;
import com.amap.api.services.geocoder.RegeocodeResult;
import com.amap.api.services.help.Inputtips;
import com.amap.api.services.help.InputtipsQuery;
import com.amap.api.services.help.Tip;
import com.amap.api.services.poisearch.PoiResult;
import com.amap.api.services.poisearch.PoiSearch;
import com.amap.apis.utils.core.api.AMapUtilCoreApi;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.WXImage;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.uniapp.annotation.UniJSMethod;
import io.dcloud.feature.uniapp.bridge.UniJSCallback;
import io.dcloud.feature.uniapp.common.UniModule;
import io.dcloud.feature.weex_amap.C2381R;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class WXMapSearchModule extends UniModule {
    private boolean isInitialize = false;

    @UniJSMethod(uiThread = false)
    public String getProvider() {
        return "amap";
    }

    private void initialize() {
        if (this.isInitialize) {
            return;
        }
        try {
            Context context = this.mWXSDKInstance.getContext();
            MapsInitializer.initialize(context);
            AMapUtilCoreApi.setCollectInfoEnable(false);
            boolean z = !AppRuntime.hasPrivacyForNotShown(context);
            PlatformUtil.invokeMethod("com.amap.api.maps.MapsInitializer", "updatePrivacyShow", null, new Class[]{Context.class, Boolean.TYPE, Boolean.TYPE}, new Object[]{context, true, Boolean.valueOf(z)});
            PlatformUtil.invokeMethod("com.amap.api.maps.MapsInitializer", "updatePrivacyAgree", null, new Class[]{Context.class, Boolean.TYPE}, new Object[]{context, Boolean.valueOf(z)});
            this.isInitialize = true;
        } catch (RemoteException unused) {
        }
    }

    @UniJSMethod(uiThread = true)
    public void reverseGeocode(JSONObject data, final UniJSCallback callback) {
        final HashMap map = new HashMap();
        map.put(AbsoluteConst.JSONKEY_MAP_COORD_TYPE, "gcj02");
        LatLonPoint latLonPointCreateLatLonPoint = MapResourceUtils.createLatLonPoint(data.getJSONObject("point"));
        if (data != null && latLonPointCreateLatLonPoint != null) {
            try {
                initialize();
                GeocodeSearch geocodeSearch = new GeocodeSearch(this.mWXSDKInstance.getContext());
                geocodeSearch.setOnGeocodeSearchListener(new GeocodeSearch.OnGeocodeSearchListener() { // from class: io.dcloud.feature.weex_amap.Module.WXMapSearchModule.1
                    @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                    public void onGeocodeSearched(GeocodeResult geocodeResult, int i) {
                    }

                    @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                    public void onRegeocodeSearched(RegeocodeResult result, int i) {
                        if (i != 1000) {
                            if (i == 1001) {
                                map.put("type", Constants.Event.FAIL);
                                map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_key_invalid));
                            } else if (i == 1804) {
                                map.put("type", Constants.Event.FAIL);
                                map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_network_error));
                            } else {
                                map.put("type", Constants.Event.FAIL);
                                map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_unknown_reason) + " errorCode=" + i);
                            }
                        } else if (result != null && result.getRegeocodeAddress() != null && result.getRegeocodeAddress().getFormatAddress() != null) {
                            String formatAddress = result.getRegeocodeAddress().getFormatAddress();
                            map.put("type", WXImage.SUCCEED);
                            map.put("address", formatAddress);
                        } else {
                            map.put("type", Constants.Event.FAIL);
                            map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_no_search_result));
                        }
                        UniJSCallback uniJSCallback = callback;
                        if (uniJSCallback != null) {
                            uniJSCallback.invoke(map);
                        }
                    }
                });
                geocodeSearch.getFromLocationAsyn(new RegeocodeQuery(latLonPointCreateLatLonPoint, 3000, GeocodeSearch.AMAP));
                return;
            } catch (Exception e) {
                if (e instanceof AMapException) {
                    map.put("type", Constants.Event.FAIL);
                    StringBuilder sb = new StringBuilder();
                    AMapException aMapException = (AMapException) e;
                    sb.append(aMapException.getErrorMessage());
                    sb.append(" errorCode=");
                    sb.append(aMapException.getErrorCode());
                    map.put("message", sb.toString());
                    if (callback != null) {
                        callback.invoke(map);
                        return;
                    }
                    return;
                }
                return;
            }
        }
        map.put("type", Constants.Event.FAIL);
        map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_param_error));
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod(uiThread = true)
    public void poiKeywordsSearch(JSONObject data, UniJSCallback callback) {
        if (data != null) {
            searchPOI(data, true, data.getString(DistrictSearchQuery.KEYWORDS_CITY), MapResourceUtils.createLatLonPoint(data.getJSONObject("point")), callback);
        }
    }

    @UniJSMethod(uiThread = true)
    public void poiSearchNearBy(final JSONObject data, final UniJSCallback callback) {
        final LatLonPoint latLonPointCreateLatLonPoint = MapResourceUtils.createLatLonPoint(data.getJSONObject("point"));
        if (data == null || latLonPointCreateLatLonPoint == null) {
            return;
        }
        if (data.containsKey(DistrictSearchQuery.KEYWORDS_CITY)) {
            searchPOI(data, false, data.getString(DistrictSearchQuery.KEYWORDS_CITY), latLonPointCreateLatLonPoint, callback);
        }
        getCityKey(new RegeocodeQuery(latLonPointCreateLatLonPoint, 200.0f, GeocodeSearch.AMAP), new ICallBack() { // from class: io.dcloud.feature.weex_amap.Module.WXMapSearchModule.2
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int pType, Object pArgs) {
                if (pType < 0) {
                    callback.invoke(pArgs);
                    return null;
                }
                if (pArgs != null) {
                    WXMapSearchModule.this.searchPOI(data, false, pArgs.toString(), latLonPointCreateLatLonPoint, callback);
                }
                return null;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void searchPOI(JSONObject data, boolean isKeywords, String city, LatLonPoint point, final UniJSCallback callback) {
        int iIntValue;
        final HashMap map = new HashMap();
        boolean z = true;
        int intValue = data.containsKey("index") ? data.getIntValue("index") : 1;
        String string = data.containsKey("types") ? data.getString("types") : "";
        if (data.containsKey("sortrule") && Integer.valueOf(data.getString("sortrule")).intValue() != 0) {
            z = false;
        }
        if (!data.containsKey("offset") || (iIntValue = Integer.valueOf(data.getString("offset")).intValue()) <= 0) {
            iIntValue = 10;
        }
        if (city == null) {
            city = "";
        }
        initialize();
        PoiSearch.Query query = new PoiSearch.Query(data.getString(IApp.ConfigProperty.CONFIG_KEY), string, city);
        query.setPageSize(iIntValue);
        query.setDistanceSort(z);
        query.setPageNum(intValue);
        if (data.containsKey("cityLimit")) {
            query.setCityLimit(Boolean.valueOf(data.getString("cityLimit")).booleanValue());
        }
        try {
            PoiSearch poiSearch = new PoiSearch(this.mWXSDKInstance.getContext(), query);
            if (!isKeywords) {
                poiSearch.setBound(new PoiSearch.SearchBound(point, data.containsKey(Constant.Name.RADIUS) ? data.getIntValue(Constant.Name.RADIUS) : 3000, z));
            }
            if (point != null) {
                query.setLocation(point);
            }
            poiSearch.setOnPoiSearchListener(new PoiSearch.OnPoiSearchListener() { // from class: io.dcloud.feature.weex_amap.Module.WXMapSearchModule.3
                @Override // com.amap.api.services.poisearch.PoiSearch.OnPoiSearchListener
                public void onPoiItemSearched(PoiItem poiItem, int i) {
                }

                @Override // com.amap.api.services.poisearch.PoiSearch.OnPoiSearchListener
                public void onPoiSearched(PoiResult result, int i) {
                    if (i != 1000) {
                        if (i == 1001) {
                            map.put("type", Constants.Event.FAIL);
                            map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_key_invalid));
                        } else if (i == 1804) {
                            map.put("type", Constants.Event.FAIL);
                            map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_network_error));
                        } else {
                            map.put("type", Constants.Event.FAIL);
                            map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_unknown_reason) + " errorCode=" + i);
                        }
                    } else if (result != null && result.getQuery() != null) {
                        int size = result.getPois().size();
                        int pageCount = result.getPageCount();
                        int pageNum = result.getQuery().getPageNum();
                        ArrayList<PoiItem> pois = result.getPois();
                        map.put("currentNumber", Integer.valueOf(size));
                        map.put("pageNumber", Integer.valueOf(pageCount));
                        map.put("pageIndex", Integer.valueOf(pageNum));
                        map.put("poiList", WXMapSearchModule.this.toPositionArray(pois));
                    }
                    UniJSCallback uniJSCallback = callback;
                    if (uniJSCallback != null) {
                        uniJSCallback.invoke(map);
                    }
                }
            });
            poiSearch.searchPOIAsyn();
        } catch (Exception e) {
            e.printStackTrace();
            if (e instanceof AMapException) {
                map.put("type", Constants.Event.FAIL);
                StringBuilder sb = new StringBuilder();
                AMapException aMapException = (AMapException) e;
                sb.append(aMapException.getErrorMessage());
                sb.append(" errorCode=");
                sb.append(aMapException.getErrorCode());
                map.put("message", sb.toString());
                if (callback != null) {
                    callback.invoke(map);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONArray toPositionArray(ArrayList<PoiItem> pArray) {
        JSONArray jSONArray = new JSONArray();
        if (pArray != null) {
            for (PoiItem poiItem : pArray) {
                JSONObject jSONObject = new JSONObject();
                if (poiItem.getLatLonPoint() != null) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put(Constant.JSONKEY.LATITUDE, (Object) Double.valueOf(poiItem.getLatLonPoint().getLatitude()));
                    jSONObject2.put(Constant.JSONKEY.LONGITUDE, (Object) Double.valueOf(poiItem.getLatLonPoint().getLongitude()));
                    jSONObject.put("location", (Object) jSONObject2);
                }
                jSONObject.put("distance", (Object) Integer.valueOf(poiItem.getDistance()));
                jSONObject.put("address", (Object) PdrUtil.makeQueryStringAllRegExp(poiItem.getSnippet()));
                jSONObject.put(DistrictSearchQuery.KEYWORDS_CITY, (Object) PdrUtil.makeQueryStringAllRegExp(poiItem.getCityName()));
                jSONObject.put("name", (Object) PdrUtil.makeQueryStringAllRegExp(poiItem.getTitle()));
                jSONObject.put("phone", (Object) poiItem.getTel());
                jSONObject.put("postcode", (Object) poiItem.getPostcode());
                jSONObject.put(DistrictSearchQuery.KEYWORDS_PROVINCE, (Object) poiItem.getProvinceName());
                jSONObject.put(DistrictSearchQuery.KEYWORDS_DISTRICT, (Object) poiItem.getAdName());
                jSONObject.put("type", (Object) poiItem.getTypeDes());
                jSONObject.put("typecode", (Object) poiItem.getTypeCode());
                jSONObject.put("adcode", (Object) poiItem.getAdCode());
                jSONArray.add(jSONObject);
            }
        }
        return jSONArray;
    }

    @UniJSMethod(uiThread = true)
    public void inputTipsSearch(JSONObject data, final UniJSCallback callback) {
        if (data != null) {
            initialize();
            InputtipsQuery inputtipsQuery = new InputtipsQuery(data.getString(IApp.ConfigProperty.CONFIG_KEY), data.getString(DistrictSearchQuery.KEYWORDS_CITY));
            if (data.containsKey("types")) {
                inputtipsQuery.setType(data.getString("types"));
            }
            if (data.containsKey("point")) {
                inputtipsQuery.setLocation(MapResourceUtils.createLatLonPoint(data.getJSONObject("point")));
            }
            final HashMap map = new HashMap();
            Inputtips inputtips = new Inputtips(this.mWXSDKInstance.getContext(), inputtipsQuery);
            inputtips.setInputtipsListener(new Inputtips.InputtipsListener() { // from class: io.dcloud.feature.weex_amap.Module.WXMapSearchModule.4
                @Override // com.amap.api.services.help.Inputtips.InputtipsListener
                public void onGetInputtips(List<Tip> list, int i) {
                    if (i == 1000) {
                        map.put("type", WXImage.SUCCEED);
                        map.put("code", 0);
                        JSONArray tips = WXMapSearchModule.this.getTips(list);
                        map.put("count", Integer.valueOf(tips.size()));
                        map.put("tips", tips);
                    } else {
                        map.put("type", Constants.Event.FAIL);
                        map.put("code", Integer.valueOf(i));
                        map.put("message", DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_search_error));
                    }
                    UniJSCallback uniJSCallback = callback;
                    if (uniJSCallback != null) {
                        uniJSCallback.invoke(map);
                    }
                }
            });
            inputtips.requestInputtipsAsyn();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONArray getTips(List<Tip> list) {
        JSONArray jSONArray = new JSONArray();
        for (int i = 0; i < list.size(); i++) {
            Tip tip = list.get(i);
            if (tip.getPoint() != null) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("name", (Object) tip.getName());
                jSONObject.put("address", (Object) tip.getAddress());
                jSONObject.put(DistrictSearchQuery.KEYWORDS_DISTRICT, (Object) tip.getDistrict());
                jSONObject.put("adcode", (Object) tip.getAdcode());
                jSONObject.put("typecode", (Object) tip.getTypeCode());
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put(Constant.JSONKEY.LATITUDE, (Object) Double.valueOf(tip.getPoint().getLatitude()));
                jSONObject2.put(Constant.JSONKEY.LONGITUDE, (Object) Double.valueOf(tip.getPoint().getLatitude()));
                jSONObject.put("location", (Object) jSONObject2);
                jSONArray.add(jSONObject);
            }
        }
        return jSONArray;
    }

    private void getCityKey(RegeocodeQuery regeocodeQuery, final ICallBack callBack) {
        try {
            initialize();
            GeocodeSearch geocodeSearch = new GeocodeSearch(this.mWXSDKInstance.getContext());
            geocodeSearch.setOnGeocodeSearchListener(new GeocodeSearch.OnGeocodeSearchListener() { // from class: io.dcloud.feature.weex_amap.Module.WXMapSearchModule.5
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
            if (e instanceof AMapException) {
                HashMap map = new HashMap();
                map.put("type", Constants.Event.FAIL);
                StringBuilder sb = new StringBuilder();
                AMapException aMapException = (AMapException) e;
                sb.append(aMapException.getErrorMessage());
                sb.append(" errorCode=");
                sb.append(aMapException.getErrorCode());
                map.put("message", sb.toString());
                if (callBack != null) {
                    callBack.onCallBack(-1, map);
                }
            }
        }
    }
}
