package com.amap.api.maps.model.particle;

import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public class RandomColorBetWeenTwoConstants extends ColorGenerate {

    /* JADX INFO: renamed from: a */
    private float f3066a;

    /* JADX INFO: renamed from: a1 */
    private float f3067a1;

    /* JADX INFO: renamed from: b */
    private float f3068b;

    /* JADX INFO: renamed from: b1 */
    private float f3069b1;

    /* JADX INFO: renamed from: g */
    private float f3070g;

    /* JADX INFO: renamed from: g1 */
    private float f3071g1;

    /* JADX INFO: renamed from: r */
    private float f3072r;

    /* JADX INFO: renamed from: r1 */
    private float f3073r1;
    private float[] color = {1.0f, 1.0f, 1.0f, 1.0f};
    private Random random = new Random();

    public RandomColorBetWeenTwoConstants(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8) {
        this.f3072r = f / 255.0f;
        this.f3070g = f2 / 255.0f;
        this.f3068b = f3 / 255.0f;
        this.f3066a = f4 / 255.0f;
        this.f3073r1 = f5 / 255.0f;
        this.f3071g1 = f6 / 255.0f;
        this.f3069b1 = f7 / 255.0f;
        this.f3067a1 = f8 / 255.0f;
        this.type = 0;
    }

    @Override // com.amap.api.maps.model.particle.ColorGenerate
    public float[] getColor() {
        float[] fArr = this.color;
        float fNextFloat = this.random.nextFloat();
        float f = this.f3073r1;
        float f2 = this.f3072r;
        fArr[0] = (fNextFloat * (f - f2)) + f2;
        float[] fArr2 = this.color;
        float fNextFloat2 = this.random.nextFloat();
        float f3 = this.f3071g1;
        float f4 = this.f3070g;
        fArr2[1] = (fNextFloat2 * (f3 - f4)) + f4;
        float[] fArr3 = this.color;
        float fNextFloat3 = this.random.nextFloat();
        float f5 = this.f3069b1;
        float f6 = this.f3068b;
        fArr3[2] = (fNextFloat3 * (f5 - f6)) + f6;
        float[] fArr4 = this.color;
        float fNextFloat4 = this.random.nextFloat();
        float f7 = this.f3067a1;
        float f8 = this.f3066a;
        fArr4[3] = (fNextFloat4 * (f7 - f8)) + f8;
        return this.color;
    }
}
