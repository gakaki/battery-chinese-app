package io.dcloud.feature.weex_amap.adapter;

import android.content.Context;
import android.graphics.Bitmap;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.AMap;
import com.amap.api.maps.TextureMapView;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Marker;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.UniSDKInstance;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.cluster.Cluster;
import io.dcloud.feature.weex_amap.adapter.cluster.ClusterItem;
import io.dcloud.feature.weex_amap.adapter.cluster.ClusterOverlay;
import io.dcloud.feature.weex_amap.adapter.cluster.CustomClusterRender;
import io.dcloud.feature.weex_amap.adapter.cluster.OnClusterClickListener;
import io.dcloud.feature.weex_amap.adapter.cluster.OnClusterCreateListener;
import io.dcloud.feature.weex_amap.adapter.cluster.RegionItem;
import io.dcloud.feature.weex_amap.adapter.marker.IUniMarker;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class WXMapView extends TextureMapView implements AMap.OnCameraChangeListener, AMap.OnMarkerClickListener {
    private ArrayList<AMap.OnCameraChangeListener> mCameraChangeListeners;
    private ClusterOverlay mClusterOverlay;
    private String mCoverViewCalloutComponetRef;
    private UniSDKInstance mInstance;
    private ArrayList<AMap.OnMarkerClickListener> mMarkerClickListeners;
    private Bitmap transparentBitmap;

    public ClusterOverlay getClusterOverlay() {
        return this.mClusterOverlay;
    }

    public String getCoverViewCalloutComponetRef() {
        return this.mCoverViewCalloutComponetRef;
    }

    public Bitmap getTransparentBitmap() {
        return this.transparentBitmap;
    }

    public UniSDKInstance getUniSDKInstance() {
        return this.mInstance;
    }

    public void setCoverViewCalloutComponetRef(String coverViewCalloutComponetRef) {
        this.mCoverViewCalloutComponetRef = coverViewCalloutComponetRef;
    }

    public WXMapView(Context context, UniSDKInstance instance) {
        super(context);
        this.mInstance = instance;
        this.transparentBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
    }

    public void createClusterOverlay(JSONObject data) {
        int realPxByWidth2 = WXViewUtils.getRealPxByWidth2(data.containsKey("gridSize") ? UniUtils.getInteger(data.get("gridSize"), 60).intValue() : 60, this.mInstance.getInstanceViewPortWidthWithFloat());
        boolean booleanValue = data.containsKey("enableDefaultStyle") ? data.getBooleanValue("enableDefaultStyle") : true;
        boolean booleanValue2 = data.containsKey("zoomOnClick") ? data.getBooleanValue("zoomOnClick") : true;
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay == null) {
            this.mClusterOverlay = new ClusterOverlay(this, this.mInstance, realPxByWidth2, booleanValue, booleanValue2, getContext());
        } else {
            clusterOverlay.updateClusterOverlay(realPxByWidth2, booleanValue, booleanValue2);
        }
    }

    public void addCluster(JSONArray markers) {
        ArrayList<ClusterItem> arrayList = new ArrayList<>();
        for (int i = 0; i < markers.size(); i++) {
            JSONObject jSONObject = markers.getJSONObject(i);
            String strValueOf = String.valueOf(jSONObject.hashCode());
            if (jSONObject.containsKey("id")) {
                strValueOf = jSONObject.getString("id");
            }
            if (jSONObject.getBooleanValue(Constant.JSONKEY.JOIN_CLUSTER)) {
                LatLng latLngCrateLatLng = MapResourceUtils.crateLatLng(jSONObject);
                if (latLngCrateLatLng != null) {
                    arrayList.add(new RegionItem(strValueOf, latLngCrateLatLng, jSONObject));
                }
            } else if (jSONObject.containsKey("clusterId")) {
                this.mClusterOverlay.setClusterRenderer(new CustomClusterRender(jSONObject.getString("clusterId"), strValueOf, jSONObject));
            }
        }
        if (arrayList.size() > 0) {
            ClusterOverlay clusterOverlay = this.mClusterOverlay;
            if (clusterOverlay == null) {
                createClusterOverlay(new JSONObject());
            } else {
                clusterOverlay.addClusterItems(arrayList);
            }
        }
    }

    public void removeCluster(JSONArray markerIds) {
        if (this.mClusterOverlay == null || markerIds.size() <= 0) {
            return;
        }
        this.mClusterOverlay.removeClusterItems(markerIds);
    }

    public JSONObject getClusterInfo(Cluster cluster) {
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay != null) {
            return clusterOverlay.getClusterInfo(cluster);
        }
        return new JSONObject();
    }

    public void setClusterClickListener(OnClusterClickListener listener) {
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay != null) {
            clusterOverlay.setOnClusterClickListener(listener);
        }
    }

    public void setClusterCreateListener(OnClusterCreateListener listener) {
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay != null) {
            clusterOverlay.setClusterCreateListener(listener);
        }
    }

    public void clearCluster() {
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay != null) {
            clusterOverlay.reset();
        }
    }

    public void destroy() {
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay != null) {
            clusterOverlay.onDestroy();
        }
        super.onDestroy();
        this.transparentBitmap.recycle();
        ArrayList<AMap.OnCameraChangeListener> arrayList = this.mCameraChangeListeners;
        if (arrayList != null) {
            arrayList.clear();
        }
        ArrayList<AMap.OnCameraChangeListener> arrayList2 = this.mCameraChangeListeners;
        if (arrayList2 != null) {
            arrayList2.clear();
        }
    }

    public List<IUniMarker> getClusterAddMarkers() {
        ClusterOverlay clusterOverlay = this.mClusterOverlay;
        if (clusterOverlay != null) {
            return clusterOverlay.getClusterAddMarkers();
        }
        return null;
    }

    public void addCameraChangeListener(AMap.OnCameraChangeListener cameraChangeListener) {
        if (this.mCameraChangeListeners == null) {
            this.mCameraChangeListeners = new ArrayList<>();
        }
        if (this.mCameraChangeListeners.contains(cameraChangeListener)) {
            return;
        }
        this.mCameraChangeListeners.add(cameraChangeListener);
    }

    public void addMarkerClickListener(AMap.OnMarkerClickListener markerClickListener) {
        if (this.mMarkerClickListeners == null) {
            this.mMarkerClickListeners = new ArrayList<>();
        }
        if (this.mMarkerClickListeners.contains(markerClickListener)) {
            return;
        }
        this.mMarkerClickListeners.add(markerClickListener);
    }

    @Override // com.amap.api.maps.AMap.OnCameraChangeListener
    public void onCameraChange(CameraPosition cameraPosition) {
        ArrayList<AMap.OnCameraChangeListener> arrayList = this.mCameraChangeListeners;
        if (arrayList != null) {
            Iterator<AMap.OnCameraChangeListener> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().onCameraChange(cameraPosition);
            }
        }
    }

    @Override // com.amap.api.maps.AMap.OnCameraChangeListener
    public void onCameraChangeFinish(CameraPosition cameraPosition) {
        ArrayList<AMap.OnCameraChangeListener> arrayList = this.mCameraChangeListeners;
        if (arrayList != null) {
            Iterator<AMap.OnCameraChangeListener> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().onCameraChangeFinish(cameraPosition);
            }
        }
    }

    @Override // com.amap.api.maps.AMap.OnMarkerClickListener
    public boolean onMarkerClick(Marker marker) {
        ArrayList<AMap.OnMarkerClickListener> arrayList = this.mMarkerClickListeners;
        if (arrayList == null) {
            return false;
        }
        Iterator<AMap.OnMarkerClickListener> it = arrayList.iterator();
        while (it.hasNext()) {
            if (it.next().onMarkerClick(marker)) {
                return true;
            }
        }
        return false;
    }
}
