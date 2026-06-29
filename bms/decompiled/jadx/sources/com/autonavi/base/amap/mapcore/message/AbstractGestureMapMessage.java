package com.autonavi.base.amap.mapcore.message;

import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.base.p001ae.gmap.AbstractMapMessage;
import com.autonavi.base.p001ae.gmap.GLMapState;

/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractGestureMapMessage extends AbstractMapMessage {
    public int anchorX;
    public int anchorY;
    private int state;
    public int width = 0;
    public int height = 0;
    public boolean isGestureScaleByMapCenter = false;
    public boolean isUseAnchor = false;

    public int getMapGestureState() {
        return this.state;
    }

    @Override // com.autonavi.base.p001ae.gmap.AbstractMapMessage
    public abstract int getType();

    public void reset() {
        this.width = 0;
        this.height = 0;
        this.state = 0;
        this.isGestureScaleByMapCenter = false;
        this.isUseAnchor = false;
        this.anchorX = 0;
        this.anchorY = 0;
    }

    public abstract void runCameraUpdate(GLMapState gLMapState);

    public void setState(int i) {
        this.state = i;
    }

    public AbstractGestureMapMessage(int i) {
        this.state = i;
    }

    protected void win2geo(GLMapState gLMapState, int i, int i2, IPoint iPoint) {
        gLMapState.screenToP20Point(i, i2, iPoint);
    }

    protected IPoint getAnchorGeoPoint(GLMapState gLMapState, int i, int i2) {
        IPoint iPointObtain = IPoint.obtain();
        gLMapState.screenToP20Point(i, i2, iPointObtain);
        return iPointObtain;
    }
}
