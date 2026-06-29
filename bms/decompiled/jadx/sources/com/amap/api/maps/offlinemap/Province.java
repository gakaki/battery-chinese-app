package com.amap.api.maps.offlinemap;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class Province implements Parcelable {
    public static final Parcelable.Creator<Province> CREATOR = new Parcelable.Creator<Province>() { // from class: com.amap.api.maps.offlinemap.Province.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Province createFromParcel(Parcel parcel) {
            return m3945a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Province[] newArray(int i) {
            return m3946a(i);
        }

        /* JADX INFO: renamed from: a */
        private static Province m3945a(Parcel parcel) {
            return new Province(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Province[] m3946a(int i) {
            return new Province[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3130a;

    /* JADX INFO: renamed from: b */
    private String f3131b;

    /* JADX INFO: renamed from: c */
    private String f3132c;

    /* JADX INFO: renamed from: d */
    private String f3133d;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getJianpin() {
        return this.f3131b;
    }

    public String getPinyin() {
        return this.f3132c;
    }

    public String getProvinceCode() {
        return this.f3133d;
    }

    public String getProvinceName() {
        return this.f3130a;
    }

    public void setJianpin(String str) {
        this.f3131b = str;
    }

    public void setPinyin(String str) {
        this.f3132c = str;
    }

    public void setProvinceCode(String str) {
        this.f3133d = str;
    }

    public void setProvinceName(String str) {
        this.f3130a = str;
    }

    public Province() {
        this.f3130a = "";
        this.f3133d = "";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3130a);
        parcel.writeString(this.f3131b);
        parcel.writeString(this.f3132c);
        parcel.writeString(this.f3133d);
    }

    public Province(Parcel parcel) {
        this.f3130a = "";
        this.f3133d = "";
        this.f3130a = parcel.readString();
        this.f3131b = parcel.readString();
        this.f3132c = parcel.readString();
        this.f3133d = parcel.readString();
    }
}
