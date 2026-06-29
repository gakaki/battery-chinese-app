package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class RailwayStationItem implements Parcelable {
    public static final Parcelable.Creator<RailwayStationItem> CREATOR = new Parcelable.Creator<RailwayStationItem>() { // from class: com.amap.api.services.route.RailwayStationItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RailwayStationItem createFromParcel(Parcel parcel) {
            return m4111a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RailwayStationItem[] newArray(int i) {
            return m4112a(i);
        }

        /* JADX INFO: renamed from: a */
        private static RailwayStationItem m4111a(Parcel parcel) {
            return new RailwayStationItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RailwayStationItem[] m4112a(int i) {
            return new RailwayStationItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3665a;

    /* JADX INFO: renamed from: b */
    private String f3666b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3667c;

    /* JADX INFO: renamed from: d */
    private String f3668d;

    /* JADX INFO: renamed from: e */
    private String f3669e;

    /* JADX INFO: renamed from: f */
    private boolean f3670f;

    /* JADX INFO: renamed from: g */
    private boolean f3671g;

    /* JADX INFO: renamed from: h */
    private float f3672h;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdcode() {
        return this.f3668d;
    }

    public String getID() {
        return this.f3665a;
    }

    public LatLonPoint getLocation() {
        return this.f3667c;
    }

    public String getName() {
        return this.f3666b;
    }

    public String getTime() {
        return this.f3669e;
    }

    public float getWait() {
        return this.f3672h;
    }

    public boolean isEnd() {
        return this.f3671g;
    }

    public boolean isStart() {
        return this.f3670f;
    }

    public void setAdcode(String str) {
        this.f3668d = str;
    }

    public void setID(String str) {
        this.f3665a = str;
    }

    public void setLocation(LatLonPoint latLonPoint) {
        this.f3667c = latLonPoint;
    }

    public void setName(String str) {
        this.f3666b = str;
    }

    public void setTime(String str) {
        this.f3669e = str;
    }

    public void setWait(float f) {
        this.f3672h = f;
    }

    public void setisEnd(boolean z) {
        this.f3671g = z;
    }

    public void setisStart(boolean z) {
        this.f3670f = z;
    }

    public RailwayStationItem() {
        this.f3670f = false;
        this.f3671g = false;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3665a);
        parcel.writeString(this.f3666b);
        parcel.writeParcelable(this.f3667c, i);
        parcel.writeString(this.f3668d);
        parcel.writeString(this.f3669e);
        parcel.writeBooleanArray(new boolean[]{this.f3670f, this.f3671g});
        parcel.writeFloat(this.f3672h);
    }

    protected RailwayStationItem(Parcel parcel) {
        this.f3670f = false;
        this.f3671g = false;
        this.f3665a = parcel.readString();
        this.f3666b = parcel.readString();
        this.f3667c = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3668d = parcel.readString();
        this.f3669e = parcel.readString();
        boolean[] zArr = new boolean[2];
        parcel.readBooleanArray(zArr);
        this.f3670f = zArr[0];
        this.f3671g = zArr[1];
        this.f3672h = parcel.readFloat();
    }
}
