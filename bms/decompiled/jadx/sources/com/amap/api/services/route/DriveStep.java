package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DriveStep implements Parcelable {
    public static final Parcelable.Creator<DriveStep> CREATOR = new Parcelable.Creator<DriveStep>() { // from class: com.amap.api.services.route.DriveStep.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ DriveStep[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveStep createFromParcel(Parcel parcel) {
            return m4104a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DriveStep m4104a(Parcel parcel) {
            return new DriveStep(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3629a;

    /* JADX INFO: renamed from: b */
    private String f3630b;

    /* JADX INFO: renamed from: c */
    private String f3631c;

    /* JADX INFO: renamed from: d */
    private float f3632d;

    /* JADX INFO: renamed from: e */
    private float f3633e;

    /* JADX INFO: renamed from: f */
    private float f3634f;

    /* JADX INFO: renamed from: g */
    private String f3635g;

    /* JADX INFO: renamed from: h */
    private float f3636h;

    /* JADX INFO: renamed from: i */
    private List<LatLonPoint> f3637i;

    /* JADX INFO: renamed from: j */
    private String f3638j;

    /* JADX INFO: renamed from: k */
    private String f3639k;

    /* JADX INFO: renamed from: l */
    private List<RouteSearchCity> f3640l;

    /* JADX INFO: renamed from: m */
    private List<TMC> f3641m;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAction() {
        return this.f3638j;
    }

    public String getAssistantAction() {
        return this.f3639k;
    }

    public float getDistance() {
        return this.f3632d;
    }

    public float getDuration() {
        return this.f3636h;
    }

    public String getInstruction() {
        return this.f3629a;
    }

    public String getOrientation() {
        return this.f3630b;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3637i;
    }

    public String getRoad() {
        return this.f3631c;
    }

    public List<RouteSearchCity> getRouteSearchCityList() {
        return this.f3640l;
    }

    public List<TMC> getTMCs() {
        return this.f3641m;
    }

    public float getTollDistance() {
        return this.f3634f;
    }

    public String getTollRoad() {
        return this.f3635g;
    }

    public float getTolls() {
        return this.f3633e;
    }

    public void setAction(String str) {
        this.f3638j = str;
    }

    public void setAssistantAction(String str) {
        this.f3639k = str;
    }

    public void setDistance(float f) {
        this.f3632d = f;
    }

    public void setDuration(float f) {
        this.f3636h = f;
    }

    public void setInstruction(String str) {
        this.f3629a = str;
    }

    public void setOrientation(String str) {
        this.f3630b = str;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3637i = list;
    }

    public void setRoad(String str) {
        this.f3631c = str;
    }

    public void setRouteSearchCityList(List<RouteSearchCity> list) {
        this.f3640l = list;
    }

    public void setTMCs(List<TMC> list) {
        this.f3641m = list;
    }

    public void setTollDistance(float f) {
        this.f3634f = f;
    }

    public void setTollRoad(String str) {
        this.f3635g = str;
    }

    public void setTolls(float f) {
        this.f3633e = f;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3629a);
        parcel.writeString(this.f3630b);
        parcel.writeString(this.f3631c);
        parcel.writeFloat(this.f3632d);
        parcel.writeFloat(this.f3633e);
        parcel.writeFloat(this.f3634f);
        parcel.writeString(this.f3635g);
        parcel.writeFloat(this.f3636h);
        parcel.writeTypedList(this.f3637i);
        parcel.writeString(this.f3638j);
        parcel.writeString(this.f3639k);
        parcel.writeTypedList(this.f3640l);
        parcel.writeTypedList(this.f3641m);
    }

    public DriveStep(Parcel parcel) {
        this.f3637i = new ArrayList();
        this.f3640l = new ArrayList();
        this.f3641m = new ArrayList();
        this.f3629a = parcel.readString();
        this.f3630b = parcel.readString();
        this.f3631c = parcel.readString();
        this.f3632d = parcel.readFloat();
        this.f3633e = parcel.readFloat();
        this.f3634f = parcel.readFloat();
        this.f3635g = parcel.readString();
        this.f3636h = parcel.readFloat();
        this.f3637i = parcel.createTypedArrayList(LatLonPoint.CREATOR);
        this.f3638j = parcel.readString();
        this.f3639k = parcel.readString();
        this.f3640l = parcel.createTypedArrayList(RouteSearchCity.CREATOR);
        this.f3641m = parcel.createTypedArrayList(TMC.CREATOR);
    }

    public DriveStep() {
        this.f3637i = new ArrayList();
        this.f3640l = new ArrayList();
        this.f3641m = new ArrayList();
    }
}
