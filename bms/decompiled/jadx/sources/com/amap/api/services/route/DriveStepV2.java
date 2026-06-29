package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DriveStepV2 implements Parcelable {
    public static final Parcelable.Creator<DriveStepV2> CREATOR = new Parcelable.Creator<DriveStepV2>() { // from class: com.amap.api.services.route.DriveStepV2.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ DriveStepV2[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveStepV2 createFromParcel(Parcel parcel) {
            return m4105a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DriveStepV2 m4105a(Parcel parcel) {
            return new DriveStepV2(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3642a;

    /* JADX INFO: renamed from: b */
    private String f3643b;

    /* JADX INFO: renamed from: c */
    private String f3644c;

    /* JADX INFO: renamed from: d */
    private List<LatLonPoint> f3645d;

    /* JADX INFO: renamed from: e */
    private List<RouteSearchCity> f3646e;

    /* JADX INFO: renamed from: f */
    private List<TMC> f3647f;

    /* JADX INFO: renamed from: g */
    private int f3648g;

    /* JADX INFO: renamed from: h */
    private Cost f3649h;

    /* JADX INFO: renamed from: i */
    private Navi f3650i;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Cost getCostDetail() {
        return this.f3649h;
    }

    public String getInstruction() {
        return this.f3642a;
    }

    public Navi getNavi() {
        return this.f3650i;
    }

    public String getOrientation() {
        return this.f3643b;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3645d;
    }

    public String getRoad() {
        return this.f3644c;
    }

    public List<RouteSearchCity> getRouteSearchCityList() {
        return this.f3646e;
    }

    public int getStepDistance() {
        return this.f3648g;
    }

    public List<TMC> getTMCs() {
        return this.f3647f;
    }

    public void setCostDetail(Cost cost) {
        this.f3649h = cost;
    }

    public void setInstruction(String str) {
        this.f3642a = str;
    }

    public void setNavi(Navi navi) {
        this.f3650i = navi;
    }

    public void setOrientation(String str) {
        this.f3643b = str;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3645d = list;
    }

    public void setRoad(String str) {
        this.f3644c = str;
    }

    public void setRouteSearchCityList(List<RouteSearchCity> list) {
        this.f3646e = list;
    }

    public void setStepDistance(int i) {
        this.f3648g = i;
    }

    public void setTMCs(List<TMC> list) {
        this.f3647f = list;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3642a);
        parcel.writeString(this.f3643b);
        parcel.writeString(this.f3644c);
        parcel.writeTypedList(this.f3645d);
        parcel.writeTypedList(this.f3646e);
        parcel.writeTypedList(this.f3647f);
    }

    public DriveStepV2(Parcel parcel) {
        this.f3645d = new ArrayList();
        this.f3646e = new ArrayList();
        this.f3647f = new ArrayList();
        this.f3648g = -1;
        this.f3642a = parcel.readString();
        this.f3643b = parcel.readString();
        this.f3644c = parcel.readString();
        this.f3645d = parcel.createTypedArrayList(LatLonPoint.CREATOR);
        this.f3646e = parcel.createTypedArrayList(RouteSearchCity.CREATOR);
        this.f3647f = parcel.createTypedArrayList(TMC.CREATOR);
    }

    public DriveStepV2() {
        this.f3645d = new ArrayList();
        this.f3646e = new ArrayList();
        this.f3647f = new ArrayList();
        this.f3648g = -1;
    }
}
