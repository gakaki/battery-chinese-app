package io.dcloud.feature.weex_amap.adapter.cluster;

import com.alibaba.fastjson.JSONArray;
import com.amap.api.maps.model.LatLng;
import io.dcloud.feature.uniapp.UniSDKInstance;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import io.dcloud.feature.weex_amap.adapter.marker.IUniMarker;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class Cluster {
    private ClusterRender mClusterRender;
    private String mId;
    private LatLng mLatLng;
    private IUniMarker mMarker;
    private int oldCont = 0;
    private boolean isMultiplexing = false;
    private List<ClusterItem> mClusterItems = Collections.synchronizedList(new ArrayList());

    public LatLng getCenterLatLng() {
        return this.mLatLng;
    }

    List<ClusterItem> getClusterItems() {
        return this.mClusterItems;
    }

    public ClusterRender getClusterRender() {
        return this.mClusterRender;
    }

    public String getId() {
        return this.mId;
    }

    IUniMarker getMarker() {
        return this.mMarker;
    }

    public int getOldCont() {
        return this.oldCont;
    }

    public boolean isMultiplexing() {
        return this.isMultiplexing;
    }

    public void setClusterRender(ClusterRender render) {
        this.mClusterRender = render;
    }

    void setMarker(IUniMarker marker) {
        this.mMarker = marker;
    }

    public void setMultiplexing(boolean multiplexing) {
        this.isMultiplexing = multiplexing;
    }

    Cluster(String id, LatLng latLng) {
        this.mId = id;
        this.mLatLng = latLng;
    }

    void addClusterItem(ClusterItem clusterItem) {
        this.mClusterItems.add(clusterItem);
    }

    void removeClusterItem(ClusterItem clusterItem) {
        if (this.mClusterItems.contains(clusterItem)) {
            this.mClusterItems.remove(clusterItem);
        }
    }

    void clearClusterItems() {
        List<ClusterItem> list = this.mClusterItems;
        if (list != null) {
            this.oldCont = list.size();
            this.mClusterItems.clear();
        }
    }

    int getClusterCount() {
        return this.mClusterItems.size();
    }

    boolean isMarker() {
        return this.mClusterItems.size() == 1;
    }

    public ClusterItem getClusterItem(int index) {
        if (this.mClusterItems.size() > index) {
            return this.mClusterItems.get(index);
        }
        return null;
    }

    public JSONArray getMarkerIds() {
        JSONArray jSONArray = new JSONArray();
        synchronized (this.mClusterItems) {
            for (ClusterItem clusterItem : this.mClusterItems) {
                if (clusterItem != null) {
                    jSONArray.add(clusterItem.getId());
                }
            }
        }
        return jSONArray;
    }

    public void updateClusterForRender(WXMapView mapView, UniSDKInstance instance) {
        ClusterRender clusterRender;
        IUniMarker iUniMarker = this.mMarker;
        if (iUniMarker == null || !(iUniMarker instanceof ClusterMarker) || (clusterRender = this.mClusterRender) == null) {
            return;
        }
        ((ClusterMarker) iUniMarker).updateClusterForRender(instance, mapView, clusterRender);
    }

    public boolean isContUpdate() {
        List<ClusterItem> list = this.mClusterItems;
        return (list == null || this.oldCont == list.size()) ? false : true;
    }
}
