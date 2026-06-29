package io.dcloud.p093js.map.amap;

import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p093js.map.amap.adapter.DHMapView;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public abstract class JsMapObject {
    protected IWebview mWebview;
    protected DHMapView mMapView = null;
    String mUUID = null;
    String mJsId = null;

    protected abstract void createObject(JSONArray pJsArgs);

    public void onAddToMapView(DHMapView pMapView) {
        this.mMapView = pMapView;
    }

    void setJsId(String id) {
        this.mJsId = id;
    }

    void setUUID(String uuid) {
        this.mUUID = uuid;
    }

    protected abstract void updateObject(String pStrEvent, JSONArray pJsArgs);

    protected String updateObjectSYNC(String pStrEvent, JSONArray pJsArgs) {
        return null;
    }

    protected JsMapObject(IWebview pWebview) {
        this.mWebview = pWebview;
    }
}
