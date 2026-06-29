package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p093js.map.amap.adapter.DHMapView;
import io.dcloud.p093js.map.amap.adapter.MapSearch;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
class JsMapSearch extends JsMapObject {
    private MapSearch mMapSearch;

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void createObject(JSONArray pJsArgs) {
    }

    public JsMapSearch(IWebview pWebview) {
        super(pWebview);
        this.mMapSearch = new MapSearch(pWebview);
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    void setUUID(String uuid) {
        super.setUUID(uuid);
        this.mMapSearch.mCallbackId = this.mUUID;
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    protected void updateObject(String pStrEvent, JSONArray pJsArgs) {
        Object string;
        Object string2;
        Object string3;
        Object string4;
        Object string5;
        Object string6;
        try {
            if ("setPageCapacity".equals(pStrEvent)) {
                this.mMapSearch.setPageCapacity(pJsArgs.getString(0));
                return;
            }
            if ("poiSearchInCity".equals(pStrEvent)) {
                this.mMapSearch.poiSearchInCity(pJsArgs.getString(0), pJsArgs.getString(1), pJsArgs.getString(2));
                return;
            }
            if ("poiSearchNearBy".equals(pStrEvent)) {
                this.mMapSearch.poiSearchNearBy(pJsArgs.getString(0), JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(1)).getMapPoint(), pJsArgs.getString(2), pJsArgs.getString(3));
                return;
            }
            if ("poiSearchInbounds".equals(pStrEvent)) {
                this.mMapSearch.poiSearchInbounds(pJsArgs.getString(0), JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(1)).getMapPoint(), JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(2)).getMapPoint(), pJsArgs.getString(3));
                return;
            }
            if ("setTransitPolicy".equals(pStrEvent)) {
                this.mMapSearch.setTransitPolicy(pJsArgs.getString(0));
                return;
            }
            if ("setDrivingPolicy".equals(pStrEvent)) {
                this.mMapSearch.setDrivingPolicy(pJsArgs.getString(0));
                return;
            }
            if ("transitSearch".equals(pStrEvent)) {
                if (pJsArgs.get(0) instanceof JSONObject) {
                    string5 = JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(0)).getMapPoint();
                } else {
                    string5 = pJsArgs.getString(0);
                }
                if (pJsArgs.get(1) instanceof JSONObject) {
                    string6 = JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(1)).getMapPoint();
                } else {
                    string6 = pJsArgs.getString(1);
                }
                this.mMapSearch.transitSearch(string5, string6, pJsArgs.getString(2));
                return;
            }
            if ("drivingSearch".equals(pStrEvent)) {
                if (pJsArgs.get(0) instanceof JSONObject) {
                    string3 = JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(0)).getMapPoint();
                } else {
                    string3 = pJsArgs.getString(0);
                }
                if (pJsArgs.get(2) instanceof JSONObject) {
                    string4 = JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(2)).getMapPoint();
                } else {
                    string4 = pJsArgs.getString(2);
                }
                this.mMapSearch.drivingSearch(string3, pJsArgs.getString(1), string4, pJsArgs.getString(3));
                return;
            }
            if ("walkingSearch".equals(pStrEvent)) {
                if (pJsArgs.get(0) instanceof JSONObject) {
                    string = JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(0)).getMapPoint();
                } else {
                    string = pJsArgs.getString(0);
                }
                if (pJsArgs.get(2) instanceof JSONObject) {
                    string2 = JsMapManager.getJsMapManager().getMapPoint(this.mWebview, pJsArgs.getJSONObject(2)).getMapPoint();
                } else {
                    string2 = pJsArgs.getString(2);
                }
                this.mMapSearch.walkingSearch(string, pJsArgs.getString(1), string2, pJsArgs.getString(3));
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }

    @Override // io.dcloud.p093js.map.amap.JsMapObject
    public void onAddToMapView(DHMapView pMapView) {
        super.onAddToMapView(pMapView);
        this.mMapSearch.setMapView(pMapView);
    }
}
