package com.amap.api.services.core;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class LatLonSharePoint extends LatLonPoint implements Parcelable {
    public static final Parcelable.Creator<LatLonSharePoint> CREATOR = new Parcelable.Creator<LatLonSharePoint>() { // from class: com.amap.api.services.core.LatLonSharePoint.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LatLonSharePoint createFromParcel(Parcel parcel) {
            return m4031a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LatLonSharePoint[] newArray(int i) {
            return m4032a(i);
        }

        /* JADX INFO: renamed from: a */
        private static LatLonSharePoint m4031a(Parcel parcel) {
            return new LatLonSharePoint(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static LatLonSharePoint[] m4032a(int i) {
            return new LatLonSharePoint[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3260a;

    @Override // com.amap.api.services.core.LatLonPoint, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getSharePointName() {
        return this.f3260a;
    }

    public void setSharePointName(String str) {
        this.f3260a = str;
    }

    public LatLonSharePoint(double d, double d2, String str) {
        super(d, d2);
        this.f3260a = str;
    }

    protected LatLonSharePoint(Parcel parcel) {
        super(parcel);
        this.f3260a = parcel.readString();
    }

    @Override // com.amap.api.services.core.LatLonPoint, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeString(this.f3260a);
    }

    @Override // com.amap.api.services.core.LatLonPoint
    public int hashCode() {
        int iHashCode = super.hashCode() * 31;
        String str = this.f3260a;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    @Override // com.amap.api.services.core.LatLonPoint
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!super.equals(obj) || getClass() != obj.getClass()) {
            return false;
        }
        LatLonSharePoint latLonSharePoint = (LatLonSharePoint) obj;
        String str = this.f3260a;
        if (str == null) {
            if (latLonSharePoint.f3260a != null) {
                return false;
            }
        } else if (!str.equals(latLonSharePoint.f3260a)) {
            return false;
        }
        return true;
    }

    @Override // com.amap.api.services.core.LatLonPoint
    public String toString() {
        return super.toString() + "," + this.f3260a;
    }
}
