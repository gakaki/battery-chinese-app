package com.amap.api.maps.model.animation;

import com.amap.api.maps.model.LatLng;
import com.autonavi.amap.mapcore.animation.GLTranslateAnimation;

/* JADX INFO: loaded from: classes.dex */
public class TranslateAnimation extends Animation {

    /* JADX INFO: renamed from: x */
    private double f3061x;

    /* JADX INFO: renamed from: y */
    private double f3062y;

    @Override // com.amap.api.maps.model.animation.Animation
    protected String getAnimationType() {
        return "TranslateAnimation";
    }

    public TranslateAnimation(LatLng latLng) {
        this.glAnimation = new GLTranslateAnimation(latLng);
        this.f3061x = latLng.latitude;
        this.f3062y = latLng.longitude;
    }
}
