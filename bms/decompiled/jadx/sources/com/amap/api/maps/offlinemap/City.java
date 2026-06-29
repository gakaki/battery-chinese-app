package com.amap.api.maps.offlinemap;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class City implements Parcelable {
    public static final Parcelable.Creator<City> CREATOR = new Parcelable.Creator<City>() { // from class: com.amap.api.maps.offlinemap.City.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ City createFromParcel(Parcel parcel) {
            return m3926a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ City[] newArray(int i) {
            return m3927a(i);
        }

        /* JADX INFO: renamed from: a */
        private static City m3926a(Parcel parcel) {
            return new City(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static City[] m3927a(int i) {
            return new City[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3080a;

    /* JADX INFO: renamed from: b */
    private String f3081b;

    /* JADX INFO: renamed from: c */
    private String f3082c;

    /* JADX INFO: renamed from: d */
    private String f3083d;

    /* JADX INFO: renamed from: e */
    private String f3084e;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdcode() {
        return this.f3084e;
    }

    public String getCity() {
        return this.f3080a;
    }

    public String getCode() {
        return this.f3081b;
    }

    public String getJianpin() {
        return this.f3082c;
    }

    public String getPinyin() {
        return this.f3083d;
    }

    public void setAdcode(String str) {
        this.f3084e = str;
    }

    public void setCity(String str) {
        this.f3080a = str;
    }

    public void setJianpin(String str) {
        this.f3082c = str;
    }

    public void setPinyin(String str) {
        this.f3083d = str;
    }

    public City() {
        this.f3080a = "";
        this.f3081b = "";
        this.f3084e = "";
    }

    public void setCode(String str) {
        if (str == null || "[]".equals(str)) {
            return;
        }
        this.f3081b = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3080a);
        parcel.writeString(this.f3081b);
        parcel.writeString(this.f3082c);
        parcel.writeString(this.f3083d);
        parcel.writeString(this.f3084e);
    }

    public City(Parcel parcel) {
        this.f3080a = "";
        this.f3081b = "";
        this.f3084e = "";
        this.f3080a = parcel.readString();
        this.f3081b = parcel.readString();
        this.f3082c = parcel.readString();
        this.f3083d = parcel.readString();
        this.f3084e = parcel.readString();
    }
}
