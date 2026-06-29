package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.route.RouteSearch;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TruckRouteRestult implements Parcelable {
    public static final Parcelable.Creator<TruckRouteRestult> CREATOR = new Parcelable.Creator<TruckRouteRestult>() { // from class: com.amap.api.services.route.TruckRouteRestult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TruckRouteRestult createFromParcel(Parcel parcel) {
            return m4163a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TruckRouteRestult[] newArray(int i) {
            return m4164a(i);
        }

        /* JADX INFO: renamed from: a */
        private static TruckRouteRestult m4163a(Parcel parcel) {
            return new TruckRouteRestult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TruckRouteRestult[] m4164a(int i) {
            return new TruckRouteRestult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private RouteSearch.TruckRouteQuery f3863a;

    /* JADX INFO: renamed from: b */
    private List<TruckPath> f3864b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3865c;

    /* JADX INFO: renamed from: d */
    private LatLonPoint f3866d;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<TruckPath> getPaths() {
        return this.f3864b;
    }

    public LatLonPoint getStartPos() {
        return this.f3865c;
    }

    public LatLonPoint getTargetPos() {
        return this.f3866d;
    }

    public RouteSearch.TruckRouteQuery getTruckQuery() {
        return this.f3863a;
    }

    public void setPaths(List<TruckPath> list) {
        this.f3864b = list;
    }

    public void setStartPos(LatLonPoint latLonPoint) {
        this.f3865c = latLonPoint;
    }

    public void setTargetPos(LatLonPoint latLonPoint) {
        this.f3866d = latLonPoint;
    }

    public void setTruckQuery(RouteSearch.TruckRouteQuery truckRouteQuery) {
        this.f3863a = truckRouteQuery;
    }

    public TruckRouteRestult() {
    }

    protected TruckRouteRestult(Parcel parcel) {
        this.f3864b = parcel.createTypedArrayList(TruckPath.CREATOR);
        this.f3865c = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3866d = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeTypedList(this.f3864b);
        parcel.writeParcelable(this.f3865c, i);
        parcel.writeParcelable(this.f3866d, i);
    }
}
