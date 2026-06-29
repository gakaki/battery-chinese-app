package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class District implements Parcelable {
    public static final Parcelable.Creator<District> CREATOR = new Parcelable.Creator<District>() { // from class: com.amap.api.services.route.District.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ District[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ District createFromParcel(Parcel parcel) {
            return m4092a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static District m4092a(Parcel parcel) {
            return new District(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3596a;

    /* JADX INFO: renamed from: b */
    private String f3597b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getDistrictAdcode() {
        return this.f3597b;
    }

    public String getDistrictName() {
        return this.f3596a;
    }

    public void setDistrictAdcode(String str) {
        this.f3597b = str;
    }

    public void setDistrictName(String str) {
        this.f3596a = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3596a);
        parcel.writeString(this.f3597b);
    }

    public District(Parcel parcel) {
        this.f3596a = parcel.readString();
        this.f3597b = parcel.readString();
    }

    public District() {
    }
}
