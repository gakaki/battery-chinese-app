package io.dcloud.p093js.geolocation.amap;

import android.content.Context;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.apis.utils.core.api.AMapUtilCoreApi;
import io.dcloud.common.DHInterface.FeatureMessageDispatcher;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.NetTool;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.p093js.geolocation.GeoManagerBase;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class AMapGeoManager extends GeoManagerBase {
    public static final String TAG = "AMapGeoManager";
    static AMapGeoManager mInstance;
    boolean hasAppkey;
    boolean isGeocode;
    boolean isStreamApp;
    AMapLocationClient mClient;
    HashMap<String, AMapLocationClient> mContinuousMap;
    AMapLocationClientOption mOption;
    HashMap<String, AMapLocationClient> mSingleTimeMap;

    private int convertGeolocationErrorCode(int sdkCode) {
        if (sdkCode == 2) {
            return 2;
        }
        if (sdkCode == 4) {
            return 3;
        }
        switch (sdkCode) {
        }
        return 2;
    }

    public AMapGeoManager(Context pContext) {
        super(pContext);
        this.hasAppkey = false;
        this.isGeocode = true;
        this.isStreamApp = false;
        this.mClient = null;
        this.mOption = null;
        this.mContinuousMap = new HashMap<>();
        this.mSingleTimeMap = new HashMap<>();
        boolean z = !AppRuntime.hasPrivacyForNotShown(pContext);
        this.hasAppkey = !PdrUtil.isEmpty(AndroidResources.getMetaValue("com.amap.api.v2.apikey"));
        PlatformUtil.invokeMethod("com.amap.api.location.AMapLocationClient", "updatePrivacyShow", null, new Class[]{Context.class, Boolean.TYPE, Boolean.TYPE}, new Object[]{pContext, true, Boolean.valueOf(z)});
        PlatformUtil.invokeMethod("com.amap.api.location.AMapLocationClient", "updatePrivacyAgree", null, new Class[]{Context.class, Boolean.TYPE}, new Object[]{pContext, Boolean.valueOf(z)});
    }

    public static AMapGeoManager getInstance(Context pContext) {
        Context applicationContext = pContext.getApplicationContext();
        AMapGeoManager aMapGeoManager = mInstance;
        if (aMapGeoManager != null) {
            return aMapGeoManager;
        }
        AMapGeoManager aMapGeoManager2 = new AMapGeoManager(applicationContext);
        mInstance = aMapGeoManager2;
        return aMapGeoManager2;
    }

    @Override // io.dcloud.p093js.geolocation.GeoManagerBase
    public String execute(IWebview pWebViewImpl, String pActionName, String[] pJsArgs) {
        int i;
        try {
            String str = pJsArgs.length > 7 ? pJsArgs[6] : "null";
            int i2 = !"null".equals(str) ? Integer.parseInt(str) : Integer.MAX_VALUE;
            String str2 = pJsArgs.length > 8 ? pJsArgs[7] : "5000";
            if (str2.equals("null")) {
                i = 5000;
            } else {
                int i3 = Integer.parseInt(str2);
                i = i3 < 1000 ? 1000 : i3;
            }
            AMapUtilCoreApi.setCollectInfoEnable(false);
            if (pActionName.startsWith("getCurrentPosition")) {
                this.isGeocode = Boolean.parseBoolean(pJsArgs[5]);
                startLocating(pWebViewImpl, pJsArgs[0], null, Boolean.parseBoolean(pJsArgs[1]), i2, -1, pActionName.endsWith("DLGEO"), false);
            } else if (pActionName.startsWith("watchPosition")) {
                this.isGeocode = Boolean.parseBoolean(pJsArgs[5]);
                boolean z = Boolean.parseBoolean(pJsArgs[2]);
                pWebViewImpl.obtainFrameView().addFrameViewListener(new IEventCallback() { // from class: io.dcloud.js.geolocation.amap.AMapGeoManager.1
                    @Override // io.dcloud.common.DHInterface.IEventCallback
                    public Object onCallBack(String pEventType, Object pArgs) {
                        if ((!PdrUtil.isEquals(pEventType, AbsoluteConst.EVENTS_WINDOW_CLOSE) && !PdrUtil.isEquals(pEventType, AbsoluteConst.EVENTS_CLOSE)) || !(pArgs instanceof IWebview)) {
                            return null;
                        }
                        AMapGeoManager.this.stopContinuousLocating();
                        ((AdaFrameView) ((IWebview) pArgs).obtainFrameView()).removeFrameViewListener(this);
                        return null;
                    }
                });
                startLocating(pWebViewImpl, pJsArgs[0], pJsArgs[1], z, i2, i, pActionName.endsWith("DLGEO"), true);
            } else if (pActionName.startsWith("clearWatch")) {
                this.keySet.remove(pJsArgs[0]);
                AMapLocationClient aMapLocationClientRemove = this.mContinuousMap.remove(pJsArgs[0]);
                if (aMapLocationClientRemove != null) {
                    aMapLocationClientRemove.setLocationListener(null);
                    aMapLocationClientRemove.stopLocation();
                }
            }
            return "";
        } catch (Exception e) {
            Logger.m5247e(TAG, e.getMessage());
            return "";
        }
    }

    public void startLocating(final IWebview pWebViewImpl, final String pCallbackId, final String key, boolean enableHighAccuracy, int timeOut, int intervals, final boolean isDLGeo, final boolean continuous) {
        if (this.hasAppkey) {
            try {
                this.mClient = new AMapLocationClient(pWebViewImpl.getContext());
                AMapLocationClientOption aMapLocationClientOption = new AMapLocationClientOption();
                this.mOption = aMapLocationClientOption;
                aMapLocationClientOption.setNoLocReqCgiEnable(false);
                this.mOption.setOnceLocationLatest(false);
                if (PdrUtil.isEmpty(key)) {
                    this.mOption.setOnceLocation(true);
                    this.mSingleTimeMap.put(pCallbackId, this.mClient);
                } else {
                    this.mOption.setInterval(intervals);
                    this.keySet.add(key);
                    this.mContinuousMap.put(key, this.mClient);
                }
                if (NetTool.isNetworkAvailable(this.mContext)) {
                    if (enableHighAccuracy) {
                        this.mOption.setLocationMode(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
                        this.mOption.setOnceLocationLatest(true);
                    } else {
                        this.mOption.setLocationMode(AMapLocationClientOption.AMapLocationMode.Battery_Saving);
                        this.mOption.setOnceLocationLatest(false);
                    }
                    this.mOption.setLocationCacheEnable(false);
                    this.mOption.setHttpTimeOut(timeOut);
                } else {
                    this.mOption.setLocationMode(AMapLocationClientOption.AMapLocationMode.Device_Sensors);
                    this.mOption.setOnceLocationLatest(false);
                    if (Integer.MAX_VALUE == timeOut) {
                        this.mOption.setHttpTimeOut(3000L);
                    } else {
                        this.mOption.setHttpTimeOut(timeOut);
                    }
                }
                this.mClient.setLocationOption(this.mOption);
                this.mClient.setLocationListener(new AMapLocationListener() { // from class: io.dcloud.js.geolocation.amap.AMapGeoManager.2
                    @Override // com.amap.api.location.AMapLocationListener
                    public void onLocationChanged(AMapLocation aMapLocation) {
                        if (aMapLocation.getAddress() != null) {
                            FeatureMessageDispatcher.dispatchMessage("record_address", aMapLocation.getAddress() != null ? aMapLocation.getAddress() : null);
                        }
                        AMapGeoManager.this.callBack2Front(aMapLocation, pWebViewImpl, pCallbackId, isDLGeo, continuous);
                    }
                });
                this.mClient.startLocation();
                return;
            } catch (Exception unused) {
                return;
            }
        }
        Deprecated_JSUtil.execCallback(pWebViewImpl, pCallbackId, StringUtil.format(DOMException.JSON_ERROR_INFO, 16, DOMException.MSG_GEOLOCATION_HASNT_AMAP_KEY), JSUtil.ERROR, true, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopContinuousLocating() {
        for (Map.Entry<String, AMapLocationClient> entry : this.mContinuousMap.entrySet()) {
            System.out.println("key= " + entry.getKey() + " and value= " + entry.getValue());
            if (!PdrUtil.isEmpty(entry.getValue())) {
                entry.getValue().stopLocation();
            }
        }
    }

    private JSONObject makeJSON(AMapLocation pLoc) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(Constant.JSONKEY.LATITUDE, pLoc.getLatitude());
            jSONObject.put(Constant.JSONKEY.LONGITUDE, pLoc.getLongitude());
            jSONObject.put("altitude", pLoc.getAltitude());
            jSONObject.put("accuracy", pLoc.getAccuracy());
            jSONObject.put("altitudeAccuracy", 0);
            jSONObject.put("heading", pLoc.getBearing());
            jSONObject.put("velocity", pLoc.getSpeed());
            jSONObject.put("coordsType", "gcj02");
            jSONObject.put("timestamp", pLoc.getTime());
            if (this.isGeocode) {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject.put("address", jSONObject2);
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_COUNTRY, pLoc.getCountry());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_PROVINCE, pLoc.getProvince());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_CITY, pLoc.getCity());
                jSONObject2.put(DistrictSearchQuery.KEYWORDS_DISTRICT, pLoc.getDistrict());
                jSONObject2.put("street", pLoc.getStreet());
                jSONObject2.put("streetNum", pLoc.getStreetNum());
                jSONObject2.put("poiName", pLoc.getPoiName());
                jSONObject2.put("postalCode", (Object) null);
                jSONObject2.put("cityCode", pLoc.getCityCode());
                jSONObject.put("addresses", pLoc.getAddress());
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        saveGeoData(pLoc, "gcj02");
        return jSONObject;
    }

    @Override // io.dcloud.p093js.geolocation.GeoManagerBase
    public void onDestroy() {
        for (Map.Entry<String, AMapLocationClient> entry : this.mContinuousMap.entrySet()) {
            if (!PdrUtil.isEmpty(entry.getValue())) {
                entry.getValue().onDestroy();
            }
        }
        this.mContinuousMap.clear();
        for (Map.Entry<String, AMapLocationClient> entry2 : this.mSingleTimeMap.entrySet()) {
            if (!PdrUtil.isEmpty(entry2.getValue())) {
                entry2.getValue().onDestroy();
            }
        }
        this.mSingleTimeMap.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void callBack2Front(AMapLocation location, IWebview pWebViewImpl, String callbackId, boolean isDLGeo, boolean continuous) {
        String str;
        if (!continuous && !PdrUtil.isEmpty(this.mSingleTimeMap.get(callbackId))) {
            this.mSingleTimeMap.get(callbackId).stopLocation();
        }
        if (location != null && location.getErrorCode() == 0) {
            callback(pWebViewImpl, callbackId, makeJSON(location).toString(), JSUtil.f5263OK, true, continuous, isDLGeo);
            return;
        }
        if (location == null) {
            str = StringUtil.format(DOMException.JSON_ERROR_INFO, 17, DOMException.toString(17, "geolocation", DOMException.MSG_GEOLOCATION_PROVIDER_ERROR, (String) null));
        } else {
            str = StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(convertGeolocationErrorCode(location.getErrorCode())), DOMException.toString(location.getErrorCode(), "geolocation", location.getErrorInfo(), (String) null));
        }
        callback(pWebViewImpl, callbackId, str, JSUtil.ERROR, true, continuous, isDLGeo);
    }

    private void saveGeoData(AMapLocation pLoc, String coordsType) {
        if (this.isStreamApp) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put(Constant.JSONKEY.LATITUDE, pLoc.getLatitude());
            jSONObject2.put(Constant.JSONKEY.LONGITUDE, pLoc.getLongitude());
            jSONObject.put("coords", jSONObject2);
            jSONObject.put("coordsType", coordsType);
            if (this.isGeocode) {
                jSONObject.put("addresses", pLoc.getAddress());
            }
            C1955SP.setBundleData(C1955SP.getOrCreateBundle(AbsoluteConst.START_STATISTICS_DATA), AbsoluteConst.GEO_DATA, jSONObject.toString());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void callback(IWebview webview, String callId, String json, int code, boolean isJson, boolean keback, boolean isDLGeo) {
        if (isDLGeo) {
            JSUtil.execGEOCallback(webview, callId, json, code, isJson, keback);
        } else {
            Deprecated_JSUtil.execCallback(webview, callId, json, code, isJson, keback);
        }
    }
}
