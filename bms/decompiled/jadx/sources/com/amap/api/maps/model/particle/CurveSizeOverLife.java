package com.amap.api.maps.model.particle;

/* JADX INFO: loaded from: classes.dex */
public class CurveSizeOverLife extends SizeOverLife {

    /* JADX INFO: renamed from: x */
    private float f3063x;

    /* JADX INFO: renamed from: y */
    private float f3064y;

    /* JADX INFO: renamed from: z */
    private float f3065z;

    @Override // com.amap.api.maps.model.particle.SizeOverLife
    public float getSizeX(float f) {
        return 0.0f;
    }

    @Override // com.amap.api.maps.model.particle.SizeOverLife
    public float getSizeY(float f) {
        return 0.0f;
    }

    @Override // com.amap.api.maps.model.particle.SizeOverLife
    public float getSizeZ(float f) {
        return 0.0f;
    }

    public CurveSizeOverLife(float f, float f2, float f3) {
        this.f3063x = f;
        this.f3064y = f2;
        this.f3065z = f3;
        this.type = 0;
    }
}
