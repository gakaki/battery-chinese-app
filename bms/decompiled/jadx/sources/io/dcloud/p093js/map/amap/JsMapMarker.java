package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.p093js.map.amap.adapter.DHMapView;
import io.dcloud.p093js.map.amap.adapter.IFJsOverlay;
import io.dcloud.p093js.map.amap.adapter.MapMarker;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
class JsMapMarker extends JsMapObject implements IFJsOverlay {
    private MapMarker mMapMarker;

    @Override // io.dcloud.p093js.map.amap.adapter.IFJsOverlay
    public Object getMapOverlay() {
        return this.mMapMarker;
    }

    public JsMapMarker(IWebview pWebview) {
        super(pWebview);
    }

    private void init(JsMapPoint pMapPoint) {
        MapMarker mapMarker = new MapMarker(pMapPoint.getMapPoint(), this.mWebview);
        this.mMapMarker = mapMarker;
        mapMarker.setUuid(this.mUUID);
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void createObject(JSONArray pJsArgs) {
        init(JsMapManager.getJsMapManager().getMapPoint(this.mWebview, JSONUtil.getJSONObject(pJsArgs, 0)));
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void updateObject(String pStrEvent, JSONArray pJsArgs) {
        if ("setPoint".equals(pStrEvent)) {
            this.mMapMarker.setMapPoint(JsMapManager.getJsMapManager().getMapPoint(this.mWebview, JSONUtil.getJSONObject(pJsArgs, 0)).getMapPoint());
            return;
        }
        if ("setLabel".equals(pStrEvent)) {
            this.mMapMarker.setLabel(JSONUtil.getString(pJsArgs, 0));
            return;
        }
        if ("setBubble".equals(pStrEvent)) {
            this.mMapMarker.setBubble(JSONUtil.getString(pJsArgs, 0), JSONUtil.getString(pJsArgs, 1), pJsArgs.optBoolean(4));
            return;
        }
        if ("setIcon".equals(pStrEvent)) {
            this.mMapMarker.setIcon(JSONUtil.getString(pJsArgs, 0));
            return;
        }
        if ("setBubbleIcon".equals(pStrEvent)) {
            this.mMapMarker.setBubbleIcon(JSONUtil.getString(pJsArgs, 0));
            return;
        }
        if ("setBubbleLabel".equals(pStrEvent)) {
            this.mMapMarker.setBubbleLabel(JSONUtil.getString(pJsArgs, 0));
            return;
        }
        if ("hide".equals(pStrEvent)) {
            this.mMapMarker.hide();
            return;
        }
        if (AbsoluteConst.EVENTS_WEBVIEW_SHOW.equals(pStrEvent)) {
            this.mMapMarker.show();
            return;
        }
        if ("bringToTop".equals(pStrEvent)) {
            this.mMapMarker.bringToTop();
            return;
        }
        if ("hideBubble".equals(pStrEvent)) {
            this.mMapMarker.hideBubble();
            return;
        }
        if ("setIcons".equals(pStrEvent)) {
            this.mMapMarker.setIcons(JSONUtil.getJSONArray(pJsArgs, 0), pJsArgs.optInt(1));
        } else if ("setDraggable".equals(pStrEvent)) {
            this.mMapMarker.setDraggable(pJsArgs.optBoolean(0));
        } else if ("loadImage".equals(pStrEvent)) {
            this.mMapMarker.loadImage(JSONUtil.getString(pJsArgs, 0));
        } else if ("loadImageDataURL".equals(pStrEvent)) {
            this.mMapMarker.loadImageDataURL(JSONUtil.getString(pJsArgs, 0));
        }
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    public void onAddToMapView(DHMapView pMapView) {
        super.onAddToMapView(pMapView);
        this.mMapMarker.initMapMarker(pMapView);
    }
}
