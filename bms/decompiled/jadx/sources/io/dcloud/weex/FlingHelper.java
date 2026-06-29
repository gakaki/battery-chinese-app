package io.dcloud.weex;

import android.content.Context;
import android.view.ViewConfiguration;

/* JADX INFO: loaded from: classes2.dex */
public class FlingHelper {
    private static float DECELERATION_RATE = (float) (Math.log(0.78d) / Math.log(0.9d));
    private static float mFlingFriction = ViewConfiguration.getScrollFriction();
    private static float mPhysicalCoeff;

    public FlingHelper(Context context) {
        mPhysicalCoeff = context.getResources().getDisplayMetrics().density * 160.0f * 386.0878f * 0.84f;
    }

    private double getSplineDeceleration(int i) {
        return Math.log((Math.abs(i) * 0.35f) / (mFlingFriction * mPhysicalCoeff));
    }

    private double getSplineDecelerationByDistance(double d) {
        double d2 = DECELERATION_RATE;
        Double.isNaN(d2);
        double d3 = mFlingFriction * mPhysicalCoeff;
        Double.isNaN(d3);
        double dLog = (d2 - 1.0d) * Math.log(d / d3);
        double d4 = DECELERATION_RATE;
        Double.isNaN(d4);
        return dLog / d4;
    }

    public double getSplineFlingDistance(int i) {
        double splineDeceleration = getSplineDeceleration(i);
        double d = DECELERATION_RATE;
        Double.isNaN(d);
        Double.isNaN(d);
        double dExp = Math.exp(splineDeceleration * (d / (d - 1.0d)));
        double d2 = mFlingFriction * mPhysicalCoeff;
        Double.isNaN(d2);
        return dExp * d2;
    }

    public int getVelocityByDistance(double d) {
        double dExp = Math.exp(getSplineDecelerationByDistance(d));
        double d2 = mFlingFriction;
        Double.isNaN(d2);
        double d3 = dExp * d2;
        double d4 = mPhysicalCoeff;
        Double.isNaN(d4);
        return Math.abs((int) ((d3 * d4) / 0.3499999940395355d));
    }
}
