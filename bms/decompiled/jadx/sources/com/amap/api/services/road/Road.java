package com.amap.api.services.road;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class Road implements Parcelable {
    public static final Parcelable.Creator<Road> CREATOR = new Parcelable.Creator<Road>() { // from class: com.amap.api.services.road.Road.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ Road[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Road createFromParcel(Parcel parcel) {
            return m4077a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Road m4077a(Parcel parcel) {
            return new Road(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3530a;

    /* JADX INFO: renamed from: b */
    private String f3531b;

    /* JADX INFO: renamed from: c */
    private String f3532c;

    /* JADX INFO: renamed from: d */
    private float f3533d;

    /* JADX INFO: renamed from: e */
    private String f3534e;

    /* JADX INFO: renamed from: f */
    private LatLonPoint f3535f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getCenterPoint() {
        return this.f3535f;
    }

    public String getCityCode() {
        return this.f3532c;
    }

    public String getId() {
        return this.f3530a;
    }

    public String getName() {
        return this.f3531b;
    }

    public float getRoadWidth() {
        return this.f3533d;
    }

    public String getType() {
        return this.f3534e;
    }

    public void setCenterPoint(LatLonPoint latLonPoint) {
        this.f3535f = latLonPoint;
    }

    public void setCityCode(String str) {
        this.f3532c = str;
    }

    public void setId(String str) {
        this.f3530a = str;
    }

    public void setName(String str) {
        this.f3531b = str;
    }

    public void setRoadWidth(float f) {
        this.f3533d = f;
    }

    public void setType(String str) {
        this.f3534e = str;
    }

    public Road() {
    }

    public Road(String str, String str2) {
        this.f3530a = str;
        this.f3531b = str2;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3530a);
        parcel.writeString(this.f3531b);
        parcel.writeString(this.f3532c);
        parcel.writeFloat(this.f3533d);
        parcel.writeString(this.f3534e);
        parcel.writeValue(this.f3535f);
    }

    protected Road(Parcel parcel) {
        this.f3530a = parcel.readString();
        this.f3531b = parcel.readString();
        this.f3532c = parcel.readString();
        this.f3533d = parcel.readFloat();
        this.f3534e = parcel.readString();
        this.f3535f = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
    }
}
