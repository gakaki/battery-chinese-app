package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.p093js.map.amap.adapter.DHMapView;
import io.dcloud.p093js.map.amap.adapter.IFJsOverlay;
import io.dcloud.p093js.map.amap.adapter.MapCircleProxy;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
class JsMapCircle extends JsMapObject implements IFJsOverlay {
    private MapCircleProxy mMapCircle;

    @Override // io.dcloud.p093js.map.amap.adapter.IFJsOverlay
    public Object getMapOverlay() {
        return this.mMapCircle;
    }

    public JsMapCircle(IWebview pWebview) {
        super(pWebview);
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void updateObject(String pStrEvent, JSONArray pJsArgs) {
        if ("setCenter".equals(pStrEvent)) {
            this.mMapCircle.setCenter(JsMapManager.getJsMapManager().getMapPoint(this.mWebview, JSONUtil.getJSONObject(pJsArgs, 0)).getMapPoint());
        } else if ("setRadius".equals(pStrEvent)) {
            this.mMapCircle.setRadius(Double.parseDouble(JSONUtil.getString(pJsArgs, 0)));
        } else if ("setStrokeColor".equals(pStrEvent)) {
            this.mMapCircle.setStrokeColor(JsMapManager.hexString2Int(JSONUtil.getString(pJsArgs, 0)));
        } else if ("setStrokeOpacity".equals(pStrEvent)) {
            this.mMapCircle.setStrokeOpacity(Float.parseFloat(JSONUtil.getString(pJsArgs, 0)));
        } else if ("setFillColor".equals(pStrEvent)) {
            this.mMapCircle.setFillColor(JsMapManager.hexString2Int(JSONUtil.getString(pJsArgs, 0)));
        } else if ("setFillOpacity".equals(pStrEvent)) {
            this.mMapCircle.setFillOpacity(Float.parseFloat(JSONUtil.getString(pJsArgs, 0)));
        } else if ("setLineWidth".equals(pStrEvent)) {
            this.mMapCircle.setLineWidth(Float.parseFloat(JSONUtil.getString(pJsArgs, 0)));
        }
        if (this.mMapView != null) {
            this.mMapView.refreshDrawableState();
        }
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void createObject(JSONArray pJsArgs) {
        this.mMapCircle = new MapCircleProxy(JsMapManager.getJsMapManager().getMapPoint(this.mWebview, JSONUtil.getJSONObject(pJsArgs, 0)).getMapPoint(), Integer.parseInt(JSONUtil.getString(pJsArgs, 1)));
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    public void onAddToMapView(DHMapView pMapView) {
        super.onAddToMapView(pMapView);
        this.mMapCircle.initMapCircle(pMapView);
    }
}
