package io.dcloud.feature.weex_amap.adapter.marker;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.Marker;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.bridge.JSCallback;
import com.taobao.weex.common.Constants;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapAbsMgr;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public class MarkerMgr extends MapAbsMgr {
    ConcurrentHashMap<String, WXMarker> mMarkerCaches;
    ConcurrentHashMap<String, WXMarker> mMarkerTemporary;

    public MarkerMgr(WXSDKInstance instance, WXMapView map) {
        super(instance, map);
        this.mMarkerCaches = new ConcurrentHashMap<>();
        this.mMarkerTemporary = new ConcurrentHashMap<>();
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x00b0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void setMarkers(JSONArray markers, boolean isClear) throws Exception {
        if (markers != null) {
            try {
                if (markers.size() > 0) {
                    this.mMarkerTemporary.clear();
                    this.mMap.addCluster(markers);
                    for (int i = 0; i < markers.size(); i++) {
                        JSONObject jSONObject = markers.getJSONObject(i);
                        if (!jSONObject.getBooleanValue(Constant.JSONKEY.JOIN_CLUSTER) && !jSONObject.containsKey("clusterId")) {
                            String strValueOf = String.valueOf(jSONObject.hashCode());
                            if (jSONObject.containsKey("id")) {
                                strValueOf = jSONObject.getString("id");
                            }
                            if (this.mMarkerCaches.containsKey(strValueOf)) {
                                WXMarker wXMarkerRemove = this.mMarkerCaches.remove(strValueOf);
                                wXMarkerRemove.updateMarkerOptions(jSONObject);
                                wXMarkerRemove.initCalloutAndLabel(this.mInstance.getContext(), this.mMap, jSONObject);
                                this.mMarkerTemporary.put(strValueOf, wXMarkerRemove);
                            } else if (this.mMarkerTemporary.containsKey(strValueOf)) {
                                WXMarker wXMarkerRemove2 = this.mMarkerTemporary.remove(strValueOf);
                                wXMarkerRemove2.updateMarkerOptions(jSONObject);
                                wXMarkerRemove2.initCalloutAndLabel(this.mInstance.getContext(), this.mMap, jSONObject);
                                this.mMarkerTemporary.put(strValueOf, wXMarkerRemove2);
                            } else {
                                this.mMarkerTemporary.put(strValueOf, new WXMarker(this.mInstance, this.mMap, jSONObject, strValueOf));
                            }
                        }
                    }
                    if (isClear) {
                        destroyMarkers(this.mMarkerCaches);
                    }
                    this.mMarkerCaches.putAll(this.mMarkerTemporary);
                } else if (isClear) {
                    destroyMarkers(this.mMarkerCaches);
                    this.mMarkerTemporary.clear();
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }

    public WXMarker getWXMarker(Marker m) {
        if (m == null) {
            return null;
        }
        Iterator<String> it = this.mMarkerCaches.keySet().iterator();
        while (it.hasNext()) {
            WXMarker wXMarker = this.mMarkerCaches.get(it.next());
            if (m.equals(wXMarker.getInstance())) {
                return wXMarker;
            }
        }
        if (this.mMap == null || this.mMap.getClusterAddMarkers() == null) {
            return null;
        }
        for (IUniMarker iUniMarker : this.mMap.getClusterAddMarkers()) {
            if (iUniMarker instanceof WXMarker) {
                WXMarker wXMarker2 = (WXMarker) iUniMarker;
                if (m.equals(wXMarker2.getInstance())) {
                    return wXMarker2;
                }
            }
        }
        return null;
    }

    public WXMarker getCalloutToWXMarker(Marker m) {
        if (m == null) {
            return null;
        }
        Iterator<String> it = this.mMarkerCaches.keySet().iterator();
        while (it.hasNext()) {
            WXMarker wXMarker = this.mMarkerCaches.get(it.next());
            if (wXMarker.getCallout() != null && m.equals(wXMarker.getCallout().getInstance())) {
                return wXMarker;
            }
        }
        if (this.mMap == null || this.mMap.getClusterAddMarkers() == null) {
            return null;
        }
        for (IUniMarker iUniMarker : this.mMap.getClusterAddMarkers()) {
            if (iUniMarker instanceof WXMarker) {
                WXMarker wXMarker2 = (WXMarker) iUniMarker;
                if (wXMarker2.getCallout() != null && m.equals(wXMarker2.getCallout().getInstance())) {
                    return wXMarker2;
                }
            }
        }
        return null;
    }

    public WXMarker getLabelToWXMarker(Marker m) {
        if (m == null) {
            return null;
        }
        Iterator<String> it = this.mMarkerCaches.keySet().iterator();
        while (it.hasNext()) {
            WXMarker wXMarker = this.mMarkerCaches.get(it.next());
            if (wXMarker.getLabel() != null && m.equals(wXMarker.getLabel().getInstance())) {
                return wXMarker;
            }
        }
        if (this.mMap == null || this.mMap.getClusterAddMarkers() == null) {
            return null;
        }
        for (IUniMarker iUniMarker : this.mMap.getClusterAddMarkers()) {
            if (iUniMarker instanceof WXMarker) {
                WXMarker wXMarker2 = (WXMarker) iUniMarker;
                if (wXMarker2.getLabel() != null && m.equals(wXMarker2.getLabel().getInstance())) {
                    return wXMarker2;
                }
            }
        }
        return null;
    }

    private void destroyMarkers(Map<String, WXMarker> markers) {
        Iterator<String> it = markers.keySet().iterator();
        while (it.hasNext()) {
            WXMarker wXMarker = markers.get(it.next());
            if (wXMarker != null) {
                wXMarker.destroy();
            }
        }
        markers.clear();
    }

    public void removeMarkers(JSONArray ids) {
        if (ids != null) {
            for (int i = 0; i < ids.size(); i++) {
                this.mMap.removeCluster(ids);
                WXMarker marker = getMarker(ids.getString(i));
                if (marker != null) {
                    marker.destroy();
                }
            }
        }
    }

    private WXMarker getMarker(String id) {
        if (this.mMarkerTemporary.containsKey(id)) {
            return this.mMarkerTemporary.get(id);
        }
        if (this.mMarkerCaches.containsKey(id)) {
            return this.mMarkerCaches.get(id);
        }
        return null;
    }

    public void destroy() {
        ConcurrentHashMap<String, WXMarker> concurrentHashMap = this.mMarkerCaches;
        if (concurrentHashMap != null) {
            Iterator<String> it = concurrentHashMap.keySet().iterator();
            while (it.hasNext()) {
                WXMarker wXMarker = this.mMarkerCaches.get(it.next());
                if (wXMarker != null) {
                    wXMarker.destroy();
                }
            }
            this.mMarkerCaches.clear();
        }
        if (this.mMap != null) {
            this.mMap.clearCluster();
        }
    }

    public void hideMarkerCallout() {
        WXMarker wXMarker;
        try {
            ConcurrentHashMap<String, WXMarker> concurrentHashMap = this.mMarkerCaches;
            if (concurrentHashMap != null) {
                Iterator<String> it = concurrentHashMap.keySet().iterator();
                while (it.hasNext()) {
                    WXMarker wXMarker2 = this.mMarkerCaches.get(it.next());
                    if (wXMarker2 != null) {
                        if (wXMarker2.getCallout() != null) {
                            if (!wXMarker2.getCallout().isAlwaysDisPlay()) {
                                wXMarker2.getCallout().setVisible(false);
                            }
                        } else if (wXMarker2.getInstance().isInfoWindowShown()) {
                            wXMarker2.getInstance().hideInfoWindow();
                        }
                    }
                }
            }
            if (this.mMap == null || this.mMap.getClusterAddMarkers() == null) {
                return;
            }
            for (IUniMarker iUniMarker : this.mMap.getClusterAddMarkers()) {
                if ((iUniMarker instanceof WXMarker) && (wXMarker = (WXMarker) iUniMarker) != null) {
                    if (wXMarker.getCallout() != null && !wXMarker.getCallout().isAlwaysDisPlay()) {
                        wXMarker.getCallout().setVisible(false);
                    } else if (wXMarker.getInstance().isInfoWindowShown()) {
                        wXMarker.getInstance().hideInfoWindow();
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    public void refreshCalloutVisible() {
        try {
            ConcurrentHashMap<String, WXMarker> concurrentHashMap = this.mMarkerCaches;
            if (concurrentHashMap != null) {
                Iterator<String> it = concurrentHashMap.keySet().iterator();
                while (it.hasNext()) {
                    WXMarker wXMarker = this.mMarkerCaches.get(it.next());
                    if (wXMarker != null && wXMarker.getCallout() != null) {
                        wXMarker.getCallout().updateVisible();
                    }
                }
            }
            if (this.mMap == null || this.mMap.getClusterAddMarkers() == null) {
                return;
            }
            for (IUniMarker iUniMarker : this.mMap.getClusterAddMarkers()) {
                if (iUniMarker instanceof WXMarker) {
                    WXMarker wXMarker2 = (WXMarker) iUniMarker;
                    if (wXMarker2.getCallout() != null) {
                        wXMarker2.getCallout().updateVisible();
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    public void translateMarker(JSONObject data, final JSCallback callback) {
        if (data != null) {
            WXMarker marker = getMarker(data.getString("markerId"));
            if (marker != null) {
                marker.translateMarker(data, callback);
                return;
            }
            return;
        }
        if (callback != null) {
            HashMap map = new HashMap();
            map.put("type", Constants.Event.FAIL);
            callback.invokeAndKeepAlive(map);
        }
    }

    public void moveAlongMarker(JSONObject data, final JSCallback callback) {
        if (data == null) {
            if (callback != null) {
                HashMap map = new HashMap();
                map.put("type", Constants.Event.FAIL);
                callback.invokeAndKeepAlive(map);
                return;
            }
            return;
        }
        WXMarker marker = getMarker(data.getString("markerId"));
        HashMap map2 = new HashMap();
        if (marker != null) {
            marker.moveAlongMarker(this.mMap, data, callback);
            return;
        }
        map2.put("type", Constants.Event.FAIL);
        if (callback != null) {
            callback.invoke(map2);
        }
    }

    public void updateMarkerCallout(String markerId) {
        WXMarker marker = getMarker(markerId);
        if (marker == null || marker.getCallout() == null) {
            return;
        }
        marker.getCallout().update();
    }
}
