package com.amap.api.trace;

/* JADX INFO: loaded from: classes.dex */
public class TraceLocation {

    /* JADX INFO: renamed from: a */
    private double f3957a;

    /* JADX INFO: renamed from: b */
    private double f3958b;

    /* JADX INFO: renamed from: c */
    private float f3959c;

    /* JADX INFO: renamed from: d */
    private float f3960d;

    /* JADX INFO: renamed from: e */
    private long f3961e;

    public float getBearing() {
        return this.f3960d;
    }

    public double getLatitude() {
        return this.f3957a;
    }

    public double getLongitude() {
        return this.f3958b;
    }

    public float getSpeed() {
        return this.f3959c;
    }

    public long getTime() {
        return this.f3961e;
    }

    public void setBearing(float f) {
        this.f3960d = (int) f;
    }

    public void setSpeed(float f) {
        this.f3959c = (int) ((f * 3600.0f) / 1000.0f);
    }

    public void setTime(long j) {
        this.f3961e = j;
    }

    public TraceLocation(double d, double d2, float f, float f2, long j) {
        this.f3957a = m4180a(d);
        this.f3958b = m4180a(d2);
        this.f3959c = (int) ((f * 3600.0f) / 1000.0f);
        this.f3960d = (int) f2;
        this.f3961e = j;
    }

    public TraceLocation() {
    }

    public void setLatitude(double d) {
        this.f3957a = m4180a(d);
    }

    public void setLongitude(double d) {
        this.f3958b = m4180a(d);
    }

    /* JADX INFO: renamed from: a */
    private static double m4180a(double d) {
        double dRound = Math.round(d * 1000000.0d);
        Double.isNaN(dRound);
        return dRound / 1000000.0d;
    }

    public TraceLocation copy() {
        TraceLocation traceLocation = new TraceLocation();
        traceLocation.f3960d = this.f3960d;
        traceLocation.f3957a = this.f3957a;
        traceLocation.f3958b = this.f3958b;
        traceLocation.f3959c = this.f3959c;
        traceLocation.f3961e = this.f3961e;
        return traceLocation;
    }

    public String toString() {
        return this.f3957a + ",longtitude " + this.f3958b + ",speed " + this.f3959c + ",bearing " + this.f3960d + ",time " + this.f3961e;
    }
}
