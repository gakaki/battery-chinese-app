package io.dcloud.p093js.map.amap.adapter;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.amap.api.maps.AMap;
import com.amap.api.maps.CameraUpdateFactory;
import com.amap.api.maps.LocationSource;
import com.amap.api.maps.TextureMapView;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.VisibleRegion;
import com.amap.apis.utils.core.api.AMapUtilCoreApi;
import com.taobao.weex.common.Constants;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.p093js.map.amap.IFMapDispose;
import io.dcloud.p093js.map.amap.JsMapManager;
import io.dcloud.p093js.map.amap.MapJsUtil;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public class DHMapView extends TextureMapView implements IFMapDispose, AMap.OnMarkerClickListener, AMap.OnInfoWindowClickListener, AMap.OnCameraChangeListener, AMap.OnMarkerDragListener, AMap.InfoWindowAdapter, AMap.OnMapClickListener, AMap.OnMapLongClickListener, AMapLocationListener {
    static final String GET_USER_LOCATION_TEMPLATE = "{state:%s,point:%s}";
    public static final int MAPTYPE_NORMAL = 0;
    public static final int MAPTYPE_SATELLITE = 1;
    public static final int MAPTYPE_TRAFFIC = 1001;
    public static final int MAPTYPE_UNTRAFFIC = 1002;
    private static final String MAP_STATUS_CHANGE = "{ callbackType:'%s',center:{long:%f,lat:%f},northease:{long:%f,lat:%f},southwest:{long:%f,lat:%f},zoom:%f}";
    static final String PLUS_MAPS_POINT_TEMPLATE = "new plus.maps.Point(%s,%s)";
    private static final String POINT_CLICK_TEMPLATE = "{callbackType:'%s',payload:new plus.maps.Point(%f, %f)}";
    static final int SCAN_SPAN_TIME = 10000;
    private static final String T_GETBOUNDS = "{ northease:{longitude:%f,latitude:%f},southwest:{longitude:%f,latitude:%f}}";
    static int aaaaaaaaaaa;
    private String flag;
    private boolean isLoctionReduction;
    private AMap mAMap;
    public boolean mAutoPopFromStack;
    LocationSource.OnLocationChangedListener mChangedListener;
    private MapMarker mClickMapMarker;
    AMapLocationClient mGULClient;
    public AMapLocationClientOption mLocationOption;
    LocationSource mLocationSource;
    private ArrayList<String> mMapCallBackWebUuids;
    private ArrayList<MapCircleProxy> mMapCircleProxyList;
    private ArrayList<MapRoute> mMapRoutes;
    private ArrayList<MapMarker> mMarkersOverlay;
    private ArrayList<MapPolygonProxy> mPolygonProxiesList;
    private ArrayList<MapPolylineProxy> mPolylineOptionsList;
    private LinearLayout mRootView;
    AMapLocationClient mSULClient;
    public String mUUID;
    protected IWebview mWebView;
    boolean show;
    String tGetUserLocCallbackId;
    IWebview tGetUserLocWebview;

    public static boolean isRightLocation(double lat, double lng) {
        return (lat == Double.MIN_VALUE || lng == Double.MIN_VALUE) ? false : true;
    }

    @Override // io.dcloud.p093js.map.amap.IFMapDispose
    public void close() {
    }

    @Override // com.amap.api.maps.AMap.InfoWindowAdapter
    public View getInfoContents(Marker arg0) {
        return null;
    }

    public void initUserLocationOverlay() {
    }

    @Override // com.amap.api.maps.AMap.OnCameraChangeListener
    public void onCameraChange(CameraPosition arg0) {
    }

    @Override // com.amap.api.maps.AMap.OnMarkerDragListener
    public void onMarkerDrag(Marker arg0) {
    }

    @Override // com.amap.api.maps.AMap.OnMarkerDragListener
    public void onMarkerDragStart(Marker arg0) {
    }

    public DHMapView(Context pContext, IWebview pWebView, LatLng center, int zoom, int mapType, boolean traffic, boolean zoomControls, LinearLayout rootView) {
        super(pContext);
        this.mAutoPopFromStack = false;
        this.mAMap = null;
        this.mUUID = null;
        this.flag = "";
        this.show = false;
        this.mLocationOption = null;
        this.mLocationSource = new LocationSource() { // from class: io.dcloud.js.map.amap.adapter.DHMapView.3
            @Override // com.amap.api.maps.LocationSource
            public void deactivate() {
                if (DHMapView.this.mChangedListener != null) {
                    DHMapView.this.mChangedListener = null;
                }
                DHMapView dHMapView = DHMapView.this;
                dHMapView.disposeClientResource(dHMapView.mSULClient);
            }

            @Override // com.amap.api.maps.LocationSource
            public void activate(LocationSource.OnLocationChangedListener arg0) {
                try {
                    DHMapView.this.mChangedListener = arg0;
                    DHMapView.this.mSULClient = new AMapLocationClient(DHMapView.this.getContext().getApplicationContext());
                    DHMapView.this.mLocationOption = new AMapLocationClientOption();
                    DHMapView.this.mLocationOption.setNoLocReqCgiEnable(false);
                    DHMapView.this.mLocationOption.setLocationMode(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
                    DHMapView.this.mSULClient.setLocationOption(DHMapView.this.mLocationOption);
                    DHMapView.this.mSULClient.setLocationListener(new AMapLocationListener() { // from class: io.dcloud.js.map.amap.adapter.DHMapView.3.1
                        @Override // com.amap.api.location.AMapLocationListener
                        public void onLocationChanged(AMapLocation aMapLocation) {
                            if (PdrUtil.isEmpty(aMapLocation) || aMapLocation.getErrorCode() != 0) {
                                DHMapView.this.disposeClientResource(DHMapView.this.mSULClient);
                            } else if (DHMapView.this.mChangedListener != null) {
                                DHMapView.this.mChangedListener.onLocationChanged(aMapLocation);
                            }
                        }
                    });
                    DHMapView.this.mSULClient.startLocation();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        };
        this.tGetUserLocWebview = null;
        this.tGetUserLocCallbackId = null;
        this.isLoctionReduction = false;
        StringBuilder sb = new StringBuilder("我是编号：");
        int i = aaaaaaaaaaa;
        aaaaaaaaaaa = i + 1;
        sb.append(i);
        this.flag = sb.toString();
        this.mWebView = pWebView;
        this.mMapCallBackWebUuids = new ArrayList<>();
        this.mRootView = rootView;
        addMapCallBackWebUuid(pWebView.getWebviewUUID());
        onResume();
        initMap();
        if (center == null) {
            setZoom(zoom);
        } else {
            this.mAMap.moveCamera(CameraUpdateFactory.newLatLngZoom(center, zoom));
        }
        this.mAMap.setTrafficEnabled(traffic);
        this.mAMap.setMapType(mapType);
        showZoomControls(zoomControls);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        if (this.show) {
            super.dispatchDraw(canvas);
        } else {
            this.show = true;
            postDelayed(new Runnable() { // from class: io.dcloud.js.map.amap.adapter.DHMapView.1
                @Override // java.lang.Runnable
                public void run() {
                    DHMapView.this.invalidate();
                }
            }, 1L);
        }
    }

    public void initMap() {
        AMapUtilCoreApi.setCollectInfoEnable(false);
        AMap map = getMap();
        this.mAMap = map;
        map.setOnMarkerClickListener(this);
        this.mAMap.setOnInfoWindowClickListener(this);
        this.mAMap.setOnCameraChangeListener(this);
        this.mAMap.setOnMarkerDragListener(this);
        this.mAMap.setInfoWindowAdapter(this);
        this.mAMap.setOnMapClickListener(this);
        this.mAMap.setOnMapLongClickListener(this);
        String currentLocaleLanguage = LanguageUtil.getCurrentLocaleLanguage(getContext());
        if (!TextUtils.isEmpty(currentLocaleLanguage) && !currentLocaleLanguage.startsWith("zh")) {
            this.mAMap.setMapLanguage("en");
        } else {
            this.mAMap.setMapLanguage("zh_cn");
        }
        initMarkerOverlays();
        initUserLocationOverlay();
    }

    public void initMarkerOverlays() {
        Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(PlatformUtil.getResInputStream("res/point.png"));
        new BitmapDrawable(bitmapDecodeStream).setBounds(0, 0, bitmapDecodeStream.getWidth(), bitmapDecodeStream.getHeight());
        this.mMarkersOverlay = new ArrayList<>();
        this.mPolylineOptionsList = new ArrayList<>();
        this.mPolygonProxiesList = new ArrayList<>();
        this.mMapCircleProxyList = new ArrayList<>();
        this.mMapRoutes = new ArrayList<>();
    }

    @Override // io.dcloud.p093js.map.amap.IFMapDispose
    public void dispose() {
        this.mAMap.clear();
        clearMapCallBack();
    }

    public void setCenter(final MapPoint pCenter) {
        this.mAMap.animateCamera(CameraUpdateFactory.changeLatLng(pCenter.getLatLng()));
    }

    public void setZoom(int pZoom) {
        this.mAMap.moveCamera(CameraUpdateFactory.zoomTo(pZoom));
    }

    public void setCenterAndZoom(MapPoint pCenter, int pZoom) {
        this.mAMap.animateCamera(CameraUpdateFactory.newLatLngZoom(pCenter.getLatLng(), pZoom));
    }

    protected void setVisible(boolean pIsVisible) {
        if (pIsVisible) {
            this.mRootView.setVisibility(0);
            setVisibility(0);
        } else {
            this.mRootView.setVisibility(8);
            this.mRootView.post(new Runnable() { // from class: io.dcloud.js.map.amap.adapter.DHMapView.2
                @Override // java.lang.Runnable
                public void run() {
                    DHMapView.this.setVisibility(8);
                }
            });
        }
    }

    public void addOverlay(Object pOverlay) {
        if (pOverlay instanceof MapMarker) {
            MapMarker mapMarker = (MapMarker) pOverlay;
            this.mMarkersOverlay.add(mapMarker);
            mapMarker.checkPop();
            return;
        }
        if (pOverlay instanceof MapPolylineProxy) {
            this.mPolylineOptionsList.add((MapPolylineProxy) pOverlay);
            return;
        }
        if (pOverlay instanceof MapPolygonProxy) {
            this.mPolygonProxiesList.add((MapPolygonProxy) pOverlay);
        } else if (pOverlay instanceof MapRoute) {
            this.mMapRoutes.add((MapRoute) pOverlay);
        } else if (pOverlay instanceof MapCircleProxy) {
            this.mMapCircleProxyList.add((MapCircleProxy) pOverlay);
        }
    }

    public void removeOverlay(Object pOverlay) {
        if (pOverlay instanceof MapMarker) {
            MapMarker mapMarker = (MapMarker) pOverlay;
            if (!this.mMarkersOverlay.contains(mapMarker) || mapMarker.getMarker() == null) {
                return;
            }
            mapMarker.getMarker().remove();
            this.mMarkersOverlay.remove(mapMarker);
            return;
        }
        if (pOverlay instanceof MapPolylineProxy) {
            MapPolylineProxy mapPolylineProxy = (MapPolylineProxy) pOverlay;
            if (mapPolylineProxy.getPolyline() != null) {
                mapPolylineProxy.getPolyline().remove();
                this.mPolylineOptionsList.remove(mapPolylineProxy);
                return;
            }
            return;
        }
        if (pOverlay instanceof MapPolygonProxy) {
            MapPolygonProxy mapPolygonProxy = (MapPolygonProxy) pOverlay;
            if (mapPolygonProxy.getPolygon() != null) {
                mapPolygonProxy.getPolygon().remove();
                this.mPolygonProxiesList.remove(mapPolygonProxy);
                return;
            }
            return;
        }
        if (pOverlay instanceof MapRoute) {
            MapRoute mapRoute = (MapRoute) pOverlay;
            mapRoute.removeFromMap();
            this.mMapRoutes.remove(mapRoute);
        } else if (pOverlay instanceof MapCircleProxy) {
            MapCircleProxy mapCircleProxy = (MapCircleProxy) pOverlay;
            if (mapCircleProxy.getCircle() != null) {
                mapCircleProxy.getCircle().remove();
                this.mMapCircleProxyList.remove(mapCircleProxy);
            }
        }
    }

    public void clearOverlays() {
        this.mAMap.clear();
        ArrayList<MapPolygonProxy> arrayList = this.mPolygonProxiesList;
        if (arrayList != null) {
            arrayList.clear();
            this.mPolylineOptionsList.clear();
            this.mMarkersOverlay.clear();
            this.mMapRoutes.clear();
        }
        refreshDrawableState();
    }

    public void showZoomControls(boolean pDisplay) {
        this.mAMap.getUiSettings().setZoomControlsEnabled(pDisplay);
    }

    public void setMapType(int pType) {
        if (pType == 0) {
            this.mAMap.setMapType(1);
            return;
        }
        if (pType == 1) {
            this.mAMap.setMapType(2);
        } else if (pType == 1001) {
            this.mAMap.setTrafficEnabled(true);
        } else {
            if (pType != 1002) {
                return;
            }
            this.mAMap.setTrafficEnabled(false);
        }
    }

    public void showUserLocation(boolean pDisplay) {
        if (!pDisplay) {
            this.mAMap.setMyLocationEnabled(false);
            return;
        }
        this.mAMap.setLocationSource(this.mLocationSource);
        this.mAMap.setMyLocationEnabled(true);
        this.mAMap.setMyLocationType(1);
    }

    public void getUserLocation(IWebview webview, String callBackId) {
        this.tGetUserLocWebview = webview;
        this.tGetUserLocCallbackId = callBackId;
        AMapLocationClientOption aMapLocationClientOption = new AMapLocationClientOption();
        this.mLocationOption = aMapLocationClientOption;
        aMapLocationClientOption.setNoLocReqCgiEnable(false);
        this.mLocationOption.setOnceLocation(true);
        this.mLocationOption.setOnceLocationLatest(true);
        try {
            AMapLocationClient aMapLocationClient = new AMapLocationClient(getContext().getApplicationContext());
            this.mGULClient = aMapLocationClient;
            aMapLocationClient.setLocationListener(this);
            this.mGULClient.startLocation();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.amap.api.location.AMapLocationListener
    public void onLocationChanged(AMapLocation aMapLocation) {
        MapJsUtil.execCallback(this.tGetUserLocWebview, this.tGetUserLocCallbackId, PdrUtil.isEmpty(aMapLocation) ? StringUtil.format(DOMException.JSON_ERROR_INFO, 17, DOMException.toString(17, "geolocation", DOMException.MSG_GEOLOCATION_PROVIDER_ERROR, (String) null)) : String.format(GET_USER_LOCATION_TEMPLATE, Integer.valueOf(aMapLocation.getErrorCode()), String.format(Locale.ENGLISH, PLUS_MAPS_POINT_TEMPLATE, Double.valueOf(aMapLocation.getLongitude()), Double.valueOf(aMapLocation.getLatitude()))));
        disposeClientResource(this.mGULClient);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void disposeClientResource(AMapLocationClient aMapLocationClient) {
        aMapLocationClient.stopLocation();
        aMapLocationClient.onDestroy();
    }

    public void getCurrentCenter(IWebview webview, String callBackId) {
        LatLng latLng = this.mAMap.getCameraPosition().target;
        MapJsUtil.execCallback(webview, callBackId, latLng != null ? StringUtil.format(GET_USER_LOCATION_TEMPLATE, 0, String.format(Locale.ENGLISH, PLUS_MAPS_POINT_TEMPLATE, Double.valueOf(latLng.longitude), Double.valueOf(latLng.latitude))) : StringUtil.format(GET_USER_LOCATION_TEMPLATE, -1, String.format(Locale.ENGLISH, PLUS_MAPS_POINT_TEMPLATE, 0, 0)));
    }

    public void locationStop() {
        if (this.mChangedListener != null) {
            showUserLocation(false);
            this.isLoctionReduction = true;
        }
    }

    public void locationReStart() {
        if (this.isLoctionReduction) {
            showUserLocation(true);
            this.isLoctionReduction = false;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        if (this.mAutoPopFromStack) {
            return;
        }
        super.onDetachedFromWindow();
    }

    @Override // com.amap.api.maps.AMap.OnMarkerClickListener
    public boolean onMarkerClick(Marker arg0) {
        MapMarker mapMarker = getMapMarker(arg0);
        this.mClickMapMarker = mapMarker;
        if (mapMarker == null) {
            return true;
        }
        if (!TextUtils.isEmpty(mapMarker.getBubbleLabel())) {
            if (!this.mClickMapMarker.getMarker().isInfoWindowShown()) {
                this.mClickMapMarker.getMarker().showInfoWindow();
            } else {
                this.mClickMapMarker.getMarker().hideInfoWindow();
            }
        }
        MapJsUtil.execCallback(this.mClickMapMarker.getWebview(), this.mClickMapMarker.getUuid(), "{type:'markerclick'}");
        return true;
    }

    @Override // com.amap.api.maps.AMap.OnInfoWindowClickListener
    public void onInfoWindowClick(Marker arg0) {
        arg0.hideInfoWindow();
        MapMarker mapMarker = getMapMarker(arg0);
        if (mapMarker != null) {
            MapJsUtil.execCallback(mapMarker.getWebview(), mapMarker.getUuid(), "{type:'bubbleclick'}");
        }
    }

    private MapMarker getMapMarker(Marker marker) {
        ArrayList<MapMarker> arrayList = this.mMarkersOverlay;
        if (arrayList == null) {
            return null;
        }
        for (MapMarker mapMarker : arrayList) {
            if (marker.equals(mapMarker.getMarker())) {
                return mapMarker;
            }
        }
        return null;
    }

    @Override // com.amap.api.maps.AMap.OnCameraChangeListener
    public void onCameraChangeFinish(CameraPosition arg0) {
        try {
            VisibleRegion visibleRegion = this.mAMap.getProjection().getVisibleRegion();
            execCallBack(String.format(Locale.ENGLISH, MAP_STATUS_CHANGE, Constants.Event.CHANGE, Double.valueOf(arg0.target.longitude), Double.valueOf(arg0.target.latitude), Double.valueOf(visibleRegion.farRight.longitude), Double.valueOf(visibleRegion.farRight.latitude), Double.valueOf(visibleRegion.nearLeft.longitude), Double.valueOf(visibleRegion.nearLeft.latitude), Float.valueOf(arg0.zoom)));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.amap.api.maps.AMap.OnMarkerDragListener
    public void onMarkerDragEnd(Marker arg0) {
        MapMarker mapMarker = getMapMarker(arg0);
        if (mapMarker != null) {
            LatLng position = arg0.getPosition();
            MapJsUtil.execCallback(mapMarker.getWebview(), mapMarker.getUuid(), String.format(Locale.ENGLISH, "{type:'onDrag',pt:new plus.maps.Point(%f, %f)}", Double.valueOf(position.longitude), Double.valueOf(position.latitude)));
        }
    }

    @Override // com.amap.api.maps.AMap.InfoWindowAdapter
    public View getInfoWindow(Marker arg0) {
        MapMarker mapMarker = getMapMarker(arg0);
        this.mClickMapMarker = mapMarker;
        if (mapMarker == null) {
            return null;
        }
        if (!TextUtils.isEmpty(mapMarker.getLoadImageDataURL())) {
            ImageView imageView = new ImageView(getContext());
            this.mClickMapMarker.base64ToBitmap(imageView);
            return imageView;
        }
        if (!TextUtils.isEmpty(this.mClickMapMarker.getLoadImage())) {
            ImageView imageView2 = new ImageView(getContext());
            this.mClickMapMarker.loadImageBitmap(imageView2);
            return imageView2;
        }
        return new PopViewLayout(getContext(), this.mClickMapMarker.getBubbleLabel(), this.mClickMapMarker.getPopIcon());
    }

    @Override // com.amap.api.maps.AMap.OnMapClickListener
    public void onMapClick(LatLng arg0) {
        MapMarker mapMarker = this.mClickMapMarker;
        if (mapMarker != null && mapMarker.getMarker().isInfoWindowShown()) {
            this.mClickMapMarker.getMarker().hideInfoWindow();
        }
        execCallBack(String.format(Locale.ENGLISH, POINT_CLICK_TEMPLATE, Constants.Event.CLICK, Double.valueOf(arg0.longitude), Double.valueOf(arg0.latitude)));
    }

    @Override // com.amap.api.maps.AMap.OnMapLongClickListener
    public void onMapLongClick(LatLng arg0) {
        execCallBack(String.format(Locale.ENGLISH, POINT_CLICK_TEMPLATE, Constants.Event.CLICK, Double.valueOf(arg0.longitude), Double.valueOf(arg0.latitude)));
    }

    public String getBounds() {
        VisibleRegion visibleRegion = this.mAMap.getProjection().getVisibleRegion();
        return String.format(Locale.ENGLISH, T_GETBOUNDS, Double.valueOf(visibleRegion.farRight.longitude), Double.valueOf(visibleRegion.farRight.latitude), Double.valueOf(visibleRegion.nearLeft.longitude), Double.valueOf(visibleRegion.nearLeft.latitude));
    }

    public void addMapCallBackWebUuid(String uuid) {
        if (this.mMapCallBackWebUuids.contains(uuid)) {
            return;
        }
        this.mMapCallBackWebUuids.add(uuid);
    }

    public void clearMapCallBack() {
        ArrayList<String> arrayList = this.mMapCallBackWebUuids;
        if (arrayList != null) {
            arrayList.clear();
        }
    }

    private void execCallBack(String pMessage) {
        ArrayList<String> arrayList = this.mMapCallBackWebUuids;
        if (arrayList != null) {
            Iterator<String> it = arrayList.iterator();
            while (it.hasNext()) {
                IWebview iWebviewFindWebviewByUuid = JsMapManager.getJsMapManager().findWebviewByUuid(this.mWebView, it.next());
                if (iWebviewFindWebviewByUuid != null) {
                    MapJsUtil.execCallback(iWebviewFindWebviewByUuid, this.mUUID, pMessage);
                }
            }
        }
    }
}
