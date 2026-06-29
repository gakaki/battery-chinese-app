package com.amap.api.services.geocoder;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class BusinessArea implements Parcelable {
    public static final Parcelable.Creator<BusinessArea> CREATOR = new Parcelable.Creator<BusinessArea>() { // from class: com.amap.api.services.geocoder.BusinessArea.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusinessArea createFromParcel(Parcel parcel) {
            return m4045a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusinessArea[] newArray(int i) {
            return m4046a(i);
        }

        /* JADX INFO: renamed from: a */
        private static BusinessArea m4045a(Parcel parcel) {
            return new BusinessArea(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusinessArea[] m4046a(int i) {
            return new BusinessArea[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3341a;

    /* JADX INFO: renamed from: b */
    private String f3342b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getCenterPoint() {
        return this.f3341a;
    }

    public String getName() {
        return this.f3342b;
    }

    public void setCenterPoint(LatLonPoint latLonPoint) {
        this.f3341a = latLonPoint;
    }

    public void setName(String str) {
        this.f3342b = str;
    }

    public BusinessArea() {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3341a, i);
        parcel.writeString(this.f3342b);
    }

    public BusinessArea(Parcel parcel) {
        this.f3341a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3342b = parcel.readString();
    }
}
