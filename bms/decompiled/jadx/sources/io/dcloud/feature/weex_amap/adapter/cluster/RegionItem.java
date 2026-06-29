package io.dcloud.feature.weex_amap.adapter.cluster;

import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.LatLng;

/* JADX INFO: loaded from: classes2.dex */
public class RegionItem implements ClusterItem {
    private JSONObject mData;
    private String mId;
    private LatLng mLatLng;

    @Override // io.dcloud.feature.weex_amap.adapter.cluster.ClusterItem
    public JSONObject getData() {
        return this.mData;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.cluster.ClusterItem
    public String getId() {
        return this.mId;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.cluster.ClusterItem
    public LatLng getPosition() {
        return this.mLatLng;
    }

    public RegionItem(String id, LatLng latLng, JSONObject data) {
        this.mId = id;
        this.mLatLng = latLng;
        this.mData = data;
    }
}
