package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class IndoorDataV2 implements Parcelable {
    public static final Parcelable.Creator<IndoorDataV2> CREATOR = new Parcelable.Creator<IndoorDataV2>() { // from class: com.amap.api.services.poisearch.IndoorDataV2.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ IndoorDataV2 createFromParcel(Parcel parcel) {
            return m4057a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ IndoorDataV2[] newArray(int i) {
            return m4058a(i);
        }

        /* JADX INFO: renamed from: a */
        private static IndoorDataV2 m4057a(Parcel parcel) {
            return new IndoorDataV2(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static IndoorDataV2[] m4058a(int i) {
            return new IndoorDataV2[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private boolean f3443a;

    /* JADX INFO: renamed from: b */
    private String f3444b;

    /* JADX INFO: renamed from: c */
    private int f3445c;

    /* JADX INFO: renamed from: d */
    private String f3446d;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getFloor() {
        return this.f3445c;
    }

    public String getFloorName() {
        return this.f3446d;
    }

    public String getPoiId() {
        return this.f3444b;
    }

    public boolean isIndoorMap() {
        return this.f3443a;
    }

    public void setFloor(int i) {
        this.f3445c = i;
    }

    public void setFloorName(String str) {
        this.f3446d = str;
    }

    public void setIndoorMap(boolean z) {
        this.f3443a = z;
    }

    public void setPoiId(String str) {
        this.f3444b = str;
    }

    public IndoorDataV2(boolean z, String str, int i, String str2) {
        this.f3443a = z;
        this.f3444b = str;
        this.f3445c = i;
        this.f3446d = str2;
    }

    protected IndoorDataV2(Parcel parcel) {
        boolean[] zArr = new boolean[1];
        parcel.readBooleanArray(zArr);
        this.f3443a = zArr[0];
        this.f3444b = parcel.readString();
        this.f3445c = parcel.readInt();
        this.f3446d = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeBooleanArray(new boolean[]{this.f3443a});
        parcel.writeString(this.f3444b);
        parcel.writeInt(this.f3445c);
        parcel.writeString(this.f3446d);
    }
}
