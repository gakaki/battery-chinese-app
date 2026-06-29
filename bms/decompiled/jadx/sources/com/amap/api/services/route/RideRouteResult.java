package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RideRouteResult extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<RideRouteResult> CREATOR = new Parcelable.Creator<RideRouteResult>() { // from class: com.amap.api.services.route.RideRouteResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RideRouteResult createFromParcel(Parcel parcel) {
            return m4114a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RideRouteResult[] newArray(int i) {
            return m4115a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RideRouteResult m4114a(Parcel parcel) {
            return new RideRouteResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RideRouteResult[] m4115a(int i) {
            return new RideRouteResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private List<RidePath> f3674a;

    /* JADX INFO: renamed from: b */
    private RouteSearch.RideRouteQuery f3675b;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<RidePath> getPaths() {
        return this.f3674a;
    }

    public RouteSearch.RideRouteQuery getRideQuery() {
        return this.f3675b;
    }

    public void setPaths(List<RidePath> list) {
        this.f3674a = list;
    }

    public void setRideQuery(RouteSearch.RideRouteQuery rideRouteQuery) {
        this.f3675b = rideRouteQuery;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3674a);
        parcel.writeParcelable(this.f3675b, i);
    }

    public RideRouteResult(Parcel parcel) {
        super(parcel);
        this.f3674a = new ArrayList();
        this.f3674a = parcel.createTypedArrayList(RidePath.CREATOR);
        this.f3675b = (RouteSearch.RideRouteQuery) parcel.readParcelable(RouteSearch.RideRouteQuery.class.getClassLoader());
    }

    public RideRouteResult() {
        this.f3674a = new ArrayList();
    }
}
