package com.amap.api.maps.model.particle;

/* JADX INFO: loaded from: classes.dex */
public class ConstantRotationOverLife extends RotationOverLife {
    private float rotate;

    @Override // com.amap.api.maps.model.particle.RotationOverLife
    public float getRotate() {
        return this.rotate;
    }

    public ConstantRotationOverLife(float f) {
        this.rotate = f;
        this.type = 0;
    }
}
