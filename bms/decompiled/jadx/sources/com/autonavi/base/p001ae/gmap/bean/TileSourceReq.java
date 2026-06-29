package com.autonavi.base.p001ae.gmap.bean;

import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: loaded from: classes.dex */
public class TileSourceReq {
    public int sourceType;

    /* JADX INFO: renamed from: x */
    public int f4414x;

    /* JADX INFO: renamed from: y */
    public int f4415y;
    public int zoom;

    public String toString() {
        return "TileSourceReq{x=" + this.f4414x + ", y=" + this.f4415y + ", zoom=" + this.zoom + ", sourceId=" + this.sourceType + Operators.BLOCK_END;
    }
}
