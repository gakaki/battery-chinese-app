package io.dcloud.feature.weex_amap.component;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.location.Location;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.maps.AMap;
import com.amap.api.maps.CameraUpdateFactory;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.UiSettings;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.CustomMapStyleOptions;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.maps.model.Poi;
import com.amap.apis.utils.core.api.AMapUtilCoreApi;
import com.hjq.permissions.Permission;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.WXImage;
import com.taobao.weex.utils.WXUtils;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.feature.uniapp.UniSDKInstance;
import io.dcloud.feature.uniapp.annotation.UniJSMethod;
import io.dcloud.feature.uniapp.bridge.UniJSCallback;
import io.dcloud.feature.uniapp.dom.UniCSSConstants;
import io.dcloud.feature.uniapp.layout.UniContentBoxMeasurement;
import io.dcloud.feature.uniapp.p055ui.action.AbsComponentData;
import io.dcloud.feature.uniapp.p055ui.component.AbsVContainer;
import io.dcloud.feature.uniapp.p055ui.component.UniComponentProp;
import io.dcloud.feature.uniapp.p055ui.component.UniVContainer;
import io.dcloud.feature.uniapp.utils.UniLogUtils;
import io.dcloud.feature.uniapp.utils.UniViewUtils;
import io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback;
import io.dcloud.feature.weex.adapter.FrescoLoadUtil;
import io.dcloud.feature.weex.adapter.IWeexMap;
import io.dcloud.feature.weex.extend.DCCoverViewComponent;
import io.dcloud.feature.weex.extend.IDCCoverViewUpdate;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapInterface;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import io.dcloud.feature.weex_amap.adapter.circle.CircleMgr;
import io.dcloud.feature.weex_amap.adapter.cluster.Cluster;
import io.dcloud.feature.weex_amap.adapter.cluster.OnClusterClickListener;
import io.dcloud.feature.weex_amap.adapter.cluster.OnClusterCreateListener;
import io.dcloud.feature.weex_amap.adapter.control.ControlMgr;
import io.dcloud.feature.weex_amap.adapter.ground.GroundMgr;
import io.dcloud.feature.weex_amap.adapter.marker.MarkerMgr;
import io.dcloud.feature.weex_amap.adapter.marker.WXMarker;
import io.dcloud.feature.weex_amap.adapter.polygon.PolygonMgr;
import io.dcloud.feature.weex_amap.adapter.polyline.PolylineMgr;
import io.dcloud.feature.weex_amap.p056ui.MapLayout;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes2.dex */
public class WXAMapViewComponent extends UniVContainer<FrameLayout> implements IWeexMap, MapInterface, IDCCoverViewUpdate {
    private static final int REQUEST_CODE_MAPVIEW = 11224;
    private static final String TAG = "WXAMapViewComponent";
    private static String[] permissions = {Permission.ACCESS_FINE_LOCATION, Permission.ACCESS_COARSE_LOCATION};
    private String defBackgroundColor;
    private boolean isBuilding3D;
    private boolean isChangeStart;
    private boolean isCompassEnable;
    private boolean isEnableIndoorMap;
    private boolean isEnablePoi;
    private boolean isEnableSatellite;
    private boolean isEnableTraffic;
    private AtomicBoolean isInited;
    private AtomicBoolean isMapLoaded;
    private boolean isMyLocationEnable;
    private boolean isOverLookingEnable;
    private boolean isRotateEnable;
    private boolean isScrollEnable;
    boolean isSetUpdate;
    private boolean isShowAnimationEnd;
    private boolean isShowScale;
    private boolean isZoomEnable;
    private AMap mAMap;
    private Activity mActivity;
    String mCameraType;
    private CircleMgr mCircleMgr;
    private ControlMgr mControlMgr;
    private float mDefHeight;
    private float mDefWidth;
    boolean mDragged;
    private GroundMgr mGroundMgr;
    private long mLoadTime;
    private AMapLocationClient mLocationClient;
    private AMapLocationClientOption mLocationOption;
    private Point mMapCenterPoint;
    private FrameLayout mMapContainer;
    private WXMapView mMapView;
    private MarkerMgr mMarkerMgr;
    private Location mMyLocation;
    AMap.OnMyLocationChangeListener mMyLocationCallBack;
    private PolygonMgr mPolygonMgr;
    private PolylineMgr mPolylineMgr;
    private UiSettings mUiSettings;
    private float mZoomLevel;
    private MyLocationStyle myLocationStyle;
    private Queue<MapOperationTask> paddingTasks;

    interface MapOperationTask {
        void execute(WXMapView mapView);
    }

    @UniJSMethod
    public void addCustomLayer(final String styleId, final UniJSCallback callback) {
    }

    @UniJSMethod
    public void removeCustomLayer(JSONObject op, final UniJSCallback callback) {
    }

