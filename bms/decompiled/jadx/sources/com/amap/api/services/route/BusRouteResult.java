package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusRouteResult extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<BusRouteResult> CREATOR = new Parcelable.Creator<BusRouteResult>() { // from class: com.amap.api.services.route.BusRouteResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusRouteResult createFromParcel(Parcel parcel) {
            return m4080a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusRouteResult[] newArray(int i) {
            return m4081a(i);
        }

        /* JADX INFO: renamed from: a */
        private static BusRouteResult m4080a(Parcel parcel) {
            return new BusRouteResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusRouteResult[] m4081a(int i) {
            return new BusRouteResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3546a;

    /* JADX INFO: renamed from: b */
    private List<BusPath> f3547b;

    /* JADX INFO: renamed from: c */
    private RouteSearch.BusRouteQuery f3548c;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public RouteSearch.BusRouteQuery getBusQuery() {
        return this.f3548c;
    }

    public List<BusPath> getPaths() {
        return this.f3547b;
    }

    public float getTaxiCost() {
        return this.f3546a;
    }

    public void setBusQuery(RouteSearch.BusRouteQuery busRouteQuery) {
        this.f3548c = busRouteQuery;
    }

    public void setPaths(List<BusPath> list) {
        this.f3547b = list;
    }

    public void setTaxiCost(float f) {
        this.f3546a = f;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3546a);
        parcel.writeTypedList(this.f3547b);
        parcel.writeParcelable(this.f3548c, i);
    }

    public BusRouteResult(Parcel parcel) {
        super(parcel);
        this.f3547b = new ArrayList();
        this.f3546a = parcel.readFloat();
        this.f3547b = parcel.createTypedArrayList(BusPath.CREATOR);
        this.f3548c = (RouteSearch.BusRouteQuery) parcel.readParcelable(RouteSearch.BusRouteQuery.class.getClassLoader());
    }

    public BusRouteResult() {
        this.f3547b = new ArrayList();
    }
}
