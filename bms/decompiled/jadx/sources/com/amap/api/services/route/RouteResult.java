package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class RouteResult implements Parcelable {
    public static final Parcelable.Creator<RouteResult> CREATOR = new Parcelable.Creator<RouteResult>() { // from class: com.amap.api.services.route.RouteResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteResult createFromParcel(Parcel parcel) {
            return m4126a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteResult[] newArray(int i) {
            return m4127a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RouteResult m4126a(Parcel parcel) {
            return new RouteResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RouteResult[] m4127a(int i) {
            return new RouteResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3706a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3707b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getStartPos() {
        return this.f3706a;
    }

    public LatLonPoint getTargetPos() {
        return this.f3707b;
    }

    public void setStartPos(LatLonPoint latLonPoint) {
        this.f3706a = latLonPoint;
    }

    public void setTargetPos(LatLonPoint latLonPoint) {
        this.f3707b = latLonPoint;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3706a, i);
        parcel.writeParcelable(this.f3707b, i);
    }

    public RouteResult(Parcel parcel) {
        this.f3706a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3707b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
    }

    public RouteResult() {
    }
}
