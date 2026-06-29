package com.amap.api.services.geocoder;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public final class StreetNumber implements Parcelable {
    public static final Parcelable.Creator<StreetNumber> CREATOR = new Parcelable.Creator<StreetNumber>() { // from class: com.amap.api.services.geocoder.StreetNumber.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ StreetNumber[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ StreetNumber createFromParcel(Parcel parcel) {
            return m4050a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static StreetNumber m4050a(Parcel parcel) {
            return new StreetNumber(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3392a;

    /* JADX INFO: renamed from: b */
    private String f3393b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3394c;

    /* JADX INFO: renamed from: d */
    private String f3395d;

    /* JADX INFO: renamed from: e */
    private float f3396e;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String getDirection() {
        return this.f3395d;
    }

    public final float getDistance() {
        return this.f3396e;
    }

    public final LatLonPoint getLatLonPoint() {
        return this.f3394c;
    }

    public final String getNumber() {
        return this.f3393b;
    }

    public final String getStreet() {
        return this.f3392a;
    }

    public final void setDirection(String str) {
        this.f3395d = str;
    }

    public final void setDistance(float f) {
        this.f3396e = f;
    }

    public final void setLatLonPoint(LatLonPoint latLonPoint) {
        this.f3394c = latLonPoint;
    }

    public final void setNumber(String str) {
        this.f3393b = str;
    }

    public final void setStreet(String str) {
        this.f3392a = str;
    }

    /* synthetic */ StreetNumber(Parcel parcel, byte b) {
        this(parcel);
    }

    public StreetNumber() {
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3392a);
        parcel.writeString(this.f3393b);
        parcel.writeValue(this.f3394c);
        parcel.writeString(this.f3395d);
        parcel.writeFloat(this.f3396e);
    }

    private StreetNumber(Parcel parcel) {
        this.f3392a = parcel.readString();
        this.f3393b = parcel.readString();
        this.f3394c = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3395d = parcel.readString();
        this.f3396e = parcel.readFloat();
    }
}
