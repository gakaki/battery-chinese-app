package com.amap.api.col.p1093sl;

import android.util.Pair;
import com.autonavi.amap.api.mapcore.IGLMapState;
import com.autonavi.amap.mapcore.AbstractCameraUpdateMessage;
import com.autonavi.amap.mapcore.IPoint;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ai */
/* JADX INFO: compiled from: AbstractCameraBoundsMessage.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0501ai extends AbstractCameraUpdateMessage {
    @Override // com.autonavi.amap.mapcore.AbstractCameraUpdateMessage
    public final void mergeCameraUpdateDelegate(AbstractCameraUpdateMessage abstractCameraUpdateMessage) {
    }

    @Override // com.autonavi.amap.mapcore.AbstractCameraUpdateMessage
    public final void runCameraUpdate(IGLMapState iGLMapState) {
        Pair<Float, IPoint> pairM1527a = C0598dy.m1527a(this, this.mapConfig);
        if (pairM1527a == null) {
            return;
        }
        iGLMapState.setMapZoomer(((Float) pairM1527a.first).floatValue());
        iGLMapState.setMapGeoCenter(((IPoint) pairM1527a.second).x, ((IPoint) pairM1527a.second).y);
        iGLMapState.setCameraDegree(0.0f);
        iGLMapState.setMapAngle(0.0f);
    }
}
