package com.amap.api.services.geocoder;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class AoiItem implements Parcelable {
    public static final Parcelable.Creator<AoiItem> CREATOR = new Parcelable.Creator<AoiItem>() { // from class: com.amap.api.services.geocoder.AoiItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ AoiItem createFromParcel(Parcel parcel) {
            return m4043a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ AoiItem[] newArray(int i) {
            return m4044a(i);
        }

        /* JADX INFO: renamed from: a */
        private static AoiItem m4043a(Parcel parcel) {
            return new AoiItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static AoiItem[] m4044a(int i) {
            return new AoiItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3336a;

    /* JADX INFO: renamed from: b */
    private String f3337b;

    /* JADX INFO: renamed from: c */
    private String f3338c;

    /* JADX INFO: renamed from: d */
    private LatLonPoint f3339d;

    /* JADX INFO: renamed from: e */
    private Float f3340e;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3338c;
    }

    public Float getAoiArea() {
        return this.f3340e;
    }

    public LatLonPoint getAoiCenterPoint() {
        return this.f3339d;
    }

    public String getAoiId() {
        return this.f3336a;
    }

    public String getAoiName() {
        return this.f3337b;
    }

    public void setAdcode(String str) {
        this.f3338c = str;
    }

    public void setArea(Float f) {
        this.f3340e = f;
    }

    public void setId(String str) {
        this.f3336a = str;
    }

    public void setLocation(LatLonPoint latLonPoint) {
        this.f3339d = latLonPoint;
    }

    public void setName(String str) {
        this.f3337b = str;
    }

    public AoiItem() {
    }

    public AoiItem(Parcel parcel) {
        this.f3336a = parcel.readString();
        this.f3337b = parcel.readString();
        this.f3338c = parcel.readString();
        this.f3339d = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3340e = Float.valueOf(parcel.readFloat());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3336a);
        parcel.writeString(this.f3337b);
        parcel.writeString(this.f3338c);
        parcel.writeParcelable(this.f3339d, i);
        parcel.writeFloat(this.f3340e.floatValue());
    }
}
