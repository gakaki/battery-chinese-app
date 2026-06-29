package com.autonavi.base.p001ae.gmap.bean;

import com.amap.api.maps.model.Tile;

/* JADX INFO: loaded from: classes.dex */
public class TileReqTaskHandle {
    long nativeObj;
    int status;
    Tile tile;

    public void finish(Tile tile) {
        this.tile = tile;
    }
}
