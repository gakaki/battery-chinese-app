package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class PoiNavi implements Parcelable {
    public static final Parcelable.Creator<PoiNavi> CREATOR = new Parcelable.Creator<PoiNavi>() { // from class: com.amap.api.services.poisearch.PoiNavi.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ PoiNavi[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiNavi createFromParcel(Parcel parcel) {
            return m4062a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static PoiNavi m4062a(Parcel parcel) {
            return new PoiNavi(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3451a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3452b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3453c;

    /* JADX INFO: renamed from: d */
    private String f3454d;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getEnter() {
        return this.f3452b;
    }

    public LatLonPoint getExit() {
        return this.f3453c;
    }

    public String getGridCode() {
        return this.f3454d;
    }

    public String getNaviPoiID() {
        return this.f3451a;
    }

    public void setEnter(LatLonPoint latLonPoint) {
        this.f3452b = latLonPoint;
    }

    public void setExit(LatLonPoint latLonPoint) {
        this.f3453c = latLonPoint;
    }

    public void setGridCode(String str) {
        this.f3454d = str;
    }

    public void setNaviPoiID(String str) {
        this.f3451a = str;
    }

    public PoiNavi() {
    }

    public PoiNavi(String str, LatLonPoint latLonPoint, LatLonPoint latLonPoint2, String str2) {
        this.f3451a = str;
        this.f3452b = latLonPoint;
        this.f3453c = latLonPoint2;
        this.f3454d = str2;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3451a);
        parcel.writeValue(this.f3452b);
        parcel.writeValue(this.f3453c);
        parcel.writeString(this.f3454d);
    }

    public PoiNavi(Parcel parcel) {
        this.f3451a = parcel.readString();
        this.f3452b = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3453c = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3454d = parcel.readString();
    }
}
