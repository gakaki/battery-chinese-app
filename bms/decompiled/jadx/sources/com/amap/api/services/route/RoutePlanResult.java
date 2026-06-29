package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class RoutePlanResult implements Parcelable {
    public static final Parcelable.Creator<RoutePlanResult> CREATOR = new Parcelable.Creator<RoutePlanResult>() { // from class: com.amap.api.services.route.RoutePlanResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RoutePlanResult createFromParcel(Parcel parcel) {
            return m4122a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RoutePlanResult[] newArray(int i) {
            return m4123a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RoutePlanResult m4122a(Parcel parcel) {
            return new RoutePlanResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RoutePlanResult[] m4123a(int i) {
            return new RoutePlanResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3695a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3696b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getStartPos() {
        return this.f3695a;
    }

    public LatLonPoint getTargetPos() {
        return this.f3696b;
    }

    public void setStartPos(LatLonPoint latLonPoint) {
        this.f3695a = latLonPoint;
    }

    public void setTargetPos(LatLonPoint latLonPoint) {
        this.f3696b = latLonPoint;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3695a, i);
        parcel.writeParcelable(this.f3696b, i);
    }

    public RoutePlanResult(Parcel parcel) {
        this.f3695a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3696b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
    }

    public RoutePlanResult() {
    }
}
