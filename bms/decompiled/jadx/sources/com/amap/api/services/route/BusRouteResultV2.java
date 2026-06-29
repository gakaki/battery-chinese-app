package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearchV2;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusRouteResultV2 extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<BusRouteResultV2> CREATOR = new Parcelable.Creator<BusRouteResultV2>() { // from class: com.amap.api.services.route.BusRouteResultV2.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusRouteResultV2 createFromParcel(Parcel parcel) {
            return m4082a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusRouteResultV2[] newArray(int i) {
            return m4083a(i);
        }

        /* JADX INFO: renamed from: a */
        private static BusRouteResultV2 m4082a(Parcel parcel) {
            return new BusRouteResultV2(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusRouteResultV2[] m4083a(int i) {
            return new BusRouteResultV2[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3549a;

    /* JADX INFO: renamed from: b */
    private List<BusPathV2> f3550b;

    /* JADX INFO: renamed from: c */
    private RouteSearchV2.BusRouteQuery f3551c;

    /* JADX INFO: renamed from: d */
    private float f3552d;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public RouteSearchV2.BusRouteQuery getBusQuery() {
        return this.f3551c;
    }

    public float getDistance() {
        return this.f3552d;
    }

    public List<BusPathV2> getPaths() {
        return this.f3550b;
    }

    public float getTaxiCost() {
        return this.f3549a;
    }

    public void setBusQuery(RouteSearchV2.BusRouteQuery busRouteQuery) {
        this.f3551c = busRouteQuery;
    }

    public void setDistance(float f) {
        this.f3552d = f;
    }

    public void setPaths(List<BusPathV2> list) {
        this.f3550b = list;
    }

    public void setTaxiCost(float f) {
        this.f3549a = f;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3549a);
        parcel.writeTypedList(this.f3550b);
        parcel.writeParcelable(this.f3551c, i);
        parcel.writeFloat(this.f3552d);
    }

    public BusRouteResultV2(Parcel parcel) {
        super(parcel);
        this.f3550b = new ArrayList();
        this.f3549a = parcel.readFloat();
        this.f3550b = parcel.createTypedArrayList(BusPathV2.CREATOR);
        this.f3551c = (RouteSearchV2.BusRouteQuery) parcel.readParcelable(RouteSearchV2.BusRouteQuery.class.getClassLoader());
        this.f3552d = parcel.readFloat();
    }

    public BusRouteResultV2() {
        this.f3550b = new ArrayList();
    }
}
