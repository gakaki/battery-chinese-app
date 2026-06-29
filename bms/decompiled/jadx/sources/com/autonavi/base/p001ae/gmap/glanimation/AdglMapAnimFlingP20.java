package com.autonavi.base.p001ae.gmap.glanimation;

import android.os.SystemClock;
import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.base.p001ae.gmap.GLMapState;

/* JADX INFO: loaded from: classes.dex */
public class AdglMapAnimFlingP20 extends AbstractAdglAnimation {
    private boolean hasCheckParams;
    private AbstractAdglAnimationParam2V moveParam = null;
    private boolean needMove;
    private float velocityScreenX;
    private float velocityScreenY;

    public AdglMapAnimFlingP20(int i) {
        reset();
        this.duration = i;
    }

    public void reset() {
        AbstractAdglAnimationParam2V abstractAdglAnimationParam2V = this.moveParam;
        if (abstractAdglAnimationParam2V != null) {
            abstractAdglAnimationParam2V.reset();
        }
        this.velocityScreenX = 0.0f;
        this.velocityScreenY = 0.0f;
        this.needMove = false;
        this.hasCheckParams = false;
    }

    public void setPositionAndVelocity(float f, float f2) {
        this.moveParam = null;
        this.velocityScreenX = f;
        this.velocityScreenY = f2;
        AbstractAdglAnimationParam2V abstractAdglAnimationParam2V = new AbstractAdglAnimationParam2V();
        this.moveParam = abstractAdglAnimationParam2V;
        abstractAdglAnimationParam2V.setInterpolatorType(2, 1.2f);
        this.needMove = false;
        this.hasCheckParams = false;
    }

    public void commitAnimation(Object obj) {
        GLMapState gLMapState = (GLMapState) obj;
        if (gLMapState == null) {
            return;
        }
        this.hasCheckParams = false;
        this.isOver = true;
        float f = (this.velocityScreenX * this.duration) / 2000.0f;
        float f2 = (this.velocityScreenY * this.duration) / 2000.0f;
        if (Math.abs(f) != 0.0f && Math.abs(f2) != 0.0f) {
            this.isOver = false;
            IPoint iPointObtain = IPoint.obtain();
            gLMapState.getMapGeoCenter(iPointObtain);
            this.moveParam.setFromValue(iPointObtain.x, iPointObtain.y);
            float mapLenWithWin = gLMapState.getMapLenWithWin(1);
            double mapAngle = gLMapState.getMapAngle();
            Double.isNaN(mapAngle);
            double d = (mapAngle * 3.141592653589793d) / 180.0d;
            double d2 = iPointObtain.x;
            double d3 = mapLenWithWin;
            double d4 = f;
            double dCos = Math.cos(d);
            Double.isNaN(d4);
            double d5 = f2;
            double dSin = Math.sin(d);
            Double.isNaN(d5);
            Double.isNaN(d3);
            Double.isNaN(d2);
            double d6 = d2 - (((dCos * d4) - (dSin * d5)) * d3);
            double d7 = iPointObtain.y;
            double dSin2 = Math.sin(d);
            Double.isNaN(d4);
            double dCos2 = Math.cos(d);
            Double.isNaN(d5);
            Double.isNaN(d3);
            Double.isNaN(d7);
            this.moveParam.setToValue(d6, d7 - (d3 * ((dSin2 * d4) + (d5 * dCos2))));
            this.needMove = this.moveParam.needToCaculate();
            iPointObtain.recycle();
        }
        this.hasCheckParams = true;
        this.startTime = SystemClock.uptimeMillis();
    }

    @Override // com.autonavi.base.p001ae.gmap.glanimation.AbstractAdglAnimation
    public void doAnimation(Object obj) {
        GLMapState gLMapState = (GLMapState) obj;
        if (gLMapState == null) {
            return;
        }
        if (!this.hasCheckParams) {
            commitAnimation(obj);
        }
        if (this.isOver) {
            return;
        }
        this.offsetTime = SystemClock.uptimeMillis() - this.startTime;
        float f = this.offsetTime / this.duration;
        if (f > 1.0f) {
            this.isOver = true;
            f = 1.0f;
        }
        if (f < 0.0f || f > 1.0f || !this.needMove) {
            return;
        }
        this.moveParam.setNormalizedTime(f);
        gLMapState.setMapGeoCenter(this.moveParam.getCurXValue(), this.moveParam.getCurYValue());
    }
}
