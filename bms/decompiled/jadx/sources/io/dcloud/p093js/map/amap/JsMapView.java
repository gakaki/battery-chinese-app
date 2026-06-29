package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.p093js.map.amap.adapter.DHMapFrameItem;
import io.dcloud.p093js.map.amap.adapter.IFJsOverlay;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
class JsMapView extends JsMapObject implements IFMapDispose {

    /* JADX INFO: renamed from: id */
    private String f6868id;
    private DHMapFrameItem mMapFrameItem;

    private void init(String id, String jsId) {
        this.f6868id = id;
    }

    public void setMapView(DHMapFrameItem pMapFrameItem) {
        this.mMapFrameItem = pMapFrameItem;
    }

    public JsMapView(IWebview pWebViewImpl) {
        super(pWebViewImpl);
        this.mMapFrameItem = new DHMapFrameItem(pWebViewImpl.getContext(), pWebViewImpl, this);
        Logger.m5244d(Logger.MAP_TAG, "JsMapView create DHMapFrameItem");
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    void setUUID(String uuid) {
        super.setUUID(uuid);
        this.mMapFrameItem.mUUID = uuid;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void updateObject(String pStrEvent, final JSONArray pJsArgs) {
        pStrEvent.hashCode();
        switch (pStrEvent) {
            case "getUserLocation":
                final String string = JSONUtil.getString(pJsArgs, 0);
                PermissionUtil.usePermission(this.mWebview.getActivity(), "amap", PermissionUtil.PMS_LOCATION, 2, new PermissionUtil.StreamPermissionRequest(this.mWebview.obtainApp()) { // from class: io.dcloud.js.map.amap.JsMapView.2
                    @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                    public void onGranted(String streamPerName) {
                        if (PermissionUtil.PMS_LOCATION.equals(streamPerName)) {
                            if (pJsArgs.length() > 1) {
                                IWebview iWebviewFindWebviewByUuid = JsMapManager.getJsMapManager().findWebviewByUuid(JsMapView.this.mWebview, JSONUtil.getString(pJsArgs, 1));
                                if (iWebviewFindWebviewByUuid != null) {
                                    JsMapView.this.mMapFrameItem.getUserLocation(iWebviewFindWebviewByUuid, string);
                                    return;
                                }
                            }
                            JsMapView.this.mMapFrameItem.getUserLocation(JsMapView.this.mWebview, string);
                        }
                    }

                    @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                    public void onDenied(String streamPerName) {
                        Deprecated_JSUtil.execCallback(JsMapView.this.mWebview, string, DOMException.toJSON(22, DOMException.MSG_GEOLOCATION_PERMISSION_ERROR), JSUtil.ERROR, true, false);
                    }
                });
                break;
            case "addRoute":
                Object jsObject = JsMapManager.getJsMapManager().getJsObject(JSONUtil.getString(pJsArgs, 0));
                if (jsObject instanceof IFJsOverlay) {
                    this.mMapFrameItem.addOverlay(((IFJsOverlay) jsObject).getMapOverlay());
                    break;
                }
                break;
            case "resize":
                this.mMapFrameItem.resize(pJsArgs);
                break;
            case "showZoomControls":
                this.mMapFrameItem.setShowZoomControls(JSONUtil.getString(pJsArgs, 0));
                break;
            case "centerAndZoom":
                this.mMapFrameItem.centerAndZoom(JsMapManager.getJsMapManager().getMapPoint(this.mWebview, JSONUtil.getJSONObject(pJsArgs, 0)).getMapPoint(), JSONUtil.getString(pJsArgs, 1));
                break;
            case "setMapType":
                this.mMapFrameItem.setMapType(JSONUtil.getString(pJsArgs, 0));
                break;
            case "showUserLocation":
                PermissionUtil.usePermission(this.mWebview.getActivity(), "amap", PermissionUtil.PMS_LOCATION, 2, new PermissionUtil.StreamPermissionRequest(this.mWebview.obtainApp()) { // from class: io.dcloud.js.map.amap.JsMapView.1
                    @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                    public void onDenied(String streamPerName) {
                    }

                    @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
                    public void onGranted(String streamPerName) {
                        if (PermissionUtil.PMS_LOCATION.equals(streamPerName)) {
                            JsMapView.this.mMapFrameItem.setShowUserLocation(JSONUtil.getString(pJsArgs, 0));
                        }
                    }
                });
                break;
            case "clearOverlays":
                this.mMapFrameItem.clearOverlays();
                break;
            case "hide":
                this.mMapFrameItem.hide();
                break;
            case "show":
                this.mMapFrameItem.show();
                break;
            case "removeOverlay":
                Object jsObject2 = JsMapManager.getJsMapManager().getJsObject(JSONUtil.getString(pJsArgs, 0));
                if (jsObject2 instanceof IFJsOverlay) {
                    this.mMapFrameItem.removeOverlay(((IFJsOverlay) jsObject2).getMapOverlay());
                    break;
                }
                break;
            case "reset":
                this.mMapFrameItem.reset();
                break;
            case "setCenter":
                this.mMapFrameItem.setCenter(JsMapManager.getJsMapManager().getMapPoint(this.mWebview, JSONUtil.getJSONObject(pJsArgs, 0)).getMapPoint());
                break;
            case "getCurrentCenter":
                String string2 = JSONUtil.getString(pJsArgs, 0);
                if (pJsArgs.length() > 1) {
                    IWebview iWebviewFindWebviewByUuid = JsMapManager.getJsMapManager().findWebviewByUuid(this.mWebview, JSONUtil.getString(pJsArgs, 1));
                    if (iWebviewFindWebviewByUuid != null) {
                        this.mMapFrameItem.getCurrentCenter(iWebviewFindWebviewByUuid, string2);
                    }
                    break;
                }
                this.mMapFrameItem.getCurrentCenter(this.mWebview, string2);
                break;
            case "addOverlay":
                JsMapObject jsObject3 = JsMapManager.getJsMapManager().getJsObject(JSONUtil.getString(pJsArgs, 0));
                if (jsObject3 instanceof IFJsOverlay) {
                    jsObject3.onAddToMapView(this.mMapFrameItem.getMapView());
                    this.mMapFrameItem.addOverlay(((IFJsOverlay) jsObject3).getMapOverlay());
                    break;
                }
                break;
            case "setTraffic":
                this.mMapFrameItem.setTraffic(Boolean.parseBoolean(JSONUtil.getString(pJsArgs, 0)));
                break;
            case "setZoom":
                this.mMapFrameItem.setZoom(JSONUtil.getString(pJsArgs, 0));
                break;
        }
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void createObject(JSONArray pJsArgs) {
        this.mMapFrameItem.createMap(pJsArgs);
        if (pJsArgs.length() > 4) {
            appendToFrameView((AdaFrameView) this.mWebview.obtainFrameView());
        }
    }

    @Override // io.dcloud.p093js.map.amap.IFMapDispose
    public void dispose() {
        this.mMapFrameItem.dispose();
    }

    @Override // io.dcloud.p093js.map.amap.IFMapDispose
    public void close() {
        this.mMapFrameItem.close();
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected String updateObjectSYNC(String pStrEvent, JSONArray pJsArgs) {
        return "getBounds".equals(pStrEvent) ? Deprecated_JSUtil.wrapJsVar(this.mMapFrameItem.getBounds(), false) : super.updateObjectSYNC(pStrEvent, pJsArgs);
    }

    public void appendToFrameView(AdaFrameView frameView) {
        this.mMapFrameItem.appendToFrameView(frameView);
    }

    public JSONObject getJsJsonMap() {
        JSONObject jSONObject = new JSONObject();
        DHMapFrameItem dHMapFrameItem = this.mMapFrameItem;
        if (dHMapFrameItem == null) {
            return null;
        }
        try {
            jSONObject.put("uuid", dHMapFrameItem.mUUID);
            jSONObject.put("options", this.mMapFrameItem.getMapOptions());
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return jSONObject;
    }

    public void setStyles(JSONObject styles) {
        DHMapFrameItem dHMapFrameItem = this.mMapFrameItem;
        if (dHMapFrameItem != null) {
            dHMapFrameItem.setStyles(styles);
        }
    }

    public void setCallBackWebUuid(String uuid) {
        DHMapFrameItem dHMapFrameItem = this.mMapFrameItem;
        if (dHMapFrameItem == null || dHMapFrameItem.getMapView() == null) {
            return;
        }
        this.mMapFrameItem.getMapView().addMapCallBackWebUuid(uuid);
    }
}
