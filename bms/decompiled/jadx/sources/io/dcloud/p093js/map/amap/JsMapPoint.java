package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p093js.map.amap.adapter.MapPoint;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
class JsMapPoint extends JsMapObject {
    private MapPoint mMapPoint;

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void createObject(JSONArray pJsArgs) {
    }

    public MapPoint getMapPoint() {
        return this.mMapPoint;
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void updateObject(String pStrEvent, JSONArray pJsArgs) {
    }

    public JsMapPoint(IWebview pWebview, String pLatitude, String pLongitude) {
        super(pWebview);
        this.mMapPoint = new MapPoint(pLatitude, pLongitude);
    }
}