    public WXAMapViewComponent(UniSDKInstance instance, AbsVContainer parent, AbsComponentData basicComponentData) {
        super(instance, parent, basicComponentData);
        this.isZoomEnable = true;
        this.isBuilding3D = true;
        this.isCompassEnable = false;
        this.isScrollEnable = true;
        this.isRotateEnable = false;
        this.isMyLocationEnable = false;
        this.isOverLookingEnable = false;
        this.isEnableSatellite = false;
        this.isEnableTraffic = false;
        this.isShowScale = false;
        this.isEnablePoi = true;
        this.isEnableIndoorMap = false;
        this.mZoomLevel = 16.0f;
        this.isMapLoaded = new AtomicBoolean(false);
        this.isInited = new AtomicBoolean(false);
        this.paddingTasks = new LinkedList();
        this.defBackgroundColor = "#f1f1f1";
        this.mLoadTime = 0L;
        this.isChangeStart = false;
        this.mDragged = false;
        this.mCameraType = "drag";
        this.isSetUpdate = false;
        this.mDefHeight = 0.0f;
        this.mDefWidth = 0.0f;
        this.isShowAnimationEnd = false;
        this.mLoadTime = System.currentTimeMillis();
        this.mDefHeight = UniViewUtils.getRealPxByWidth(150.0f, getInstance().getInstanceViewPortWidthWithFloat());
        this.mDefWidth = UniViewUtils.getRealPxByWidth(300.0f, getInstance().getInstanceViewPortWidthWithFloat());
        if (!basicComponentData.getStyles().containsKey("backgroundColor")) {
            basicComponentData.getStyles().put("backgroundColor", (Object) this.defBackgroundColor);
        }
        if (!basicComponentData.getStyles().containsKey(Constants.Name.FLEX)) {
            setContentBoxMeasurement(new UniContentBoxMeasurement() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.1
                @Override // com.taobao.weex.layout.ContentBoxMeasurement
                public void layoutAfter(float computedWidth, float computedHeight) {
                }

                @Override // com.taobao.weex.layout.ContentBoxMeasurement
                public void layoutBefore() {
                }

                @Override // com.taobao.weex.layout.ContentBoxMeasurement
                public void measureInternal(float width, float height, int widthMeasureMode, int heightMeasureMode) {
                    if (UniCSSConstants.isUndefined(height)) {
                        height = WXAMapViewComponent.this.mDefHeight;
                    }
                    this.mMeasureHeight = height;
                }
            });
        }
        getInstance().addFrameViewEventListener(new WXSDKInstance.FrameViewEventListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.2
            @Override // com.taobao.weex.WXSDKInstance.FrameViewEventListener
            public void onShowAnimationEnd() {
                WXAMapViewComponent.this.isShowAnimationEnd = true;
                if (WXAMapViewComponent.this.mMapView != null) {
                    WXAMapViewComponent.this.mMapView.setVisibility(0);
                    UniLogUtils.m5038e(WXAMapViewComponent.TAG, "Map VISIBLE");
                }
                WXAMapViewComponent.this.getInstance().removeFrameViewEventListener(this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.taobao.weex.p024ui.component.WXComponent
    public FrameLayout initComponentHostView(Context context) {
        AppRuntime.checkPrivacyComplianceAndPrompt(context, "nvue-map");
        this.mMapContainer = new MapLayout(context);
        if (context instanceof Activity) {
            this.mActivity = (Activity) context;
        }
        createMap();
        return this.mMapContainer;
    }

    private void createMap() {
        FrameLayout frameLayout = this.mMapContainer;
        if (frameLayout != null) {
            int i = frameLayout.getChildCount() > 0 ? 0 : -1;
            try {
                MapsInitializer.initialize(getContext());
                AMapUtilCoreApi.setCollectInfoEnable(false);
                boolean z = !AppRuntime.hasPrivacyForNotShown(getContext());
                PlatformUtil.invokeMethod("com.amap.api.maps.MapsInitializer", "updatePrivacyShow", null, new Class[]{Context.class, Boolean.TYPE, Boolean.TYPE}, new Object[]{getContext(), true, Boolean.valueOf(z)});
                PlatformUtil.invokeMethod("com.amap.api.maps.MapsInitializer", "updatePrivacyAgree", null, new Class[]{Context.class, Boolean.TYPE}, new Object[]{getContext(), Boolean.valueOf(z)});
                this.mMapView = new WXMapView(getContext(), getInstance());
                if (this.mMarkerMgr == null) {
                    this.mMarkerMgr = new MarkerMgr(getInstance(), this.mMapView);
                }
                this.mMapContainer.addView(this.mMapView, i, new FrameLayout.LayoutParams(-1, -1));
                this.mMapView.onCreate(null);
                this.mMapView.setVisibility(4);
                UniLogUtils.m5038e(TAG, "Create MapView " + this.mMapView.toString());
                initMap();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.taobao.weex.p024ui.component.WXComponent
    public void setHostLayoutParams(FrameLayout host, int width, int height, int left, int right, int top, int bottom) {
        super.setHostLayoutParams(host, width, height, left, right, top, bottom);
        if (this.isMapLoaded.get() || this.isInited.get()) {
            return;
        }
        this.isInited.set(true);
        this.mMapContainer.postDelayed(new Runnable() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.3
            @Override // java.lang.Runnable
            public void run() {
                if (WXAMapViewComponent.this.getInstance() != null) {
                    if (WXAMapViewComponent.this.isShowAnimationEnd || WXAMapViewComponent.this.getInstance().isFrameViewShow()) {
                        WXAMapViewComponent.this.mMapView.setVisibility(0);
                    }
                }
            }
        }, 0L);
    }

    @Override // io.dcloud.feature.weex_amap.adapter.MapInterface
    public void initMap() {
        this.isMapLoaded.set(false);
        if (this.mAMap == null) {
            this.mMapCenterPoint = new Point();
            AMap map = this.mMapView.getMap();
            this.mAMap = map;
            map.setMinZoomLevel(3.0f);
            this.mAMap.setMaxZoomLevel(20.0f);
            String currentLocaleLanguage = LanguageUtil.getCurrentLocaleLanguage(getContext());
            if (!TextUtils.isEmpty(currentLocaleLanguage) && !currentLocaleLanguage.startsWith("zh")) {
                this.mAMap.setMapLanguage("en");
            } else {
                this.mAMap.setMapLanguage("zh_cn");
            }
            setCenter(getAttrs().get(Constant.JSONKEY.LATITUDE), getAttrs().get(Constant.JSONKEY.LONGITUDE));
            this.mAMap.setOnMapLoadedListener(new AMap.OnMapLoadedListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.4
                @Override // com.amap.api.maps.AMap.OnMapLoadedListener
                public void onMapLoaded() {
                    UniLogUtils.m5038e(WXAMapViewComponent.TAG, "Map loaded");
                    WXAMapViewComponent.this.isMapLoaded.set(true);
                    WXAMapViewComponent.this.mMapView.postDelayed(new Runnable() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.4.1
                        @Override // java.lang.Runnable
                        public void run() {
                            WXAMapViewComponent.this.execPaddingTasks();
                        }
                    }, 16L);
                    WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.UPDATED, null);
                }
            });
            this.mAMap.setOnMapClickListener(new AMap.OnMapClickListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.5
                @Override // com.amap.api.maps.AMap.OnMapClickListener
                public void onMapClick(LatLng latLng) {
                    WXAMapViewComponent.this.mMarkerMgr.hideMarkerCallout();
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put(Constant.JSONKEY.LONGITUDE, (Object) Double.valueOf(latLng.longitude));
                    jSONObject.put(Constant.JSONKEY.LATITUDE, (Object) Double.valueOf(latLng.latitude));
                    WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BINDTAP, jSONObject);
                }
            });
            this.mAMap.setOnMarkerClickListener(new AMap.OnMarkerClickListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.6
                @Override // com.amap.api.maps.AMap.OnMarkerClickListener
                public boolean onMarkerClick(Marker m) {
                    if (m == null) {
                        return false;
                    }
                    if (WXAMapViewComponent.this.mMapView != null && WXAMapViewComponent.this.mMapView.onMarkerClick(m)) {
                        return true;
                    }
                    JSONObject jSONObject = new JSONObject();
                    WXMarker wXMarker = WXAMapViewComponent.this.mMarkerMgr.getWXMarker(m);
                    if (wXMarker == null) {
                        WXMarker calloutToWXMarker = WXAMapViewComponent.this.mMarkerMgr.getCalloutToWXMarker(m);
                        if (calloutToWXMarker == null) {
                            WXMarker labelToWXMarker = WXAMapViewComponent.this.mMarkerMgr.getLabelToWXMarker(m);
                            if (labelToWXMarker == null) {
                                if (labelToWXMarker != null || !WXAMapViewComponent.this.equalsMyLocationMarker(m.getPosition())) {
                                    return false;
                                }
                                JSONObject jSONObject2 = new JSONObject();
                                jSONObject2.put(Constant.JSONKEY.LONGITUDE, (Object) Double.valueOf(m.getPosition().longitude));
                                jSONObject2.put(Constant.JSONKEY.LATITUDE, (Object) Double.valueOf(m.getPosition().latitude));
                                WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BIND_ANCHOR_POINT_TAP, jSONObject2);
                                return true;
                            }
                            jSONObject.put("markerId", MapResourceUtils.getId(labelToWXMarker.getId()));
                            WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BIND_LABEL_TAP, jSONObject);
                            return true;
                        }
                        jSONObject.put("markerId", MapResourceUtils.getId(calloutToWXMarker.getId()));
                        WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BIND_CALLOUT_TAP, jSONObject);
                        return true;
                    }
                    wXMarker.setToTop();
                    jSONObject.put("markerId", MapResourceUtils.getId(wXMarker.getId()));
                    if (wXMarker.getCallout() != null) {
                        WXAMapViewComponent.this.mMarkerMgr.hideMarkerCallout();
                        if (!wXMarker.getCallout().isAlwaysDisPlay()) {
                            if (wXMarker.isCalloutShown()) {
                                wXMarker.hideCallout();
                            } else {
                                wXMarker.showCallout();
                            }
                        }
                    } else if (m.isInfoWindowShown()) {
                        m.hideInfoWindow();
                    } else {
                        m.showInfoWindow();
                    }
                    WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BIND_MARKER_TAP, jSONObject);
                    return true;
                }
            });
            this.mAMap.setOnCameraChangeListener(new AMap.OnCameraChangeListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.7
                @Override // com.amap.api.maps.AMap.OnCameraChangeListener
                public void onCameraChange(CameraPosition cameraPosition) {
                    if (WXAMapViewComponent.this.mMapView != null) {
                        WXAMapViewComponent.this.mMapView.onCameraChange(cameraPosition);
                    }
                    WXAMapViewComponent.this.mMapCenterPoint.update(cameraPosition.target.latitude, cameraPosition.target.longitude);
                    if (WXAMapViewComponent.this.isChangeStart || !WXAMapViewComponent.this.isMapLoaded.get()) {
                        return;
                    }
                    if (WXAMapViewComponent.this.mDragged) {
                        WXAMapViewComponent.this.mCameraType = Constant.Name.GESTURE;
                    } else {
                        WXAMapViewComponent.this.mCameraType = "update";
                    }
                    WXAMapViewComponent.this.mZoomLevel = cameraPosition.zoom;
                    WXAMapViewComponent.this.isChangeStart = true;
                    WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BINDREGION_CHANGE, "begin");
                }

                @Override // com.amap.api.maps.AMap.OnCameraChangeListener
                public void onCameraChangeFinish(CameraPosition cameraPosition) {
                    if (WXAMapViewComponent.this.isChangeStart && WXAMapViewComponent.this.isMapLoaded.get()) {
                        if (WXAMapViewComponent.this.mMapView != null) {
                            WXAMapViewComponent.this.mMapView.onCameraChangeFinish(cameraPosition);
                        }
                        WXAMapViewComponent.this.isChangeStart = false;
                        if (WXAMapViewComponent.this.isSetUpdate) {
                            WXAMapViewComponent.this.mCameraType = "update";
                        } else if (cameraPosition.zoom != WXAMapViewComponent.this.mZoomLevel) {
                            WXAMapViewComponent.this.mCameraType = "scale";
                        } else {
                            WXAMapViewComponent.this.mCameraType = "drag";
                        }
                        WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BINDREGION_CHANGE, "end");
                    }
                    WXAMapViewComponent.this.isSetUpdate = false;
                }
            });
            this.mAMap.setOnMapTouchListener(new AMap.OnMapTouchListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.8
                @Override // com.amap.api.maps.AMap.OnMapTouchListener
                public void onTouch(MotionEvent motionEvent) {
                    int action = motionEvent.getAction();
                    if (action == 1) {
                        if (WXAMapViewComponent.this.mDragged) {
                            WXAMapViewComponent.this.getInstance().fireEvent(WXAMapViewComponent.this.getRef(), Constant.EVENT.DRAG_CHANGE);
                        }
                        WXAMapViewComponent.this.mDragged = false;
                    } else {
                        if (action != 2) {
                            return;
                        }
                        WXAMapViewComponent.this.mDragged = true;
                        WXAMapViewComponent.this.isSetUpdate = false;
                    }
                }
            });
            this.mAMap.setOnPOIClickListener(new AMap.OnPOIClickListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.9
                @Override // com.amap.api.maps.AMap.OnPOIClickListener
                public void onPOIClick(Poi poi) {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("name", (Object) poi.getName());
                    jSONObject.put(Constant.JSONKEY.LONGITUDE, (Object) Double.valueOf(poi.getCoordinate().longitude));
                    jSONObject.put(Constant.JSONKEY.LATITUDE, (Object) Double.valueOf(poi.getCoordinate().latitude));
                    WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BIND_POI_TAP, jSONObject);
                }
            });
            setUpMap();
        }
    }

    private void setUpMap() {
        this.mAMap.showBuildings(this.isBuilding3D);
        this.mAMap.moveCamera(CameraUpdateFactory.zoomTo(this.mZoomLevel));
        UiSettings uiSettings = this.mAMap.getUiSettings();
        this.mUiSettings = uiSettings;
        uiSettings.setZoomGesturesEnabled(this.isZoomEnable);
        this.mUiSettings.setCompassEnabled(this.isCompassEnable);
        this.mUiSettings.setRotateGesturesEnabled(this.isRotateEnable);
        this.mUiSettings.setScrollGesturesEnabled(this.isScrollEnable);
        this.mUiSettings.setZoomControlsEnabled(false);
        this.mUiSettings.setTiltGesturesEnabled(this.isOverLookingEnable);
    }

    @Override // com.taobao.weex.p024ui.component.WXComponent
    public void updateAttrs(Map<String, Object> attrs) {
        super.updateAttrs(attrs);
        if (attrs.containsKey(Constant.JSONKEY.LONGITUDE) || attrs.containsKey(Constant.JSONKEY.LATITUDE)) {
            updateCenter(getAttrs().get(Constant.JSONKEY.LATITUDE), getAttrs().get(Constant.JSONKEY.LONGITUDE));
        }
    }

    public void updateCenter(final Object latitude, final Object longitude) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.10
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isSetUpdate = true;
                WXAMapViewComponent.this.setCenter(latitude, longitude);
            }
        });
    }

    @Override // io.dcloud.feature.weex_amap.adapter.MapInterface
    public void setCenter(Object latitude, Object longitude) {
        LatLng latLngCrateLatLng = MapResourceUtils.crateLatLng(latitude, longitude);
        if (latLngCrateLatLng == null) {
            return;
        }
        this.mMapCenterPoint.update(latLngCrateLatLng.latitude, latLngCrateLatLng.longitude);
        this.mAMap.moveCamera(CameraUpdateFactory.changeLatLng(latLngCrateLatLng));
    }

    @UniComponentProp(name = "scale")
    public void setScale(final float level) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.11
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.mZoomLevel = level;
                WXAMapViewComponent.this.isSetUpdate = true;
                WXAMapViewComponent.this.mAMap.moveCamera(CameraUpdateFactory.zoomTo(level));
                WXAMapViewComponent.this.mMarkerMgr.refreshCalloutVisible();
            }
        });
    }

    @UniComponentProp(name = Constant.Name.SHOW_COMPASS)
    public void setCompass(final boolean compass) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.12
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isCompassEnable = compass;
                WXAMapViewComponent.this.mUiSettings.setCompassEnabled(compass);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_SATELLITE)
    public void setEnableSatellite(final boolean is) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.13
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isEnableSatellite = is;
                if (WXAMapViewComponent.this.isEnableSatellite) {
                    AMap aMap = WXAMapViewComponent.this.mAMap;
                    AMap unused = WXAMapViewComponent.this.mAMap;
                    aMap.setMapType(2);
                    return;
                }
                WXAMapViewComponent.this.mAMap.setMapType(1);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_TRAFFIC)
    public void setEnableTraffic(final boolean is) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.14
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isEnableTraffic = is;
                WXAMapViewComponent.this.mAMap.setTrafficEnabled(WXAMapViewComponent.this.isEnableTraffic);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.SHOW_SCALE)
    public void showScale(final boolean is) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.15
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isShowScale = is;
                WXAMapViewComponent.this.mUiSettings.setScaleControlsEnabled(WXAMapViewComponent.this.isShowScale);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_ZOOM)
    public void setZoomEnable(final boolean zoomEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.16
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isZoomEnable = zoomEnable;
                WXAMapViewComponent.this.mUiSettings.setZoomGesturesEnabled(zoomEnable);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_SCROLL)
    public void setScrollEnable(final boolean scrollEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.17
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isScrollEnable = scrollEnable;
                WXAMapViewComponent.this.mUiSettings.setScrollGesturesEnabled(scrollEnable);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_ROTATE)
    public void setRotateEnable(final boolean rotateEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.18
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isRotateEnable = rotateEnable;
                WXAMapViewComponent.this.mUiSettings.setRotateGesturesEnabled(rotateEnable);
            }
        });
    }

    @UniComponentProp(name = "rotate")
    public void setRotate(final float rotate) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.19
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isSetUpdate = true;
                WXAMapViewComponent.this.mAMap.moveCamera(CameraUpdateFactory.changeBearing(rotate));
            }
        });
    }

    @UniComponentProp(name = Constant.Name.SKEW)
    public void setSkew(final float skew) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.20
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isSetUpdate = true;
                WXAMapViewComponent.this.mAMap.moveCamera(CameraUpdateFactory.changeTilt(skew));
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_OVERLOOKING)
    public void setOverLookingEnable(final boolean isEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.21
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isOverLookingEnable = isEnable;
                WXAMapViewComponent.this.mUiSettings.setTiltGesturesEnabled(isEnable);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_POI)
    public void setEnablePoi(final boolean isEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.22
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isEnablePoi = isEnable;
                mapView.getMap().showMapText(isEnable);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_BUILDING)
    public void setEnableBuilding(final boolean isEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.23
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isBuilding3D = isEnable;
                mapView.getMap().showBuildings(isEnable);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.ENABLE_INDOOR_MAP)
    public void setEnableIndoorMap(final boolean isEnable) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.24
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                WXAMapViewComponent.this.isEnableIndoorMap = isEnable;
                mapView.getMap().showIndoorMap(isEnable);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.KEYS)
    public void setApiKey(String keys) throws Exception {
        String string = JSON.parseObject(keys).getString(WXEnvironment.f4644OS);
        if (TextUtils.isEmpty(string)) {
            return;
        }
        MapsInitializer.setApiKey(string);
        AMapLocationClient.setApiKey(string);
        UniLogUtils.m5034d(TAG, "Set API key success");
    }

    @UniComponentProp(name = Constant.Name.MARKERS)
    public void setMarkers(final JSONArray markers) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.25
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mMarkerMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mMarkerMgr = new MarkerMgr(wXAMapViewComponent.getInstance(), WXAMapViewComponent.this.mMapView);
                }
                try {
                    WXAMapViewComponent.this.mMarkerMgr.setMarkers(markers, true);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    @UniComponentProp(name = Constant.Name.POLYLINE)
    public void setPolyline(final JSONArray polylines) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.26
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mPolylineMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mPolylineMgr = new PolylineMgr(wXAMapViewComponent.getInstance(), WXAMapViewComponent.this.mMapView);
                }
                WXAMapViewComponent.this.mPolylineMgr.setPolyline(polylines);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.POLYGONS)
    public void setPolygon(final JSONArray polygons) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.27
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mPolygonMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mPolygonMgr = new PolygonMgr(wXAMapViewComponent.getInstance(), WXAMapViewComponent.this.mMapView);
                }
                WXAMapViewComponent.this.mPolygonMgr.setPolygon(polygons);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.CIRCLES)
    public void setCircles(final JSONArray circles) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.28
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mCircleMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mCircleMgr = new CircleMgr(wXAMapViewComponent.getInstance(), WXAMapViewComponent.this.mMapView);
                }
                WXAMapViewComponent.this.mCircleMgr.setCircles(circles);
            }
        });
    }

    @UniComponentProp(name = "controls")
    public void setcontrols(final JSONArray controls) throws Exception {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.29
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mControlMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mControlMgr = new ControlMgr(wXAMapViewComponent.getInstance(), WXAMapViewComponent.this.getRef(), WXAMapViewComponent.this.mMapView, WXAMapViewComponent.this.mMapContainer);
                }
                WXAMapViewComponent.this.mControlMgr.setControls(controls);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.SETTING)
    public void setSetting(final JSONObject setting) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.30
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Failed to find 'out' block for switch in B:8:0x0038. Please report as an issue. */
            /* JADX WARN: Removed duplicated region for block: B:52:0x00b8  */
            /* JADX WARN: Removed duplicated region for block: B:54:0x00bc  */
            /* JADX WARN: Removed duplicated region for block: B:55:0x00be A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:56:0x00cb A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:57:0x00d8 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:58:0x00e5 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:59:0x00f2 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:60:0x00ff A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:61:0x010b A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:62:0x0117 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:63:0x0123 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:64:0x0131 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:65:0x013d A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:66:0x0149 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:67:0x0155 A[Catch: Exception -> 0x016f, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /* JADX WARN: Removed duplicated region for block: B:68:0x0161 A[Catch: Exception -> 0x016f, TRY_LEAVE, TryCatch #0 {Exception -> 0x016f, blocks: (B:10:0x003d, B:53:0x00b9, B:55:0x00be, B:56:0x00cb, B:57:0x00d8, B:58:0x00e5, B:59:0x00f2, B:60:0x00ff, B:61:0x010b, B:62:0x0117, B:63:0x0123, B:64:0x0131, B:65:0x013d, B:66:0x0149, B:67:0x0155, B:68:0x0161, B:13:0x0046, B:16:0x0050, B:19:0x005a, B:22:0x0062, B:25:0x006b, B:28:0x0074, B:31:0x007c, B:34:0x0086, B:37:0x008e, B:40:0x0096, B:43:0x009f, B:46:0x00a7, B:49:0x00b0), top: B:76:0x003d }] */
            /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
                java.lang.UnsupportedOperationException
                	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1095)
                	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:390)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:70)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:23)
                	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:370)
                	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:85)
                	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:33)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:70)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
                	at java.base/java.util.Collections$UnmodifiableCollection.forEach(Collections.java:1120)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.lambda$traverseInternal$0(DepthRegionTraversal.java:68)
                	at java.base/java.util.ArrayList.forEach(ArrayList.java:1612)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:68)
                	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:19)
                	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:23)
                	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
                */
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public void execute(io.dcloud.feature.weex_amap.adapter.WXMapView r18) {
                /*
                    Method dump skipped, instruction units count: 468
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.C241430.execute(io.dcloud.feature.weex_amap.adapter.WXMapView):void");
            }
        });
    }

    @UniComponentProp(name = Constant.Name.MIN_SCALE)
    public void setMinScale(final String scale) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.31
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                int i = WXUtils.getInt(scale);
                if (i < 3 || i >= 20) {
                    return;
                }
                mapView.getMap().setMinZoomLevel(i);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.MAX_SCALE)
    public void setMaxScale(final String scale) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.32
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                int i = WXUtils.getInt(scale);
                if (i <= 3 || i > 20) {
                    return;
                }
                mapView.getMap().setMaxZoomLevel(i);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.LAYER_STYLE)
    public void setLayerStyle(final String styleId) {
        if (PdrUtil.isEmpty(styleId)) {
            return;
        }
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.33
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                CustomMapStyleOptions customMapStyleOptions = new CustomMapStyleOptions();
                customMapStyleOptions.setEnable(true);
                customMapStyleOptions.setStyleId(styleId);
                mapView.getMap().setCustomMapStyle(customMapStyleOptions);
            }
        });
    }

    @UniComponentProp(name = Constant.Name.SHOW_LOCATION)
    public void showMyLocation(final boolean isShow) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.34
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (isShow) {
                    if (WXAMapViewComponent.this.mMyLocationCallBack == null && WXAMapViewComponent.this.requestPermissions()) {
                        WXAMapViewComponent.this.mMyLocationCallBack = new AMap.OnMyLocationChangeListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.34.1
                            @Override // com.amap.api.maps.AMap.OnMyLocationChangeListener
                            public void onMyLocationChange(Location location) {
                                if (WXAMapViewComponent.this.equalsLocation(WXAMapViewComponent.this.mMyLocation, location)) {
                                    return;
                                }
                                WXAMapViewComponent.this.mMyLocation = location;
                                WXAMapViewComponent.this.fireEventMapEvent(Constant.EVENT.BIND_USER_LOCATION_CHANGE, location);
                            }
                        };
                        mapView.getMap().setMyLocationEnabled(true);
                        mapView.getMap().setOnMyLocationChangeListener(WXAMapViewComponent.this.mMyLocationCallBack);
                        if (WXAMapViewComponent.this.myLocationStyle == null) {
                            WXAMapViewComponent.this.myLocationStyle = new MyLocationStyle();
                        }
                        mapView.getMap().setMyLocationStyle(WXAMapViewComponent.this.myLocationStyle.myLocationType(5));
                        return;
                    }
                    return;
                }
                mapView.getMap().setMyLocationEnabled(false);
                mapView.getMap().setOnMyLocationChangeListener(null);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean equalsLocation(Location a, Location b) {
        return a != null && b != null && a.getLatitude() == b.getLatitude() && a.getLongitude() == b.getLongitude() && a.getBearing() == b.getBearing();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean equalsMyLocationMarker(LatLng a) {
        AMap aMap;
        if (a != null && (aMap = this.mAMap) != null && aMap.isMyLocationEnabled()) {
            Location myLocation = this.mAMap.getMyLocation();
            if (a.latitude == myLocation.getLatitude() && a.longitude == myLocation.getLongitude()) {
                return true;
            }
        }
        return false;
    }

    @UniComponentProp(name = Constant.Name.INCLUDE_POINTS)
    public void setincludePoints(final JSONArray points) throws Exception {
        setincludePoints(points, 0);
    }

    public void setincludePoints(final JSONArray points, final int padding) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.35
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                ArrayList<LatLng> arrayListCrateLatLngs = MapResourceUtils.crateLatLngs(points);
                if (arrayListCrateLatLngs.size() > 0) {
                    LatLngBounds.Builder builder = new LatLngBounds.Builder();
                    Iterator<LatLng> it = arrayListCrateLatLngs.iterator();
                    while (it.hasNext()) {
                        builder.include(it.next());
                    }
                    mapView.getMap().animateCamera(CameraUpdateFactory.newLatLngBounds(builder.build(), padding));
                }
                WXAMapViewComponent.this.isSetUpdate = true;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fireEventMapEvent(String event, Object data) {
        Map<String, Object> map;
        map = new HashMap<>();
        event.hashCode();
        switch (event) {
            case "labeltap":
                if (containsEvent(Constant.EVENT.BIND_LABEL_TAP)) {
                    if (data != null) {
                        map.put("detail", data);
                    }
                    fireEvent(Constant.EVENT.BIND_LABEL_TAP, map);
                    break;
                }
                break;
            case "callouttap":
                if (data != null) {
                    map.put("detail", data);
                }
                fireEvent(Constant.EVENT.BIND_CALLOUT_TAP, map);
                break;
            case "anchorpointtap":
                if (containsEvent(Constant.EVENT.BIND_ANCHOR_POINT_TAP) && data != null) {
                    map.put("detail", data);
                    fireEvent(Constant.EVENT.BIND_ANCHOR_POINT_TAP, map);
                    break;
                }
                break;
            case "regionchange":
                if (containsEvent(Constant.EVENT.BINDREGION_CHANGE)) {
                    String str = (String) data;
                    map.put("type", data);
                    map.put("causedBy", this.mCameraType);
                    if (str.equals("end")) {
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("rotate", (Object) Float.valueOf(this.mAMap.getCameraPosition().bearing));
                        jSONObject.put(Constant.Name.SKEW, (Object) Float.valueOf(this.mAMap.getCameraPosition().tilt));
                        map.put("detail", jSONObject);
                    }
                    fireEvent(Constant.EVENT.BINDREGION_CHANGE, map);
                    break;
                }
                break;
            case "poitap":
                if (containsEvent(Constant.EVENT.BIND_POI_TAP)) {
                    map.put("detail", data);
                    fireEvent(Constant.EVENT.BIND_POI_TAP, map);
                    break;
                }
                break;
            case "markertap":
                if (data != null) {
                    map.put("detail", data);
                }
                fireEvent(Constant.EVENT.BIND_MARKER_TAP, map);
                break;
            case "updated":
                if (containsEvent(Constant.EVENT.UPDATED)) {
                    map.put("timeStamp", Long.valueOf(System.currentTimeMillis() - this.mLoadTime));
                    map.put("type", Constant.EVENT.UPDATED);
                    fireEvent(Constant.EVENT.UPDATED, map);
                    break;
                }
                break;
            case "tap":
                if (containsEvent(Constant.EVENT.BINDTAP)) {
                    if (data != null) {
                        map.put("detail", data);
                    }
                    map.put("type", Constant.EVENT.BINDTAP);
                    fireEvent(Constant.EVENT.BINDTAP, map);
                    break;
                }
                break;
            case "userlocationchange":
                if (containsEvent(Constant.EVENT.BIND_USER_LOCATION_CHANGE) && data != null && (data instanceof Location)) {
                    Location location = (Location) data;
                    map.put(Constant.JSONKEY.LATITUDE, Double.valueOf(location.getLatitude()));
                    map.put(Constant.JSONKEY.LONGITUDE, Double.valueOf(location.getLongitude()));
                    fireEvent(Constant.EVENT.BIND_USER_LOCATION_CHANGE, map);
                    break;
                }
                break;
        }
    }

    @UniJSMethod
    public void getCenterLocation(UniJSCallback callback) {
        HashMap map = new HashMap();
        if (this.isMapLoaded.get()) {
            map.put("type", WXImage.SUCCEED);
            map.put(Constant.JSONKEY.LATITUDE, Double.valueOf(this.mMapCenterPoint.latitude));
            map.put(Constant.JSONKEY.LONGITUDE, Double.valueOf(this.mMapCenterPoint.longitude));
        } else {
            map.put("type", Constants.Event.FAIL);
        }
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod
    public void getRegion(UniJSCallback callback) {
        HashMap map = new HashMap();
        if (this.isMapLoaded.get()) {
            LatLngBounds latLngBounds = this.mAMap.getProjection().getVisibleRegion().latLngBounds;
            map.put("type", WXImage.SUCCEED);
            map.put("northeast", latLngBounds.northeast);
            map.put("southwest", latLngBounds.southwest);
        } else {
            map.put("type", Constants.Event.FAIL);
        }
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod
    public void getScale(UniJSCallback callback) {
        HashMap map = new HashMap();
        if (this.isMapLoaded.get()) {
            map.put("type", WXImage.SUCCEED);
            map.put("scale", Float.valueOf(this.mAMap.getCameraPosition().zoom));
        } else {
            map.put("type", Constants.Event.FAIL);
        }
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod
    public void getRotate(UniJSCallback callback) {
        HashMap map = new HashMap();
        if (this.isMapLoaded.get()) {
            map.put("type", WXImage.SUCCEED);
            map.put("rotate", Float.valueOf(this.mAMap.getCameraPosition().bearing));
        } else {
            map.put("type", Constants.Event.FAIL);
        }
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod
    public void getSkew(UniJSCallback callback) {
        HashMap map = new HashMap();
        if (this.isMapLoaded.get()) {
            map.put("type", WXImage.SUCCEED);
            map.put(Constant.Name.SKEW, Float.valueOf(this.mAMap.getCameraPosition().tilt));
        } else {
            map.put("type", Constants.Event.FAIL);
        }
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod
    public void includePoints(JSONObject data, final UniJSCallback callback) throws Exception {
        HashMap map = new HashMap();
        if (this.isMapLoaded.get() && data != null) {
            JSONArray jSONArray = data.getJSONArray("points");
            JSONArray jSONArray2 = data.getJSONArray("padding");
            setincludePoints(jSONArray, jSONArray2 != null ? jSONArray2.getIntValue(0) : 20);
            map.put("type", WXImage.SUCCEED);
            map.put("scale", Float.valueOf(this.mZoomLevel));
        } else {
            map.put("type", Constants.Event.FAIL);
        }
        if (callback != null) {
            callback.invoke(map);
        }
    }

    @UniJSMethod
    public void moveToLocation(final JSONObject data, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.36
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                LatLng latLng;
                HashMap map = new HashMap();
                Location myLocation = mapView.getMap().getMyLocation();
                JSONObject jSONObject = data;
                if (jSONObject != null) {
                    latLng = MapResourceUtils.crateLatLng(jSONObject);
                } else {
                    latLng = myLocation != null ? new LatLng(myLocation.getLatitude(), myLocation.getLongitude()) : null;
                }
                if (latLng != null) {
                    mapView.getMap().animateCamera(CameraUpdateFactory.changeLatLng(latLng));
                    map.put("type", WXImage.SUCCEED);
                } else {
                    map.put("type", Constants.Event.FAIL);
                }
                UniJSCallback uniJSCallback = callback;
                if (uniJSCallback != null) {
                    uniJSCallback.invoke(map);
                }
            }
        });
    }

    @UniJSMethod
    public void translateMarker(final JSONObject data, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.37
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mMarkerMgr != null) {
                    WXAMapViewComponent.this.mMarkerMgr.translateMarker(data, callback);
                }
            }
        });
    }

    @UniJSMethod
    public void initMarkerCluster(final JSONObject data, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.38
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                HashMap map = new HashMap();
                if (mapView.getClusterOverlay() == null) {
                    mapView.createClusterOverlay(data);
                    map.put("type", WXImage.SUCCEED);
                    UniJSCallback uniJSCallback = callback;
                    if (uniJSCallback != null) {
                        uniJSCallback.invoke(map);
                        return;
                    }
                    return;
                }
                map.put("type", WXImage.SUCCEED);
                UniJSCallback uniJSCallback2 = callback;
                if (uniJSCallback2 != null) {
                    uniJSCallback2.invoke(map);
                }
            }
        });
    }

    @UniJSMethod
    public void addMarkers(final JSONObject data, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.39
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mMarkerMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mMarkerMgr = new MarkerMgr(wXAMapViewComponent.getInstance(), mapView);
                }
                HashMap map = new HashMap();
                if (WXAMapViewComponent.this.mMarkerMgr != null) {
                    if (data.containsKey("clear") && data.getBoolean("clear").booleanValue()) {
                        WXAMapViewComponent.this.mMarkerMgr.destroy();
                    }
                    if (data.containsKey(Constant.Name.MARKERS)) {
                        try {
                            WXAMapViewComponent.this.mMarkerMgr.setMarkers(data.getJSONArray(Constant.Name.MARKERS), false);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                    map.put("type", WXImage.SUCCEED);
                    UniJSCallback uniJSCallback = callback;
                    if (uniJSCallback != null) {
                        uniJSCallback.invoke(map);
                    }
                }
            }
        });
    }

    @UniJSMethod
    public void removeMarkers(final JSONObject data, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.40
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mMarkerMgr != null) {
                    HashMap map = new HashMap();
                    if (data.containsKey("markerIds")) {
                        try {
                            WXAMapViewComponent.this.mMarkerMgr.removeMarkers(data.getJSONArray("markerIds"));
                            map.put("type", WXImage.SUCCEED);
                            UniJSCallback uniJSCallback = callback;
                            if (uniJSCallback != null) {
                                uniJSCallback.invoke(map);
                                return;
                            }
                            return;
                        } catch (Exception e) {
                            e.printStackTrace();
                            map.put("type", Constants.Event.FAIL);
                            UniJSCallback uniJSCallback2 = callback;
                            if (uniJSCallback2 != null) {
                                uniJSCallback2.invoke(map);
                                return;
                            }
                            return;
                        }
                    }
                    map.put("type", Constants.Event.FAIL);
                    UniJSCallback uniJSCallback3 = callback;
                    if (uniJSCallback3 != null) {
                        uniJSCallback3.invoke(map);
                    }
                }
            }
        });
    }

    @UniJSMethod
    /* JADX INFO: renamed from: on */
    public void m6392on(final String event, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.41
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(final WXMapView mapView) {
                String str = event;
                str.hashCode();
                if (str.equals("markerClusterCreate")) {
                    mapView.setClusterCreateListener(new OnClusterCreateListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.41.1
                        String mCreateCallBackData;

                        @Override // io.dcloud.feature.weex_amap.adapter.cluster.OnClusterCreateListener
                        public void onClusterCreate(List<Cluster> clusters) {
                            if (clusters.size() <= 0) {
                                this.mCreateCallBackData = null;
                                return;
                            }
                            JSONArray jSONArray = new JSONArray();
                            Iterator<Cluster> it = clusters.iterator();
                            while (it.hasNext()) {
                                jSONArray.add(mapView.getClusterInfo(it.next()));
                            }
                            if (this.mCreateCallBackData != null) {
                                if (jSONArray.toJSONString().equals(this.mCreateCallBackData)) {
                                    return;
                                }
                                JSONObject jSONObject = new JSONObject();
                                jSONObject.put("clusters", (Object) jSONArray);
                                callback.invokeAndKeepAlive(jSONObject);
                                this.mCreateCallBackData = jSONArray.toJSONString();
                                return;
                            }
                            JSONObject jSONObject2 = new JSONObject();
                            jSONObject2.put("clusters", (Object) jSONArray);
                            callback.invokeAndKeepAlive(jSONObject2);
                            this.mCreateCallBackData = jSONArray.toJSONString();
                        }
                    });
                } else if (str.equals("markerClusterClick")) {
                    mapView.setClusterClickListener(new OnClusterClickListener() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.41.2
                        @Override // io.dcloud.feature.weex_amap.adapter.cluster.OnClusterClickListener
                        public void onClick(Marker marker, Cluster cluster) {
                            if (callback != null) {
                                callback.invokeAndKeepAlive(mapView.getClusterInfo(cluster));
                            }
                        }
                    });
                }
            }
        });
    }

    @UniJSMethod
    public void moveAlong(final JSONObject data, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.42
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mMarkerMgr != null) {
                    HashMap map = new HashMap();
                    if (data.containsKey("markerId")) {
                        WXAMapViewComponent.this.mMarkerMgr.moveAlongMarker(data, callback);
                        return;
                    }
                    map.put("type", Constants.Event.FAIL);
                    UniJSCallback uniJSCallback = callback;
                    if (uniJSCallback != null) {
                        uniJSCallback.invoke(map);
                    }
                }
            }
        });
    }

    @UniJSMethod
    public void getUserLocation(final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.43
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                Location myLocation = mapView.getMap().getMyLocation();
                HashMap map = new HashMap();
                if (myLocation != null) {
                    map.put("type", WXImage.SUCCEED);
                    map.put(Constant.JSONKEY.LATITUDE, Double.valueOf(myLocation.getLatitude()));
                    map.put(Constant.JSONKEY.LONGITUDE, Double.valueOf(myLocation.getLongitude()));
                    callback.invoke(map);
                    return;
                }
                map.put("type", Constants.Event.FAIL);
                callback.invoke(map);
            }
        });
    }

    @UniJSMethod
    public void addGroundOverlay(final JSONObject ops, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.44
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mGroundMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mGroundMgr = new GroundMgr(wXAMapViewComponent.getInstance(), mapView);
                }
                WXAMapViewComponent.this.mGroundMgr.addGroundOverlay(ops, callback);
            }
        });
    }

    @UniJSMethod
    public void updateGroundOverlay(final JSONObject ops, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.45
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                if (WXAMapViewComponent.this.mGroundMgr == null) {
                    WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                    wXAMapViewComponent.mGroundMgr = new GroundMgr(wXAMapViewComponent.getInstance(), mapView);
                }
                WXAMapViewComponent.this.mGroundMgr.updateGroundOverlay(ops, callback);
            }
        });
    }

    @UniJSMethod
    public void removeGroundOverlay(final JSONObject op, final UniJSCallback callback) {
        postTask(new MapOperationTask() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.46
            @Override // io.dcloud.feature.weex_amap.component.WXAMapViewComponent.MapOperationTask
            public void execute(WXMapView mapView) {
                JSONObject jSONObject = op;
                if (jSONObject != null && jSONObject.containsKey("id")) {
                    if (WXAMapViewComponent.this.mGroundMgr == null) {
                        WXAMapViewComponent wXAMapViewComponent = WXAMapViewComponent.this;
                        wXAMapViewComponent.mGroundMgr = new GroundMgr(wXAMapViewComponent.getInstance(), mapView);
                    }
                    WXAMapViewComponent.this.mGroundMgr.removeGroundOverlay(op.getString("id"), callback);
                    return;
                }
                if (callback != null) {
                    HashMap map = new HashMap();
                    map.put("type", Constants.Event.FAIL);
                    map.put(NotificationCompat.CATEGORY_MESSAGE, "Parameter exception");
                    callback.invoke(map);
                }
            }
        });
    }

    @UniJSMethod
    public void openMapApp(final JSONObject data, final UniJSCallback callback) {
        HashMap map = new HashMap();
        try {
            StringBuffer stringBuffer = new StringBuffer("geo:");
            stringBuffer.append(data.getDoubleValue(Constant.JSONKEY.LATITUDE)).append(",").append(data.getDoubleValue(Constant.JSONKEY.LATITUDE)).append("?q=").append(data.getString("destination"));
            getInstance().getContext().startActivity(new Intent("android.intent.action.VIEW", Uri.parse(stringBuffer.toString())));
            map.put("type", WXImage.SUCCEED);
            if (callback != null) {
                callback.invoke(map);
            }
        } catch (Exception unused) {
            map.put("type", Constants.Event.FAIL);
            if (callback != null) {
                callback.invoke(map);
            }
        }
    }

    @UniJSMethod
    public void setLocMarkerIcon(JSONObject data, final UniJSCallback callback) {
        final HashMap map = new HashMap();
        String string = data.getString(Constant.JSONKEY.ICONPATH);
        if (PdrUtil.isEmpty(string)) {
            map.put("type", Constants.Event.FAIL);
            map.put(NotificationCompat.CATEGORY_MESSAGE, "iconPath is null");
            if (callback != null) {
                callback.invoke(map);
                return;
            }
            return;
        }
        Uri uriRewriteUri = getInstance().rewriteUri(Uri.parse(string), "image");
        if (uriRewriteUri == null) {
            map.put("type", Constants.Event.FAIL);
            map.put(NotificationCompat.CATEGORY_MESSAGE, "iconPath exception");
            if (callback != null) {
                callback.invoke(map);
                return;
            }
            return;
        }
        FrescoLoadUtil.getInstance().loadImageBitmap(getContext(), uriRewriteUri.toString(), new BitmapLoadCallback<Bitmap>() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.47
            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onSuccess(String url, final Bitmap result) {
                MessageHandler.post(new Runnable() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.47.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (WXAMapViewComponent.this.myLocationStyle != null && result != null && WXAMapViewComponent.this.mMapView != null && WXAMapViewComponent.this.mMapView.getMap() != null) {
                            WXAMapViewComponent.this.myLocationStyle.myLocationIcon(BitmapDescriptorFactory.fromBitmap(result));
                            WXAMapViewComponent.this.mMapView.getMap().setMyLocationStyle(WXAMapViewComponent.this.myLocationStyle.myLocationType(5));
                            map.put("type", WXImage.SUCCEED);
                            if (callback != null) {
                                callback.invoke(map);
                                return;
                            }
                            return;
                        }
                        map.put("type", Constants.Event.FAIL);
                        map.put(NotificationCompat.CATEGORY_MESSAGE, "unknown error");
                        if (callback != null) {
                            callback.invoke(map);
                        }
                    }
                });
            }

            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onFailure(String url, Throwable throwable) {
                map.put("type", Constants.Event.FAIL);
                map.put(NotificationCompat.CATEGORY_MESSAGE, throwable.toString());
                UniJSCallback uniJSCallback = callback;
                if (uniJSCallback != null) {
                    uniJSCallback.invoke(map);
                }
            }
        });
        if (this.myLocationStyle == null) {
            this.myLocationStyle = new MyLocationStyle();
        }
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer, com.taobao.weex.p024ui.component.WXComponent, com.taobao.weex.IWXActivityStateListener
    public void onActivityCreate() {
        super.onActivityCreate();
        UniLogUtils.m5038e(TAG, "onActivityCreate");
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer, com.taobao.weex.p024ui.component.WXComponent, com.taobao.weex.IWXActivityStateListener
    public void onActivityPause() {
        WXMapView wXMapView = this.mMapView;
        if (wXMapView != null) {
            wXMapView.onPause();
        }
        UniLogUtils.m5038e(TAG, "onActivityPause");
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer, com.taobao.weex.p024ui.component.WXComponent, com.taobao.weex.IWXActivityStateListener
    public void onActivityResume() {
        WXMapView wXMapView = this.mMapView;
        if (wXMapView != null) {
            wXMapView.onResume();
        }
        UniLogUtils.m5038e(TAG, "onActivityResume");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean requestPermissions() {
        if (Build.VERSION.SDK_INT < 23) {
            return true;
        }
        Activity activity = this.mActivity;
        if (activity != null) {
            if (checkPermissions(activity, permissions)) {
                return true;
            }
            PermissionUtil.requestSystemPermissions(this.mActivity, permissions, REQUEST_CODE_MAPVIEW, new PermissionUtil.Request() { // from class: io.dcloud.feature.weex_amap.component.WXAMapViewComponent.48
                @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                public void onDenied(String perName) {
                }

                @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                public void onGranted(String perName) {
                    for (int i = 0; i < WXAMapViewComponent.permissions.length; i++) {
                        if (Permission.ACCESS_FINE_LOCATION.equals(WXAMapViewComponent.permissions[i])) {
                            WXAMapViewComponent.this.showMyLocation(true);
                        }
                    }
                }
            });
        }
        return false;
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer, com.taobao.weex.p024ui.component.WXComponent, com.taobao.weex.IWXActivityStateListener
    public void onActivityDestroy() {
        destroy();
        UniLogUtils.m5038e(TAG, "onActivityDestroy");
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer, com.taobao.weex.p024ui.component.WXComponent
    public void destroy() {
        super.destroy();
        onActivityPause();
        WXMapView wXMapView = this.mMapView;
        if (wXMapView != null) {
            wXMapView.setVisibility(8);
            MarkerMgr markerMgr = this.mMarkerMgr;
            if (markerMgr != null) {
                markerMgr.destroy();
            }
            GroundMgr groundMgr = this.mGroundMgr;
            if (groundMgr != null) {
                groundMgr.destroy();
            }
            this.mMapView.destroy();
            this.mMapContainer.removeView(this.mMapView);
            this.mMyLocation = null;
            this.mAMap.clear();
        }
        AMapLocationClient aMapLocationClient = this.mLocationClient;
        if (aMapLocationClient != null) {
            aMapLocationClient.onDestroy();
        }
    }

    public boolean checkPermissions(Activity context, String[] permissions2) {
        boolean z = true;
        if (permissions2 != null && permissions2.length > 0) {
            for (String str : permissions2) {
                if (ContextCompat.checkSelfPermission(context, str) != 0) {
                    ActivityCompat.shouldShowRequestPermissionRationale(context, str);
                    z = false;
                }
            }
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void execPaddingTasks() {
        WXMapView wXMapView;
        if (getInstance() == null || getHostView() == 0) {
            return;
        }
        while (!this.paddingTasks.isEmpty()) {
            MapOperationTask mapOperationTaskPoll = this.paddingTasks.poll();
            if (mapOperationTaskPoll != null && (wXMapView = this.mMapView) != null && wXMapView.getMap() != null) {
                UniLogUtils.m5034d(TAG, "Exec padding task " + mapOperationTaskPoll.toString());
                mapOperationTaskPoll.execute(this.mMapView);
            }
        }
    }

    public void postTask(MapOperationTask task) {
        if (this.mMapView != null && this.isMapLoaded.get()) {
            UniLogUtils.m5034d(TAG, "Exec task " + task.toString());
            task.execute(this.mMapView);
            return;
        }
        UniLogUtils.m5034d(TAG, "Padding task " + task.toString());
        this.paddingTasks.offer(task);
    }

    class Point {
        private double latitude;
        private double longitude;

        public void update(double latitude, double longitude) {
            this.latitude = latitude;
            this.longitude = longitude;
        }

        public Point() {
        }
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer
    public void addSubView(View child, int index) {
        if (child == null || getRealView() == null) {
            return;
        }
        int childCount = getRealView().getChildCount();
        if (childCount >= 1 && (getRealView().getChildAt(0) instanceof WXMapView)) {
            index = index >= childCount ? 1 : index + 1;
        } else if (index >= childCount) {
            index = -1;
        }
        if (index == -1) {
            getRealView().addView(child);
        } else {
            getRealView().addView(child, index);
        }
        UniSDKInstance wXAMapViewComponent = getInstance();
        if (wXAMapViewComponent != null) {
            wXAMapViewComponent.getApmForInstance().hasAddView = true;
        }
    }

    @Override // io.dcloud.feature.weex.extend.IDCCoverViewUpdate
    public void update(Map info) {
        if (this.mMarkerMgr != null) {
            Iterator it = info.keySet().iterator();
            while (it.hasNext()) {
                this.mMarkerMgr.updateMarkerCallout(it.next().toString());
            }
        }
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsVContainer
    public void addChild(WXComponent child, int index) {
        Object obj;
        super.addChild(child, index);
        if (!(child instanceof DCCoverViewComponent) || child == null || child.getAttrs() == null || !child.getAttrs().containsKey("slot") || this.mMapView == null || (obj = child.getAttrs().get("slot")) == null || !obj.equals(Constant.JSONKEY.CALLOUT)) {
            return;
        }
        this.mMapView.setCoverViewCalloutComponetRef(child.getRef());
    }
}
