package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TruckStep implements Parcelable {
    public static final Parcelable.Creator<TruckStep> CREATOR = new Parcelable.Creator<TruckStep>() { // from class: com.amap.api.services.route.TruckStep.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TruckStep createFromParcel(Parcel parcel) {
            return m4165a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TruckStep[] newArray(int i) {
            return m4166a(i);
        }

        /* JADX INFO: renamed from: a */
        private static TruckStep m4165a(Parcel parcel) {
            return new TruckStep(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TruckStep[] m4166a(int i) {
            return new TruckStep[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3867a;

    /* JADX INFO: renamed from: b */
    private String f3868b;

    /* JADX INFO: renamed from: c */
    private String f3869c;

    /* JADX INFO: renamed from: d */
    private float f3870d;

    /* JADX INFO: renamed from: e */
    private float f3871e;

    /* JADX INFO: renamed from: f */
    private float f3872f;

    /* JADX INFO: renamed from: g */
    private String f3873g;

    /* JADX INFO: renamed from: h */
    private float f3874h;

    /* JADX INFO: renamed from: i */
    private List<LatLonPoint> f3875i;

    /* JADX INFO: renamed from: j */
    private String f3876j;

    /* JADX INFO: renamed from: k */
    private String f3877k;

    /* JADX INFO: renamed from: l */
    private List<RouteSearchCity> f3878l;

    /* JADX INFO: renamed from: m */
    private List<TMC> f3879m;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAction() {
        return this.f3876j;
    }

    public String getAssistantAction() {
        return this.f3877k;
    }

    public float getDistance() {
        return this.f3871e;
    }

    public float getDuration() {
        return this.f3874h;
    }

    public String getInstruction() {
        return this.f3867a;
    }

    public String getOrientation() {
        return this.f3868b;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3875i;
    }

    public String getRoad() {
        return this.f3869c;
    }

    public List<RouteSearchCity> getRouteSearchCityList() {
        return this.f3878l;
    }

    public List<TMC> getTMCs() {
        return this.f3879m;
    }

    public float getTollDistance() {
        return this.f3872f;
    }

    public String getTollRoad() {
        return this.f3873g;
    }

    public float getTolls() {
        return this.f3870d;
    }

    public void setAction(String str) {
        this.f3876j = str;
    }

    public void setAssistantAction(String str) {
        this.f3877k = str;
    }

    public void setDistance(float f) {
        this.f3871e = f;
    }

    public void setDuration(float f) {
        this.f3874h = f;
    }

    public void setInstruction(String str) {
        this.f3867a = str;
    }

    public void setOrientation(String str) {
        this.f3868b = str;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3875i = list;
    }

    public void setRoad(String str) {
        this.f3869c = str;
    }

    public void setRouteSearchCityList(List<RouteSearchCity> list) {
        this.f3878l = list;
    }

    public void setTMCs(List<TMC> list) {
        this.f3879m = list;
    }

    public void setTollDistance(float f) {
        this.f3872f = f;
    }

    public void setTollRoad(String str) {
        this.f3873g = str;
    }

    public void setTolls(float f) {
        this.f3870d = f;
    }

    public TruckStep() {
    }

    protected TruckStep(Parcel parcel) {
        this.f3867a = parcel.readString();
        this.f3868b = parcel.readString();
        this.f3869c = parcel.readString();
        this.f3870d = parcel.readFloat();
        this.f3871e = parcel.readFloat();
        this.f3872f = parcel.readFloat();
        this.f3873g = parcel.readString();
        this.f3874h = parcel.readFloat();
        this.f3875i = parcel.createTypedArrayList(LatLonPoint.CREATOR);
        this.f3876j = parcel.readString();
        this.f3877k = parcel.readString();
        this.f3878l = parcel.createTypedArrayList(RouteSearchCity.CREATOR);
        this.f3879m = parcel.createTypedArrayList(TMC.CREATOR);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3867a);
        parcel.writeString(this.f3868b);
        parcel.writeString(this.f3869c);
        parcel.writeFloat(this.f3870d);
        parcel.writeFloat(this.f3871e);
        parcel.writeFloat(this.f3872f);
        parcel.writeString(this.f3873g);
        parcel.writeFloat(this.f3874h);
        parcel.writeTypedList(this.f3875i);
        parcel.writeString(this.f3876j);
        parcel.writeString(this.f3877k);
        parcel.writeTypedList(this.f3878l);
        parcel.writeTypedList(this.f3879m);
    }
}
