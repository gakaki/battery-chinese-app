package com.amap.api.maps.model;

import android.graphics.Bitmap;
import com.autonavi.base.p001ae.gmap.gloverlay.AVectorCrossAttr;

/* JADX INFO: loaded from: classes.dex */
public class CrossOverlayOptions {

    /* JADX INFO: renamed from: a */
    AVectorCrossAttr f3023a = null;
    private Bitmap bitmapDescriptor = null;

    public AVectorCrossAttr getAttribute() {
        return this.f3023a;
    }

    public Bitmap getRes() {
        return this.bitmapDescriptor;
    }

    public CrossOverlayOptions setAttribute(AVectorCrossAttr aVectorCrossAttr) {
        this.f3023a = aVectorCrossAttr;
        return this;
    }

    public CrossOverlayOptions setRes(Bitmap bitmap) {
        this.bitmapDescriptor = bitmap;
        return this;
    }
}
