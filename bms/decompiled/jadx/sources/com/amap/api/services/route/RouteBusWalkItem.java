package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class RouteBusWalkItem extends WalkPath implements Parcelable {
    public static final Parcelable.Creator<RouteBusWalkItem> CREATOR = new Parcelable.Creator<RouteBusWalkItem>() { // from class: com.amap.api.services.route.RouteBusWalkItem.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ RouteBusWalkItem[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteBusWalkItem createFromParcel(Parcel parcel) {
            return m4121a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RouteBusWalkItem m4121a(Parcel parcel) {
            return new RouteBusWalkItem(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3693a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3694b;

    @Override // com.amap.api.services.route.WalkPath, com.amap.api.services.route.Path, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getDestination() {
        return this.f3694b;
    }

    public LatLonPoint getOrigin() {
        return this.f3693a;
    }

    public void setDestination(LatLonPoint latLonPoint) {
        this.f3694b = latLonPoint;
    }

    public void setOrigin(LatLonPoint latLonPoint) {
        this.f3693a = latLonPoint;
    }

    @Override // com.amap.api.services.route.WalkPath, com.amap.api.services.route.Path, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeParcelable(this.f3693a, i);
        parcel.writeParcelable(this.f3694b, i);
    }

    public RouteBusWalkItem(Parcel parcel) {
        super(parcel);
        this.f3693a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3694b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
    }

    public RouteBusWalkItem() {
    }
}
