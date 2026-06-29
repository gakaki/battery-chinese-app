package com.amap.api.services.geocoder;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public final class RegeocodeRoad implements Parcelable {
    public static final Parcelable.Creator<RegeocodeRoad> CREATOR = new Parcelable.Creator<RegeocodeRoad>() { // from class: com.amap.api.services.geocoder.RegeocodeRoad.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ RegeocodeRoad[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RegeocodeRoad createFromParcel(Parcel parcel) {
            return m4049a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RegeocodeRoad m4049a(Parcel parcel) {
            return new RegeocodeRoad(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3387a;

    /* JADX INFO: renamed from: b */
    private String f3388b;

    /* JADX INFO: renamed from: c */
    private float f3389c;

    /* JADX INFO: renamed from: d */
    private String f3390d;

    /* JADX INFO: renamed from: e */
    private LatLonPoint f3391e;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String getDirection() {
        return this.f3390d;
    }

    public final float getDistance() {
        return this.f3389c;
    }

    public final String getId() {
        return this.f3387a;
    }

    public final LatLonPoint getLatLngPoint() {
        return this.f3391e;
    }

    public final String getName() {
        return this.f3388b;
    }

    public final void setDirection(String str) {
        this.f3390d = str;
    }

    public final void setDistance(float f) {
        this.f3389c = f;
    }

    public final void setId(String str) {
        this.f3387a = str;
    }

    public final void setLatLngPoint(LatLonPoint latLonPoint) {
        this.f3391e = latLonPoint;
    }

    public final void setName(String str) {
        this.f3388b = str;
    }

    /* synthetic */ RegeocodeRoad(Parcel parcel, byte b) {
        this(parcel);
    }

    public RegeocodeRoad() {
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3387a);
        parcel.writeString(this.f3388b);
        parcel.writeFloat(this.f3389c);
        parcel.writeString(this.f3390d);
        parcel.writeValue(this.f3391e);
    }

    private RegeocodeRoad(Parcel parcel) {
        this.f3387a = parcel.readString();
        this.f3388b = parcel.readString();
        this.f3389c = parcel.readFloat();
        this.f3390d = parcel.readString();
        this.f3391e = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
    }
}
