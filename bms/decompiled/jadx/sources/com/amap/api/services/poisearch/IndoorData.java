package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class IndoorData implements Parcelable {
    public static final Parcelable.Creator<IndoorData> CREATOR = new Parcelable.Creator<IndoorData>() { // from class: com.amap.api.services.poisearch.IndoorData.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ IndoorData createFromParcel(Parcel parcel) {
            return m4055a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ IndoorData[] newArray(int i) {
            return m4056a(i);
        }

        /* JADX INFO: renamed from: a */
        private static IndoorData m4055a(Parcel parcel) {
            return new IndoorData(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static IndoorData[] m4056a(int i) {
            return new IndoorData[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3440a;

    /* JADX INFO: renamed from: b */
    private int f3441b;

    /* JADX INFO: renamed from: c */
    private String f3442c;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getFloor() {
        return this.f3441b;
    }

    public String getFloorName() {
        return this.f3442c;
    }

    public String getPoiId() {
        return this.f3440a;
    }

    public void setFloor(int i) {
        this.f3441b = i;
    }

    public void setFloorName(String str) {
        this.f3442c = str;
    }

    public void setPoiId(String str) {
        this.f3440a = str;
    }

    public IndoorData(String str, int i, String str2) {
        this.f3440a = str;
        this.f3441b = i;
        this.f3442c = str2;
    }

    protected IndoorData(Parcel parcel) {
        this.f3440a = parcel.readString();
        this.f3441b = parcel.readInt();
        this.f3442c = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3440a);
        parcel.writeInt(this.f3441b);
        parcel.writeString(this.f3442c);
    }
}
