package com.mtxny.ibms.jt808.bean;

/* JADX INFO: loaded from: classes2.dex */
public class Jt808MapLocation {
    private float accuracy;
    private double altitud;
    private float bearing;
    private double latitude;
    private double longitude;
    private float speed;
    private String time;

    public Jt808MapLocation() {
    }

    public Jt808MapLocation(double d, double d2, double d3, float f, float f2, float f3, String str) {
        this.latitude = d;
        this.longitude = d2;
        this.altitud = d3;
        this.speed = f;
        this.bearing = f2;
        this.accuracy = f3;
        this.time = str;
    }

    public double getLat() {
        return this.latitude;
    }

    public void setLat(double d) {
        this.latitude = d;
    }

    public double getLng() {
        return this.longitude;
    }

    public void setLng(double d) {
        this.longitude = d;
    }

    public double getAltitud() {
        return this.altitud;
    }

    public void setAltitud(double d) {
        this.altitud = d;
    }

    public float getSpeed() {
        return this.speed;
    }

    public void setSpeed(float f) {
        this.speed = f;
    }

    public float getBearing() {
        return this.bearing;
    }

    public void setBearing(float f) {
        this.bearing = f;
    }

    public float getAccuracy() {
        return this.accuracy;
    }

    public void setAccuracy(float f) {
        this.accuracy = f;
    }

    public String getTime() {
        return this.time;
    }

    public void setTime(String str) {
        this.time = str;
    }

    public String toString() {
        return "Jt808MapLocation{latitude=" + this.latitude + ", longitude=" + this.longitude + ", altitud=" + this.altitud + ", speed=" + this.speed + ", bearing=" + this.bearing + ", accuracy=" + this.accuracy + ", time='" + this.time + "'}";
    }
}
