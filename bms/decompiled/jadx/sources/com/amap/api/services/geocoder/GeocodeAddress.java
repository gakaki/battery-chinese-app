package com.amap.api.services.geocoder;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public final class GeocodeAddress implements Parcelable {
    public static final Parcelable.Creator<GeocodeAddress> CREATOR = new Parcelable.Creator<GeocodeAddress>() { // from class: com.amap.api.services.geocoder.GeocodeAddress.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ GeocodeAddress[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ GeocodeAddress createFromParcel(Parcel parcel) {
            return m4047a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static GeocodeAddress m4047a(Parcel parcel) {
            return new GeocodeAddress(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3343a;

    /* JADX INFO: renamed from: b */
    private String f3344b;

    /* JADX INFO: renamed from: c */
    private String f3345c;

    /* JADX INFO: renamed from: d */
    private String f3346d;

    /* JADX INFO: renamed from: e */
    private String f3347e;

    /* JADX INFO: renamed from: f */
    private String f3348f;

    /* JADX INFO: renamed from: g */
    private String f3349g;

    /* JADX INFO: renamed from: h */
    private String f3350h;

    /* JADX INFO: renamed from: i */
    private LatLonPoint f3351i;

    /* JADX INFO: renamed from: j */
    private String f3352j;

    /* JADX INFO: renamed from: k */
    private String f3353k;

    /* JADX INFO: renamed from: l */
    private String f3354l;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String getAdcode() {
        return this.f3350h;
    }

    public final String getBuilding() {
        return this.f3349g;
    }

    public final String getCity() {
        return this.f3345c;
    }

    public final String getCountry() {
        return this.f3353k;
    }

    public final String getDistrict() {
        return this.f3346d;
    }

    public final String getFormatAddress() {
        return this.f3343a;
    }

    public final LatLonPoint getLatLonPoint() {
        return this.f3351i;
    }

    public final String getLevel() {
        return this.f3352j;
    }

    public final String getNeighborhood() {
        return this.f3348f;
    }

    public final String getPostcode() {
        return this.f3354l;
    }

    public final String getProvince() {
        return this.f3344b;
    }

    public final String getTownship() {
        return this.f3347e;
    }

    public final void setAdcode(String str) {
        this.f3350h = str;
    }

    public final void setBuilding(String str) {
        this.f3349g = str;
    }

    public final void setCity(String str) {
        this.f3345c = str;
    }

    public final void setCountry(String str) {
        this.f3353k = str;
    }

    public final void setDistrict(String str) {
        this.f3346d = str;
    }

    public final void setFormatAddress(String str) {
        this.f3343a = str;
    }

    public final void setLatLonPoint(LatLonPoint latLonPoint) {
        this.f3351i = latLonPoint;
    }

    public final void setLevel(String str) {
        this.f3352j = str;
    }

    public final void setNeighborhood(String str) {
        this.f3348f = str;
    }

    public final void setPostcode(String str) {
        this.f3354l = str;
    }

    public final void setProvince(String str) {
        this.f3344b = str;
    }

    public final void setTownship(String str) {
        this.f3347e = str;
    }

    /* synthetic */ GeocodeAddress(Parcel parcel, byte b) {
        this(parcel);
    }

    public GeocodeAddress() {
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3343a);
        parcel.writeString(this.f3344b);
        parcel.writeString(this.f3345c);
        parcel.writeString(this.f3346d);
        parcel.writeString(this.f3347e);
        parcel.writeString(this.f3348f);
        parcel.writeString(this.f3349g);
        parcel.writeString(this.f3350h);
        parcel.writeValue(this.f3351i);
        parcel.writeString(this.f3352j);
        parcel.writeString(this.f3353k);
        parcel.writeString(this.f3354l);
    }

    private GeocodeAddress(Parcel parcel) {
        this.f3343a = parcel.readString();
        this.f3344b = parcel.readString();
        this.f3345c = parcel.readString();
        this.f3346d = parcel.readString();
        this.f3347e = parcel.readString();
        this.f3348f = parcel.readString();
        this.f3349g = parcel.readString();
        this.f3350h = parcel.readString();
        this.f3351i = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3352j = parcel.readString();
        this.f3353k = parcel.readString();
        this.f3354l = parcel.readString();
    }
}
