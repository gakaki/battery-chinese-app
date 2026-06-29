package com.amap.api.maps.model.particle;

import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public class RandomVelocityBetweenTwoConstants extends VelocityGenerate {
    private Random random = new Random();

    /* JADX INFO: renamed from: x1 */
    private float f3074x1;

    /* JADX INFO: renamed from: x2 */
    private float f3075x2;

    /* JADX INFO: renamed from: y1 */
    private float f3076y1;

    /* JADX INFO: renamed from: y2 */
    private float f3077y2;

    /* JADX INFO: renamed from: z1 */
    private float f3078z1;

    /* JADX INFO: renamed from: z2 */
    private float f3079z2;

    public RandomVelocityBetweenTwoConstants(float f, float f2, float f3, float f4, float f5, float f6) {
        this.f3074x1 = f;
        this.f3076y1 = f2;
        this.f3078z1 = f3;
        this.f3075x2 = f4;
        this.f3077y2 = f5;
        this.f3079z2 = f6;
        this.type = 0;
    }

    @Override // com.amap.api.maps.model.particle.VelocityGenerate
    public float getX() {
        float fNextFloat = this.random.nextFloat();
        float f = this.f3075x2;
        float f2 = this.f3074x1;
        return (fNextFloat * (f - f2)) + f2;
    }

    @Override // com.amap.api.maps.model.particle.VelocityGenerate
    public float getY() {
        float fNextFloat = this.random.nextFloat();
        float f = this.f3077y2;
        float f2 = this.f3076y1;
        return (fNextFloat * (f - f2)) + f2;
    }

    @Override // com.amap.api.maps.model.particle.VelocityGenerate
    public float getZ() {
        float fNextFloat = this.random.nextFloat();
        float f = this.f3079z2;
        float f2 = this.f3078z1;
        return (fNextFloat * (f - f2)) + f2;
    }
}
