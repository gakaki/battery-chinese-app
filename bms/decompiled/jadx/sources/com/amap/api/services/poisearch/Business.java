package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class Business implements Parcelable {
    public static final Parcelable.Creator<Business> CREATOR = new Parcelable.Creator<Business>() { // from class: com.amap.api.services.poisearch.Business.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Business createFromParcel(Parcel parcel) {
            return m4053a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Business[] newArray(int i) {
            return m4054a(i);
        }

        /* JADX INFO: renamed from: a */
        private static Business m4053a(Parcel parcel) {
            return new Business(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Business[] m4054a(int i) {
            return new Business[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3430a;

    /* JADX INFO: renamed from: b */
    private String f3431b;

    /* JADX INFO: renamed from: c */
    private String f3432c;

    /* JADX INFO: renamed from: d */
    private String f3433d;

    /* JADX INFO: renamed from: e */
    private String f3434e;

    /* JADX INFO: renamed from: f */
    private String f3435f;

    /* JADX INFO: renamed from: g */
    private String f3436g;

    /* JADX INFO: renamed from: h */
    private String f3437h;

    /* JADX INFO: renamed from: i */
    private String f3438i;

    /* JADX INFO: renamed from: j */
    private String f3439j;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAlias() {
        return this.f3438i;
    }

    public String getBusinessArea() {
        return this.f3430a;
    }

    public String getCPID() {
        return this.f3439j;
    }

    public String getCost() {
        return this.f3436g;
    }

    public String getOpentimeToday() {
        return this.f3431b;
    }

    public String getOpentimeWeek() {
        return this.f3432c;
    }

    public String getParkingType() {
        return this.f3437h;
    }

    public String getTag() {
        return this.f3434e;
    }

    public String getTel() {
        return this.f3433d;
    }

    public String getmRating() {
        return this.f3435f;
    }

    public void setCPID(String str) {
        this.f3439j = str;
    }

    public Business(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9) {
        this.f3430a = str;
        this.f3431b = str2;
        this.f3432c = str3;
        this.f3433d = str4;
        this.f3434e = str5;
        this.f3435f = str6;
        this.f3436g = str7;
        this.f3437h = str8;
        this.f3438i = str9;
    }

    protected Business(Parcel parcel) {
        this.f3430a = parcel.readString();
        this.f3431b = parcel.readString();
        this.f3432c = parcel.readString();
        this.f3433d = parcel.readString();
        this.f3434e = parcel.readString();
        this.f3435f = parcel.readString();
        this.f3436g = parcel.readString();
        this.f3437h = parcel.readString();
        this.f3438i = parcel.readString();
        this.f3439j = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3430a);
        parcel.writeString(this.f3431b);
        parcel.writeString(this.f3432c);
        parcel.writeString(this.f3433d);
        parcel.writeString(this.f3434e);
        parcel.writeString(this.f3435f);
        parcel.writeString(this.f3436g);
        parcel.writeString(this.f3437h);
        parcel.writeString(this.f3438i);
        parcel.writeString(this.f3439j);
    }
}
