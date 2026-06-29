package com.amap.api.location;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class DPoint implements Parcelable {
    public static final Parcelable.Creator<DPoint> CREATOR = new Parcelable.Creator<DPoint>() { // from class: com.amap.api.location.DPoint.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DPoint createFromParcel(Parcel parcel) {
            return m3800a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DPoint[] newArray(int i) {
            return m3801a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DPoint m3800a(Parcel parcel) {
            return new DPoint(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DPoint[] m3801a(int i) {
            return new DPoint[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private double f2960a;

    /* JADX INFO: renamed from: b */
    private double f2961b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public double getLatitude() {
        return this.f2961b;
    }

    public double getLongitude() {
        return this.f2960a;
    }

    public void setLatitude(double d) {
        if (d > 90.0d) {
            d = 90.0d;
        }
        if (d < -90.0d) {
            d = -90.0d;
        }
        this.f2961b = d;
    }

    public void setLongitude(double d) {
        if (d > 180.0d) {
            d = 180.0d;
        }
        if (d < -180.0d) {
            d = -180.0d;
        }
        this.f2960a = d;
    }

    public DPoint() {
        this.f2960a = 0.0d;
        this.f2961b = 0.0d;
    }

    public DPoint(double d, double d2) {
        this.f2960a = 0.0d;
        this.f2961b = 0.0d;
        d2 = d2 > 180.0d ? 180.0d : d2;
        d2 = d2 < -180.0d ? -180.0d : d2;
        d = d > 90.0d ? 90.0d : d;
        d = d < -90.0d ? -90.0d : d;
        this.f2960a = d2;
        this.f2961b = d;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof DPoint)) {
            return false;
        }
        DPoint dPoint = (DPoint) obj;
        return this.f2961b == dPoint.f2961b && this.f2960a == dPoint.f2960a;
    }

    public int hashCode() {
        return Double.valueOf((this.f2961b + this.f2960a) * 1000000.0d).intValue();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeDouble(this.f2960a);
        parcel.writeDouble(this.f2961b);
    }

    protected DPoint(Parcel parcel) {
        this.f2960a = 0.0d;
        this.f2961b = 0.0d;
        this.f2960a = parcel.readDouble();
        this.f2961b = parcel.readDouble();
    }
}
