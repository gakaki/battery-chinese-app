package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusStepV2 implements Parcelable {
    public static final Parcelable.Creator<BusStepV2> CREATOR = new Parcelable.Creator<BusStepV2>() { // from class: com.amap.api.services.route.BusStepV2.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ BusStepV2[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusStepV2 createFromParcel(Parcel parcel) {
            return m4085a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusStepV2 m4085a(Parcel parcel) {
            return new BusStepV2(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private RouteBusWalkItem f3559a;

    /* JADX INFO: renamed from: b */
    private List<RouteBusLineItem> f3560b;

    /* JADX INFO: renamed from: c */
    private Doorway f3561c;

    /* JADX INFO: renamed from: d */
    private Doorway f3562d;

    /* JADX INFO: renamed from: e */
    private RouteRailwayItem f3563e;

    /* JADX INFO: renamed from: f */
    private TaxiItemV2 f3564f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<RouteBusLineItem> getBusLines() {
        return this.f3560b;
    }

    public Doorway getEntrance() {
        return this.f3561c;
    }

    public Doorway getExit() {
        return this.f3562d;
    }

    public RouteRailwayItem getRailway() {
        return this.f3563e;
    }

    public TaxiItemV2 getTaxi() {
        return this.f3564f;
    }

    public RouteBusWalkItem getWalk() {
        return this.f3559a;
    }

    public void setBusLines(List<RouteBusLineItem> list) {
        this.f3560b = list;
    }

    public void setEntrance(Doorway doorway) {
        this.f3561c = doorway;
    }

    public void setExit(Doorway doorway) {
        this.f3562d = doorway;
    }

    public void setRailway(RouteRailwayItem routeRailwayItem) {
        this.f3563e = routeRailwayItem;
    }

    public void setTaxi(TaxiItemV2 taxiItemV2) {
        this.f3564f = taxiItemV2;
    }

    public void setWalk(RouteBusWalkItem routeBusWalkItem) {
        this.f3559a = routeBusWalkItem;
    }

    @Deprecated
    public RouteBusLineItem getBusLine() {
        List<RouteBusLineItem> list = this.f3560b;
        if (list == null || list.size() == 0) {
            return null;
        }
        return this.f3560b.get(0);
    }

    @Deprecated
    public void setBusLine(RouteBusLineItem routeBusLineItem) {
        List<RouteBusLineItem> list = this.f3560b;
        if (list == null) {
            return;
        }
        if (list.size() == 0) {
            this.f3560b.add(routeBusLineItem);
        }
        this.f3560b.set(0, routeBusLineItem);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3559a, i);
        parcel.writeTypedList(this.f3560b);
        parcel.writeParcelable(this.f3561c, i);
        parcel.writeParcelable(this.f3562d, i);
        parcel.writeParcelable(this.f3563e, i);
        parcel.writeParcelable(this.f3564f, i);
    }

    public BusStepV2(Parcel parcel) {
        this.f3560b = new ArrayList();
        this.f3559a = (RouteBusWalkItem) parcel.readParcelable(RouteBusWalkItem.class.getClassLoader());
        this.f3560b = parcel.createTypedArrayList(RouteBusLineItem.CREATOR);
        this.f3561c = (Doorway) parcel.readParcelable(Doorway.class.getClassLoader());
        this.f3562d = (Doorway) parcel.readParcelable(Doorway.class.getClassLoader());
        this.f3563e = (RouteRailwayItem) parcel.readParcelable(RouteRailwayItem.class.getClassLoader());
        this.f3564f = (TaxiItemV2) parcel.readParcelable(TaxiItem.class.getClassLoader());
    }

    public BusStepV2() {
        this.f3560b = new ArrayList();
    }
}
