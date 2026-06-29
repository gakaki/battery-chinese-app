package com.amap.api.maps;

import com.autonavi.amap.mapcore.AbstractCameraUpdateMessage;

/* JADX INFO: loaded from: classes.dex */
public final class CameraUpdate {

    /* JADX INFO: renamed from: a */
    AbstractCameraUpdateMessage f3005a;

    public final AbstractCameraUpdateMessage getCameraUpdateFactoryDelegate() {
        return this.f3005a;
    }

    CameraUpdate(AbstractCameraUpdateMessage abstractCameraUpdateMessage) {
        this.f3005a = abstractCameraUpdateMessage;
    }
}
