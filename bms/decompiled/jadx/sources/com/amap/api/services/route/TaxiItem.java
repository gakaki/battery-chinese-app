package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class TaxiItem implements Parcelable {
    public static final Parcelable.Creator<TaxiItem> CREATOR = new Parcelable.Creator<TaxiItem>() { // from class: com.amap.api.services.route.TaxiItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TaxiItem createFromParcel(Parcel parcel) {
            return m4155a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TaxiItem[] newArray(int i) {
            return m4156a(i);
        }

        /* JADX INFO: renamed from: a */
        private static TaxiItem m4155a(Parcel parcel) {
            return new TaxiItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TaxiItem[] m4156a(int i) {
            return new TaxiItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3834a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3835b;

    /* JADX INFO: renamed from: c */
    private float f3836c;

    /* JADX INFO: renamed from: d */
    private float f3837d;

    /* JADX INFO: renamed from: e */
    private String f3838e;

    /* JADX INFO: renamed from: f */
    private String f3839f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getDestination() {
        return this.f3835b;
    }

    public float getDistance() {
        return this.f3836c;
    }

    public float getDuration() {
        return this.f3837d;
    }

    public LatLonPoint getOrigin() {
        return this.f3834a;
    }

    public String getmSname() {
        return this.f3838e;
    }

    public String getmTname() {
        return this.f3839f;
    }

    public void setDestination(LatLonPoint latLonPoint) {
        this.f3835b = latLonPoint;
    }

    public void setDistance(float f) {
        this.f3836c = f;
    }

    public void setDuration(float f) {
        this.f3837d = f;
    }

    public void setOrigin(LatLonPoint latLonPoint) {
        this.f3834a = latLonPoint;
    }

    public void setSname(String str) {
        this.f3838e = str;
    }

    public void setTname(String str) {
        this.f3839f = str;
    }

    public TaxiItem() {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3834a, i);
        parcel.writeParcelable(this.f3835b, i);
        parcel.writeFloat(this.f3836c);
        parcel.writeFloat(this.f3837d);
        parcel.writeString(this.f3838e);
        parcel.writeString(this.f3839f);
    }

    protected TaxiItem(Parcel parcel) {
        this.f3834a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3835b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3836c = parcel.readFloat();
        this.f3837d = parcel.readFloat();
        this.f3838e = parcel.readString();
        this.f3839f = parcel.readString();
    }
}
