package io.dcloud.feature.weex_amap.adapter.cluster;

import com.alibaba.fastjson.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class CustomClusterRender implements ClusterRender {
    JSONObject mClusterData;
    String mClusterId;
    String mMarkerId;

    @Override // io.dcloud.feature.weex_amap.adapter.cluster.ClusterRender
    public String getClusterId() {
        return this.mClusterId;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.cluster.ClusterRender
    public JSONObject getMarkerData() {
        return this.mClusterData;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.cluster.ClusterRender
    public String getMarkerId() {
        return this.mMarkerId;
    }

    public CustomClusterRender(String clusterId, String markerId, JSONObject data) {
        this.mMarkerId = markerId;
        this.mClusterId = clusterId;
        this.mClusterData = data;
    }
}
