package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p093js.map.amap.adapter.DHMapView;
import io.dcloud.p093js.map.amap.adapter.IFJsOverlay;
import io.dcloud.p093js.map.amap.adapter.MapPoint;
import io.dcloud.p093js.map.amap.adapter.MapRoute;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class JsMapRoute extends JsMapObject implements IFJsOverlay {
    private MapRoute mMapRoute;

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void createObject(JSONArray pJsArgs) {
    }

    @Override // io.dcloud.p093js.map.amap.adapter.IFJsOverlay
    public Object getMapOverlay() {
        return this.mMapRoute;
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void updateObject(String pStrEvent, JSONArray pJsArgs) {
    }

    public JsMapRoute(IWebview pWebview) {
        super(pWebview);
        this.mMapRoute = new MapRoute();
    }

    public void setRoute(JsMapPoint pStart, JsMapPoint pEnd) {
        this.mMapRoute.setRoute(pStart.getMapPoint(), pEnd.getMapPoint());
    }

    public void setPoint(MapPoint startp, MapPoint endp) {
        this.mMapRoute.setRoute(startp, endp);
    }

    public void setRoute(Object bdRoute) {
        this.mMapRoute.setRoute(bdRoute);
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    public void onAddToMapView(DHMapView pMapView) {
        super.onAddToMapView(pMapView);
        this.mMapRoute.initMapRoute(this.mWebview, pMapView);
    }
}
