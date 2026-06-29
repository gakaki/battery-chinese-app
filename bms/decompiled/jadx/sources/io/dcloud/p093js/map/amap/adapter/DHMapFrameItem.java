package io.dcloud.p093js.map.amap.adapter;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.amap.api.maps.model.LatLng;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.ITypeofAble;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.ViewOptions;
import io.dcloud.common.adapter.util.ViewRect;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.p093js.map.amap.IFMapDispose;
import io.dcloud.p093js.map.amap.JsMapManager;
import io.dcloud.p093js.map.amap.JsMapObject;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class DHMapFrameItem extends AdaFrameItem implements IFMapDispose, ISysEventListener, ITypeofAble {
    public static final int MSG_ADD_OVERLAY = 3;
    public static final int MSG_APPEND = 12;
    public static final int MSG_CENTER_ZOOM = 11;
    public static final int MSG_CLEAR_OVERLAY = 5;
    public static final int MSG_CREATE = 0;
    public static final int MSG_REMOVE_OVERLAY = 4;
    public static final int MSG_RESET = 6;
    public static final int MSG_SCALE = 1;
    public static final int MSG_SET_MAPTYPE = 8;
    public static final int MSG_SHOWLOCATION = 7;
    public static final int MSG_SHOWZOOMCONTROLS = 10;
    public static final int MSG_UPDATE_CENTER = 2;
    public static final int MSG_VISIBLE = 9;
    private String PERCENTAGE;
    private MapPoint mCenter;
    private IWebview mContainerWebview;
    JsMapObject mJsMapView;
    private MapHandler mMapHandler;
    private DHMapView mMapView;
    private JSONArray mOptions;
    private ArrayList<Object> mOverlaysId;
    private String mPosition;
    private LinearLayout mRootView;
    private boolean mShowUserLocation;
    private boolean mShowZoomControls;
    private boolean mTraffic;
    public String mUUID;
    private IWebview mWebview;
    private int mZoom;
    private String mapType;

    public DHMapView getMapView() {
        return this.mMapView;
    }

    public boolean isShowUserLocation() {
        return this.mShowUserLocation;
    }

    public boolean isShowZoomControls() {
        return this.mShowZoomControls;
    }

    public boolean isTraffic() {
        return this.mTraffic;
    }

    public DHMapFrameItem(Context pContext, IWebview pWebview, JsMapObject jsMapObject) {
        super(pContext);
        this.mZoom = 12;
        this.mPosition = "static";
        this.PERCENTAGE = "%";
        this.mWebview = pWebview;
        this.mContainerWebview = pWebview;
        this.mJsMapView = jsMapObject;
        LinearLayout linearLayout = new LinearLayout(pContext);
        this.mRootView = linearLayout;
        setMainView(linearLayout);
        this.mMapHandler = new MapHandler(Looper.getMainLooper());
        this.mOverlaysId = new ArrayList<>();
        IApp iAppObtainApp = this.mWebview.obtainFrameView().obtainApp();
        iAppObtainApp.registerSysEventListener(this, ISysEventListener.SysEventType.onPause);
        iAppObtainApp.registerSysEventListener(this, ISysEventListener.SysEventType.onResume);
        iAppObtainApp.registerSysEventListener(this, ISysEventListener.SysEventType.onStop);
        iAppObtainApp.registerSysEventListener(this, ISysEventListener.SysEventType.onSaveInstanceState);
    }

    @Override // io.dcloud.common.DHInterface.ISysEventListener
    public boolean onExecute(ISysEventListener.SysEventType pEventType, Object pArgs) {
        if (PdrUtil.isEmpty(this.mMapView)) {
            return false;
        }
        if (pEventType == ISysEventListener.SysEventType.onPause) {
            this.mMapView.onPause();
            this.mMapView.locationStop();
            return true;
        }
        if (pEventType == ISysEventListener.SysEventType.onResume) {
            this.mMapView.onResume();
            this.mMapView.locationReStart();
            return true;
        }
        if (pEventType == ISysEventListener.SysEventType.onStop) {
            this.mMapView.onDestroy();
            return true;
        }
        if (pEventType != ISysEventListener.SysEventType.onSaveInstanceState) {
            return false;
        }
        if (pArgs instanceof Bundle) {
            this.mMapView.onSaveInstanceState((Bundle) pArgs);
        }
        return true;
    }

    private void setMapView(DHMapView pMapView) {
        this.mMapView = pMapView;
        this.mRootView.addView(pMapView);
        this.mJsMapView.onAddToMapView(this.mMapView);
        this.mMapView.onCreate(null);
    }

    public void setCenter(MapPoint pCenter) {
        if (pCenter != null) {
            this.mCenter = pCenter;
            Message messageObtain = Message.obtain();
            messageObtain.what = 2;
            messageObtain.obj = this.mCenter;
            this.mMapHandler.sendMessage(messageObtain);
        }
    }

    public void setZoom(String pZoom) {
        if (pZoom == null) {
            pZoom = "12";
        }
        try {
            int i = Integer.parseInt(pZoom);
            this.mZoom = i;
            Message messageObtain = Message.obtain();
            messageObtain.what = 1;
            messageObtain.obj = Integer.valueOf(i);
            this.mMapHandler.sendMessage(messageObtain);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void centerAndZoom(MapPoint pCenter, String pZoom) {
        if (pZoom == null) {
            pZoom = "12";
        }
        try {
            int i = Integer.parseInt(pZoom);
            if (pCenter != null) {
                this.mCenter = pCenter;
            }
            this.mZoom = i;
            Message messageObtain = Message.obtain();
            messageObtain.what = 11;
            messageObtain.obj = new Object[]{Integer.valueOf(this.mZoom), this.mCenter};
            this.mMapHandler.sendMessage(messageObtain);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setMapType(String pMapType) {
        this.mapType = pMapType;
        Message messageObtain = Message.obtain();
        messageObtain.what = 8;
        if ("MAPTYPE_SATELLITE".equals(pMapType)) {
            messageObtain.obj = 1;
        } else {
            messageObtain.obj = 0;
        }
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void setShowUserLocation(String pShowUserLocation) {
        this.mShowUserLocation = Boolean.parseBoolean(pShowUserLocation);
        Message messageObtain = Message.obtain();
        messageObtain.what = 7;
        messageObtain.obj = Boolean.valueOf(this.mShowUserLocation);
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void getUserLocation(IWebview webview, String callBackId) {
        this.mMapView.getUserLocation(webview, callBackId);
    }

    public void getCurrentCenter(IWebview webview, String callBackId) {
        this.mMapView.getCurrentCenter(webview, callBackId);
    }

    public void setShowZoomControls(String pShowZoomControls) {
        this.mShowZoomControls = Boolean.parseBoolean(pShowZoomControls);
        Message messageObtain = Message.obtain();
        messageObtain.what = 10;
        messageObtain.obj = Boolean.valueOf(this.mShowZoomControls);
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void setTraffic(boolean traffic) {
        this.mTraffic = traffic;
        int i = traffic ? 1001 : 1002;
        Message messageObtain = Message.obtain();
        messageObtain.what = 8;
        messageObtain.obj = Integer.valueOf(i);
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void addOverlay(Object pMapOverlay) {
        if (pMapOverlay != null) {
            this.mOverlaysId.add(pMapOverlay);
            Message messageObtain = Message.obtain();
            messageObtain.what = 3;
            messageObtain.obj = pMapOverlay;
            this.mMapHandler.sendMessage(messageObtain);
        }
    }

    public void removeOverlay(Object pMapOverlay) {
        if (pMapOverlay != null) {
            this.mOverlaysId.remove(pMapOverlay);
            Message messageObtain = Message.obtain();
            messageObtain.what = 4;
            messageObtain.obj = pMapOverlay;
            this.mMapHandler.sendMessage(messageObtain);
        }
    }

    public void clearOverlays() {
        Message messageObtain = Message.obtain();
        messageObtain.what = 5;
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void reset() {
        if (this.mCenter != null) {
            Message messageObtain = Message.obtain();
            messageObtain.what = 6;
            messageObtain.obj = new Object[]{Integer.valueOf(this.mZoom), this.mCenter};
            this.mMapHandler.sendMessage(messageObtain);
        }
    }

    public void show() {
        Message messageObtain = Message.obtain();
        messageObtain.what = 9;
        messageObtain.obj = true;
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void hide() {
        Message messageObtain = Message.obtain();
        messageObtain.what = 9;
        messageObtain.obj = false;
        this.mMapHandler.sendMessage(messageObtain);
    }

    public void createMap(JSONArray array) {
        this.mOptions = array;
        createMapFrameItem(array);
    }

    public void resize(JSONArray pJsArgs) {
        ViewOptions viewOptionsObtainFrameOptions = ((AdaFrameItem) this.mContainerWebview.obtainFrameView()).obtainFrameOptions();
        JSONObject jSONObjectOptJSONObject = this.mOptions.optJSONObject(0);
        if (this.mOptions.length() > 4) {
            try {
                this.mOptions.put(1, pJsArgs.optInt(0));
                this.mOptions.put(2, pJsArgs.optInt(1));
                this.mOptions.put(3, pJsArgs.optInt(2));
                this.mOptions.put(4, pJsArgs.optInt(3));
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        obtainMainView().setLayoutParams(getMapLayoutParams(viewOptionsObtainFrameOptions, jSONObjectOptJSONObject, this.mOptions));
    }

    public void appendToFrameView(AdaFrameView frameView) {
        if (getMapView() != null && getMapView().getParent() != null) {
            removeMapFrameItem(this.mContainerWebview);
        }
        this.mContainerWebview = frameView.obtainWebView();
        addToFrameItem(this.mOptions);
    }

    public void removeMapFrameItem(IWebview pFrame) {
        if (this.mPosition.equals(AbsoluteConst.JSON_VALUE_POSITION_ABSOLUTE)) {
            pFrame.obtainFrameView().removeFrameItem(this);
        } else {
            pFrame.removeFrameItem(this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void setStyles(JSONObject jSONObject) {
        JSONUtil.combinJSONObject(JSONUtil.getJSONObject(this.mOptions, 0), jSONObject);
        if (this.mMapView != null) {
            if (jSONObject.has("center")) {
                this.mMapView.setCenter(new MapPoint(jSONObject.optJSONObject("center").optString(Constant.JSONKEY.LATITUDE), jSONObject.optJSONObject("center").optString(Constant.JSONKEY.LONGITUDE)));
            }
            if (jSONObject.has("zoom")) {
                this.mMapView.setZoom(jSONObject.optInt("zoom"));
            }
            if (jSONObject.has("type")) {
                this.mMapView.setMapType(jSONObject.optString("type").equals("MAPTYPE_SATELLITE") ? 1 : 0);
            }
            if (jSONObject.has("traffic")) {
                setTraffic(jSONObject.optBoolean("traffic"));
            }
            if (jSONObject.has("zoomControls")) {
                this.mMapView.showZoomControls(jSONObject.optBoolean("zoomControls"));
            }
            if (jSONObject.has("top") || jSONObject.has("left") || jSONObject.has("width") || jSONObject.has("height") || jSONObject.has("position")) {
                ViewGroup.LayoutParams mapLayoutParams = getMapLayoutParams(((AdaFrameItem) this.mContainerWebview.obtainFrameView()).obtainFrameOptions(), JSONUtil.getJSONObject(this.mOptions, 0), this.mOptions);
                if (jSONObject.has("position")) {
                    String strOptString = jSONObject.optString("position", this.mPosition);
                    if (!strOptString.equals(this.mPosition)) {
                        if (this.mPosition.equals(AbsoluteConst.JSON_VALUE_POSITION_ABSOLUTE)) {
                            this.mContainerWebview.obtainFrameView().removeFrameItem(this);
                            this.mContainerWebview.addFrameItem(this, mapLayoutParams);
                        } else {
                            this.mContainerWebview.removeFrameItem(this);
                            this.mContainerWebview.obtainFrameView().addFrameItem(this, mapLayoutParams);
                        }
                        this.mPosition = strOptString;
                        return;
                    }
                    obtainMainView().setLayoutParams(mapLayoutParams);
                    return;
                }
                obtainMainView().setLayoutParams(mapLayoutParams);
            }
        }
    }

    class MapHandler extends Handler {
        public MapHandler(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message m) {
            switch (m.what) {
                case 0:
                    DHMapFrameItem.this.createMapFrameItem((JSONArray) m.obj);
                    break;
                case 1:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.setZoom(((Integer) m.obj).intValue());
                    }
                    break;
                case 2:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.setCenter((MapPoint) m.obj);
                    }
                    break;
                case 3:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.addOverlay(m.obj);
                    }
                    break;
                case 4:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.removeOverlay(m.obj);
                    }
                    break;
                case 5:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.clearOverlays();
                    }
                    break;
                case 6:
                case 11:
                    if (DHMapFrameItem.this.mMapView != null) {
                        Object[] objArr = (Object[]) m.obj;
                        DHMapFrameItem.this.mMapView.setCenterAndZoom((MapPoint) objArr[1], ((Integer) objArr[0]).intValue());
                    }
                    break;
                case 7:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.showUserLocation(((Boolean) m.obj).booleanValue());
                    }
                    break;
                case 8:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.setMapType(((Integer) m.obj).intValue());
                    }
                    break;
                case 9:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.setVisible(((Boolean) m.obj).booleanValue());
                    }
                    break;
                case 10:
                    if (DHMapFrameItem.this.mMapView != null) {
                        DHMapFrameItem.this.mMapView.showZoomControls(((Boolean) m.obj).booleanValue());
                    }
                    break;
                case 12:
                    DHMapFrameItem.this.addToFrameItem(m.obj);
                    break;
            }
            if (DHMapFrameItem.this.mMapView != null) {
                DHMapFrameItem.this.mMapView.refreshDrawableState();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createMapFrameItem(JSONArray jsonArray) {
        JSONObject jSONObjectOptJSONObject = jsonArray.optJSONObject(0);
        LatLng latLng = jSONObjectOptJSONObject.optJSONObject("center") != null ? new LatLng(jSONObjectOptJSONObject.optJSONObject("center").optDouble(Constant.JSONKEY.LATITUDE), jSONObjectOptJSONObject.optJSONObject("center").optDouble(Constant.JSONKEY.LONGITUDE)) : null;
        this.mPosition = jSONObjectOptJSONObject.optString("position", this.mPosition);
        DHMapView dHMapView = new DHMapView(getActivity(), this.mWebview, latLng, jSONObjectOptJSONObject.optInt("zoom"), jSONObjectOptJSONObject.optString("type").equals("MAPTYPE_SATELLITE") ? 2 : 1, jSONObjectOptJSONObject.optBoolean("traffic"), jSONObjectOptJSONObject.optBoolean("zoomControls"), this.mRootView);
        dHMapView.mUUID = this.mUUID;
        setMapView(dHMapView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addToFrameItem(Object obj) {
        JSONArray jSONArray = (JSONArray) obj;
        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(0);
        AdaFrameItem adaFrameItem = (AdaFrameItem) this.mContainerWebview.obtainFrameView();
        ViewGroup.LayoutParams mapLayoutParams = getMapLayoutParams(adaFrameItem.obtainFrameOptions(), jSONObjectOptJSONObject, jSONArray);
        this.mContainerWebview.obtainFrameView().setNeedRender(true);
        if (AbsoluteConst.JSON_VALUE_POSITION_ABSOLUTE.equals(this.mPosition)) {
            if (adaFrameItem instanceof AdaFrameView) {
                ((AdaFrameView) adaFrameItem).addFrameItem(this, ((ViewGroup) adaFrameItem.obtainMainView()).getChildCount() <= 0 ? -1 : 1, mapLayoutParams);
            } else {
                this.mContainerWebview.obtainFrameView().addFrameItem(this, mapLayoutParams);
            }
            Logger.m5244d(Logger.MAP_TAG, "addMapView webview_name=" + this.mWebview.obtainFrameId());
            return;
        }
        if (DeviceInfo.sDeviceSdkVer >= 11) {
            this.mContainerWebview.obtainWindowView().setLayerType(0, null);
        }
        this.mContainerWebview.addFrameItem(this, mapLayoutParams);
    }

    private ViewGroup.LayoutParams getMapLayoutParams(ViewRect rect, JSONObject option, JSONArray jsonArray) {
        float scale = this.mContainerWebview.getScale();
        if (jsonArray != null && jsonArray.length() > 4) {
            int iOptInt = (int) (jsonArray.optInt(1) * scale);
            int iOptInt2 = (int) (jsonArray.optInt(2) * scale);
            int iMin = Math.min((int) (jsonArray.optInt(3) * scale), rect.width);
            int iMin2 = Math.min((int) (jsonArray.optInt(4) * scale), rect.height);
            updateViewRect((AdaFrameItem) this.mWebview.obtainFrameView(), new int[]{iOptInt, iOptInt2, iMin, iMin2}, new int[]{rect.width, rect.height});
            Logger.m5244d("mapview", "_l=" + iOptInt + ";_t=" + iOptInt2 + ";_w=" + iMin + ";_h=" + iMin2);
            return AdaFrameItem.LayoutParamsUtil.createLayoutParams(iOptInt, iOptInt2, iMin, iMin2);
        }
        return AdaFrameItem.LayoutParamsUtil.createLayoutParams(PdrUtil.convertToScreenInt(JSONUtil.getString(option, "left"), rect.width, 0, scale, true), PdrUtil.convertToScreenInt(JSONUtil.getString(option, "top"), rect.height, 0, scale, true), PdrUtil.convertToScreenInt(JSONUtil.getString(option, "width"), rect.width, rect.width, scale, true), PdrUtil.convertToScreenInt(JSONUtil.getString(option, "height"), rect.height, rect.height, scale, true));
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void onPopFromStack(boolean autoPop) {
        super.onPopFromStack(autoPop);
        if (autoPop) {
            this.mMapView.mAutoPopFromStack = true;
        }
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void onPushToStack(boolean autoPush) {
        super.onPushToStack(autoPush);
        if (autoPush) {
            this.mMapView.mAutoPopFromStack = false;
            this.mMapView.onResume();
        }
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void dispose() {
        if (PdrUtil.isEmpty(this.mMapView)) {
            return;
        }
        this.mMapView.dispose();
        this.mRootView.setVisibility(8);
        this.mMapView.onDestroy();
        JsMapManager.getJsMapManager().removeJsMapView(this.mContainerWebview.obtainApp().obtainAppId(), this.mUUID);
        if (this.mPosition.equals("static")) {
            this.mContainerWebview.removeFrameItem(this);
        } else {
            this.mContainerWebview.obtainFrameView().removeFrameItem(this);
        }
        this.mMapView.mAutoPopFromStack = false;
        this.mMapView = null;
        this.mContainerWebview = null;
    }

    @Override // io.dcloud.p093js.map.amap.IFMapDispose
    public void close() {
        if (PdrUtil.isEmpty(this.mMapView)) {
            return;
        }
        this.mMapView.dispose();
        this.mRootView.setVisibility(8);
        this.mRootView.post(new Runnable() { // from class: io.dcloud.js.map.amap.adapter.DHMapFrameItem.1
            @Override // java.lang.Runnable
            public void run() {
                DHMapFrameItem.this.mMapView.onDestroy();
                JsMapManager.getJsMapManager().removeJsMapView(DHMapFrameItem.this.mContainerWebview.obtainApp().obtainAppId(), DHMapFrameItem.this.mUUID);
                if (DHMapFrameItem.this.mPosition.equals("static")) {
                    DHMapFrameItem.this.mContainerWebview.removeFrameItem(DHMapFrameItem.this);
                } else {
                    DHMapFrameItem.this.mContainerWebview.obtainFrameView().removeFrameItem(DHMapFrameItem.this);
                }
                DHMapFrameItem.this.mMapView.mAutoPopFromStack = false;
                DHMapFrameItem.this.mMapView = null;
                DHMapFrameItem.this.mContainerWebview = null;
            }
        });
    }

    public String getBounds() {
        return this.mMapView.getBounds();
    }

    public JSONObject getMapOptions() {
        JSONArray jSONArray = this.mOptions;
        if (jSONArray == null) {
            return null;
        }
        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(0);
        try {
            jSONObjectOptJSONObject.put("zoom", this.mZoom);
            JSONObject jSONObject = new JSONObject();
            MapPoint mapPoint = this.mCenter;
            if (mapPoint != null) {
                jSONObject.put(Constant.JSONKEY.LONGITUDE, mapPoint.getLongitude());
                jSONObject.put(Constant.JSONKEY.LATITUDE, this.mCenter.getLatitude());
                jSONObjectOptJSONObject.put("center", jSONObject);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return jSONObjectOptJSONObject;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaFrameItem
    protected void onResize() {
        super.onResize();
        if (this.mOptions == null || getMapView().getParent() == null) {
            return;
        }
        boolean z = false;
        JSONObject jSONObjectOptJSONObject = this.mOptions.optJSONObject(0);
        if (jSONObjectOptJSONObject == null || jSONObjectOptJSONObject.has("width") || jSONObjectOptJSONObject.has("height") || jSONObjectOptJSONObject.has("top") || jSONObjectOptJSONObject.has("left")) {
            String string = JSONUtil.getString(jSONObjectOptJSONObject, "width");
            String string2 = JSONUtil.getString(jSONObjectOptJSONObject, "height");
            String string3 = JSONUtil.getString(jSONObjectOptJSONObject, "top");
            String string4 = JSONUtil.getString(jSONObjectOptJSONObject, "left");
            if (!PdrUtil.isEmpty(string) && string.endsWith(this.PERCENTAGE)) {
                z = true;
            }
            if (!PdrUtil.isEmpty(string2) && string2.endsWith(this.PERCENTAGE)) {
                z = true;
            }
            boolean z2 = (PdrUtil.isEmpty(string3) || !string3.endsWith(this.PERCENTAGE)) ? z : true;
            if ((PdrUtil.isEmpty(string4) || !string4.endsWith(this.PERCENTAGE)) && !z2) {
                return;
            }
            obtainMainView().setLayoutParams(getMapLayoutParams(((AdaFrameItem) this.mContainerWebview.obtainFrameView()).obtainFrameOptions(), jSONObjectOptJSONObject, this.mOptions));
        }
    }
}
