package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class Doorway implements Parcelable {
    public static final Parcelable.Creator<Doorway> CREATOR = new Parcelable.Creator<Doorway>() { // from class: com.amap.api.services.route.Doorway.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ Doorway[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Doorway createFromParcel(Parcel parcel) {
            return m4093a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Doorway m4093a(Parcel parcel) {
            return new Doorway(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3598a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3599b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getLatLonPoint() {
        return this.f3599b;
    }

    public String getName() {
        return this.f3598a;
    }

    public void setLatLonPoint(LatLonPoint latLonPoint) {
        this.f3599b = latLonPoint;
    }

    public void setName(String str) {
        this.f3598a = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3598a);
        parcel.writeParcelable(this.f3599b, i);
    }

    public Doorway(Parcel parcel) {
        this.f3598a = parcel.readString();
        this.f3599b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
    }

    public Doorway() {
    }
}
