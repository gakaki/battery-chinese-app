package io.dcloud.feature.weex_amap.adapter;

import com.taobao.weex.WXSDKInstance;

/* JADX INFO: loaded from: classes2.dex */
public class MapAbsMgr {
    protected WXSDKInstance mInstance;
    protected WXMapView mMap;

    public MapAbsMgr(WXSDKInstance instance, WXMapView map) {
        this.mInstance = instance;
        this.mMap = map;
    }
}
