package com.amap.api.services.core;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class LatLonPoint implements Parcelable {
    public static final Parcelable.Creator<LatLonPoint> CREATOR = new Parcelable.Creator<LatLonPoint>() { // from class: com.amap.api.services.core.LatLonPoint.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LatLonPoint createFromParcel(Parcel parcel) {
            return m4029a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LatLonPoint[] newArray(int i) {
            return m4030a(i);
        }

        /* JADX INFO: renamed from: a */
        private static LatLonPoint m4029a(Parcel parcel) {
            return new LatLonPoint(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static LatLonPoint[] m4030a(int i) {
            return new LatLonPoint[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private double f3258a;

    /* JADX INFO: renamed from: b */
    private double f3259b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public double getLatitude() {
        return this.f3258a;
    }

    public double getLongitude() {
        return this.f3259b;
    }

    public void setLatitude(double d) {
        this.f3258a = d;
    }

    public void setLongitude(double d) {
        this.f3259b = d;
    }

    public LatLonPoint(double d, double d2) {
        this.f3258a = d;
        this.f3259b = d2;
    }

    public LatLonPoint copy() {
        return new LatLonPoint(this.f3258a, this.f3259b);
    }

    public int hashCode() {
        long jDoubleToLongBits = Double.doubleToLongBits(this.f3258a);
        int i = ((int) (jDoubleToLongBits ^ (jDoubleToLongBits >>> 32))) + 31;
        long jDoubleToLongBits2 = Double.doubleToLongBits(this.f3259b);
        return (i * 31) + ((int) (jDoubleToLongBits2 ^ (jDoubleToLongBits2 >>> 32)));
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        LatLonPoint latLonPoint = (LatLonPoint) obj;
        return Double.doubleToLongBits(this.f3258a) == Double.doubleToLongBits(latLonPoint.f3258a) && Double.doubleToLongBits(this.f3259b) == Double.doubleToLongBits(latLonPoint.f3259b);
    }

    public String toString() {
        return this.f3258a + "," + this.f3259b;
    }

    protected LatLonPoint(Parcel parcel) {
        this.f3258a = parcel.readDouble();
        this.f3259b = parcel.readDouble();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeDouble(this.f3258a);
        parcel.writeDouble(this.f3259b);
    }
}
