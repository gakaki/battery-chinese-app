package com.amap.api.services.routepoisearch;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class RoutePOIItem implements Parcelable {
    public static final Parcelable.Creator<RoutePOIItem> CREATOR = new Parcelable.Creator<RoutePOIItem>() { // from class: com.amap.api.services.routepoisearch.RoutePOIItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RoutePOIItem createFromParcel(Parcel parcel) {
            return m4173a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RoutePOIItem[] newArray(int i) {
            return m4174a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RoutePOIItem m4173a(Parcel parcel) {
            return new RoutePOIItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RoutePOIItem[] m4174a(int i) {
            return new RoutePOIItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3894a;

    /* JADX INFO: renamed from: b */
    private String f3895b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3896c;

    /* JADX INFO: renamed from: d */
    private float f3897d;

    /* JADX INFO: renamed from: e */
    private float f3898e;

    /* JADX INFO: renamed from: f */
    private String f3899f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getCPID() {
        return this.f3899f;
    }

    public float getDistance() {
        return this.f3897d;
    }

    public float getDuration() {
        return this.f3898e;
    }

    public String getID() {
        return this.f3894a;
    }

    public LatLonPoint getPoint() {
        return this.f3896c;
    }

    public String getTitle() {
        return this.f3895b;
    }

    public void setCPID(String str) {
        this.f3899f = str;
    }

    public void setDistance(float f) {
        this.f3897d = f;
    }

    public void setDuration(float f) {
        this.f3898e = f;
    }

    public void setID(String str) {
        this.f3894a = str;
    }

    public void setPoint(LatLonPoint latLonPoint) {
        this.f3896c = latLonPoint;
    }

    public void setTitle(String str) {
        this.f3895b = str;
    }

    public RoutePOIItem() {
    }

    protected RoutePOIItem(Parcel parcel) {
        this.f3894a = parcel.readString();
        this.f3895b = parcel.readString();
        this.f3896c = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3897d = parcel.readFloat();
        this.f3898e = parcel.readFloat();
        this.f3899f = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3894a);
        parcel.writeString(this.f3895b);
        parcel.writeParcelable(this.f3896c, i);
        parcel.writeFloat(this.f3897d);
        parcel.writeFloat(this.f3898e);
        parcel.writeString(this.f3899f);
    }
}
