package com.amap.api.services.help;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class Tip implements Parcelable {
    public static final Parcelable.Creator<Tip> CREATOR = new Parcelable.Creator<Tip>() { // from class: com.amap.api.services.help.Tip.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ Tip[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Tip createFromParcel(Parcel parcel) {
            return m4051a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Tip m4051a(Parcel parcel) {
            return new Tip(parcel, (byte) 0);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3403a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3404b;

    /* JADX INFO: renamed from: c */
    private String f3405c;

    /* JADX INFO: renamed from: d */
    private String f3406d;

    /* JADX INFO: renamed from: e */
    private String f3407e;

    /* JADX INFO: renamed from: f */
    private String f3408f;

    /* JADX INFO: renamed from: g */
    private String f3409g;

    /* JADX INFO: renamed from: h */
    private String f3410h;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdcode() {
        return this.f3407e;
    }

    public String getAddress() {
        return this.f3408f;
    }

    public String getDistrict() {
        return this.f3406d;
    }

    public String getName() {
        return this.f3405c;
    }

    public String getPoiID() {
        return this.f3403a;
    }

    public LatLonPoint getPoint() {
        return this.f3404b;
    }

    public String getTypeCode() {
        return this.f3409g;
    }

    public void setAdcode(String str) {
        this.f3407e = str;
    }

    public void setAddress(String str) {
        this.f3408f = str;
    }

    public void setDistrict(String str) {
        this.f3406d = str;
    }

    public void setID(String str) {
        this.f3403a = str;
    }

    public void setName(String str) {
        this.f3405c = str;
    }

    public void setPostion(LatLonPoint latLonPoint) {
        this.f3404b = latLonPoint;
    }

    public void setTypeCode(String str) {
        this.f3409g = str;
    }

    /* synthetic */ Tip(Parcel parcel, byte b) {
        this(parcel);
    }

    public Tip() {
        this.f3410h = "";
    }

    public String toString() {
        return "name:" + this.f3405c + " district:" + this.f3406d + " adcode:" + this.f3407e;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3405c);
        parcel.writeString(this.f3407e);
        parcel.writeString(this.f3406d);
        parcel.writeString(this.f3403a);
        parcel.writeValue(this.f3404b);
        parcel.writeString(this.f3408f);
        parcel.writeString(this.f3409g);
        parcel.writeString(this.f3410h);
    }

    private Tip(Parcel parcel) {
        this.f3410h = "";
        this.f3405c = parcel.readString();
        this.f3407e = parcel.readString();
        this.f3406d = parcel.readString();
        this.f3403a = parcel.readString();
        this.f3404b = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3408f = parcel.readString();
        this.f3409g = parcel.readString();
        this.f3410h = parcel.readString();
    }
}
