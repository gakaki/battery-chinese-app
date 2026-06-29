package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusStep implements Parcelable {
    public static final Parcelable.Creator<BusStep> CREATOR = new Parcelable.Creator<BusStep>() { // from class: com.amap.api.services.route.BusStep.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ BusStep[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusStep createFromParcel(Parcel parcel) {
            return m4084a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusStep m4084a(Parcel parcel) {
            return new BusStep(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private RouteBusWalkItem f3553a;

    /* JADX INFO: renamed from: b */
    private List<RouteBusLineItem> f3554b;

    /* JADX INFO: renamed from: c */
    private Doorway f3555c;

    /* JADX INFO: renamed from: d */
    private Doorway f3556d;

    /* JADX INFO: renamed from: e */
    private RouteRailwayItem f3557e;

    /* JADX INFO: renamed from: f */
    private TaxiItem f3558f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<RouteBusLineItem> getBusLines() {
        return this.f3554b;
    }

    public Doorway getEntrance() {
        return this.f3555c;
    }

    public Doorway getExit() {
        return this.f3556d;
    }

    public RouteRailwayItem getRailway() {
        return this.f3557e;
    }

    public TaxiItem getTaxi() {
        return this.f3558f;
    }

    public RouteBusWalkItem getWalk() {
        return this.f3553a;
    }

    public void setBusLines(List<RouteBusLineItem> list) {
        this.f3554b = list;
    }

    public void setEntrance(Doorway doorway) {
        this.f3555c = doorway;
    }

    public void setExit(Doorway doorway) {
        this.f3556d = doorway;
    }

    public void setRailway(RouteRailwayItem routeRailwayItem) {
        this.f3557e = routeRailwayItem;
    }

    public void setTaxi(TaxiItem taxiItem) {
        this.f3558f = taxiItem;
    }

    public void setWalk(RouteBusWalkItem routeBusWalkItem) {
        this.f3553a = routeBusWalkItem;
    }

    @Deprecated
    public RouteBusLineItem getBusLine() {
        List<RouteBusLineItem> list = this.f3554b;
        if (list == null || list.size() == 0) {
            return null;
        }
        return this.f3554b.get(0);
    }

    @Deprecated
    public void setBusLine(RouteBusLineItem routeBusLineItem) {
        List<RouteBusLineItem> list = this.f3554b;
        if (list == null) {
            return;
        }
        if (list.size() == 0) {
            this.f3554b.add(routeBusLineItem);
        }
        this.f3554b.set(0, routeBusLineItem);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3553a, i);
        parcel.writeTypedList(this.f3554b);
        parcel.writeParcelable(this.f3555c, i);
        parcel.writeParcelable(this.f3556d, i);
        parcel.writeParcelable(this.f3557e, i);
        parcel.writeParcelable(this.f3558f, i);
    }

    public BusStep(Parcel parcel) {
        this.f3554b = new ArrayList();
        this.f3553a = (RouteBusWalkItem) parcel.readParcelable(RouteBusWalkItem.class.getClassLoader());
        this.f3554b = parcel.createTypedArrayList(RouteBusLineItem.CREATOR);
        this.f3555c = (Doorway) parcel.readParcelable(Doorway.class.getClassLoader());
        this.f3556d = (Doorway) parcel.readParcelable(Doorway.class.getClassLoader());
        this.f3557e = (RouteRailwayItem) parcel.readParcelable(RouteRailwayItem.class.getClassLoader());
        this.f3558f = (TaxiItem) parcel.readParcelable(TaxiItem.class.getClassLoader());
    }

    public BusStep() {
        this.f3554b = new ArrayList();
    }
}
