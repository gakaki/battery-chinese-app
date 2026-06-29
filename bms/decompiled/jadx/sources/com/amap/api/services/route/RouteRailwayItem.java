package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RouteRailwayItem extends Railway implements Parcelable {
    public static final Parcelable.Creator<RouteRailwayItem> CREATOR = new Parcelable.Creator<RouteRailwayItem>() { // from class: com.amap.api.services.route.RouteRailwayItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteRailwayItem createFromParcel(Parcel parcel) {
            return m4124a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RouteRailwayItem[] newArray(int i) {
            return m4125a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RouteRailwayItem m4124a(Parcel parcel) {
            return new RouteRailwayItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RouteRailwayItem[] m4125a(int i) {
            return new RouteRailwayItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3697a;

    /* JADX INFO: renamed from: b */
    private String f3698b;

    /* JADX INFO: renamed from: c */
    private float f3699c;

    /* JADX INFO: renamed from: d */
    private String f3700d;

    /* JADX INFO: renamed from: e */
    private RailwayStationItem f3701e;

    /* JADX INFO: renamed from: f */
    private RailwayStationItem f3702f;

    /* JADX INFO: renamed from: g */
    private List<RailwayStationItem> f3703g;

    /* JADX INFO: renamed from: h */
    private List<Railway> f3704h;

    /* JADX INFO: renamed from: i */
    private List<RailwaySpace> f3705i;

    @Override // com.amap.api.services.route.Railway, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<Railway> getAlters() {
        return this.f3704h;
    }

    public RailwayStationItem getArrivalstop() {
        return this.f3702f;
    }

    public RailwayStationItem getDeparturestop() {
        return this.f3701e;
    }

    public float getDistance() {
        return this.f3699c;
    }

    public List<RailwaySpace> getSpaces() {
        return this.f3705i;
    }

    public String getTime() {
        return this.f3697a;
    }

    public String getTrip() {
        return this.f3698b;
    }

    public String getType() {
        return this.f3700d;
    }

    public List<RailwayStationItem> getViastops() {
        return this.f3703g;
    }

    public void setAlters(List<Railway> list) {
        this.f3704h = list;
    }

    public void setArrivalstop(RailwayStationItem railwayStationItem) {
        this.f3702f = railwayStationItem;
    }

    public void setDeparturestop(RailwayStationItem railwayStationItem) {
        this.f3701e = railwayStationItem;
    }

    public void setDistance(float f) {
        this.f3699c = f;
    }

    public void setSpaces(List<RailwaySpace> list) {
        this.f3705i = list;
    }

    public void setTime(String str) {
        this.f3697a = str;
    }

    public void setTrip(String str) {
        this.f3698b = str;
    }

    public void setType(String str) {
        this.f3700d = str;
    }

    public void setViastops(List<RailwayStationItem> list) {
        this.f3703g = list;
    }

    public RouteRailwayItem() {
        this.f3703g = new ArrayList();
        this.f3704h = new ArrayList();
        this.f3705i = new ArrayList();
    }

    protected RouteRailwayItem(Parcel parcel) {
        super(parcel);
        this.f3703g = new ArrayList();
        this.f3704h = new ArrayList();
        this.f3705i = new ArrayList();
        this.f3697a = parcel.readString();
        this.f3698b = parcel.readString();
        this.f3699c = parcel.readFloat();
        this.f3700d = parcel.readString();
        this.f3701e = (RailwayStationItem) parcel.readParcelable(RailwayStationItem.class.getClassLoader());
        this.f3702f = (RailwayStationItem) parcel.readParcelable(RailwayStationItem.class.getClassLoader());
        this.f3703g = parcel.createTypedArrayList(RailwayStationItem.CREATOR);
        this.f3704h = parcel.createTypedArrayList(Railway.CREATOR);
        this.f3705i = parcel.createTypedArrayList(RailwaySpace.CREATOR);
    }

    @Override // com.amap.api.services.route.Railway, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeString(this.f3697a);
        parcel.writeString(this.f3698b);
        parcel.writeFloat(this.f3699c);
        parcel.writeString(this.f3700d);
        parcel.writeParcelable(this.f3701e, i);
        parcel.writeParcelable(this.f3702f, i);
        parcel.writeTypedList(this.f3703g);
        parcel.writeTypedList(this.f3704h);
        parcel.writeTypedList(this.f3705i);
    }
}
