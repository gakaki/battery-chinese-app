package com.amap.api.maps.offlinemap;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class OfflineMapCity extends City {
    public static final Parcelable.Creator<OfflineMapCity> CREATOR = new Parcelable.Creator<OfflineMapCity>() { // from class: com.amap.api.maps.offlinemap.OfflineMapCity.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ OfflineMapCity createFromParcel(Parcel parcel) {
            return m3934a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ OfflineMapCity[] newArray(int i) {
            return m3935a(i);
        }

        /* JADX INFO: renamed from: a */
        private static OfflineMapCity m3934a(Parcel parcel) {
            return new OfflineMapCity(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static OfflineMapCity[] m3935a(int i) {
            return new OfflineMapCity[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3100a;

    /* JADX INFO: renamed from: b */
    private long f3101b;

    /* JADX INFO: renamed from: c */
    private int f3102c;

    /* JADX INFO: renamed from: d */
    private String f3103d;

    /* JADX INFO: renamed from: e */
    private int f3104e;

    @Override // com.amap.api.maps.offlinemap.City, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public long getSize() {
        return this.f3101b;
    }

    public int getState() {
        return this.f3102c;
    }

    public String getUrl() {
        return this.f3100a;
    }

    public String getVersion() {
        return this.f3103d;
    }

    public int getcompleteCode() {
        return this.f3104e;
    }

    public void setCompleteCode(int i) {
        this.f3104e = i;
    }

    public void setSize(long j) {
        this.f3101b = j;
    }

    public void setState(int i) {
        this.f3102c = i;
    }

    public void setUrl(String str) {
        this.f3100a = str;
    }

    public void setVersion(String str) {
        this.f3103d = str;
    }

    public OfflineMapCity() {
        this.f3100a = "";
        this.f3101b = 0L;
        this.f3102c = 6;
        this.f3103d = "";
        this.f3104e = 0;
    }

    @Override // com.amap.api.maps.offlinemap.City, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeString(this.f3100a);
        parcel.writeLong(this.f3101b);
        parcel.writeInt(this.f3102c);
        parcel.writeString(this.f3103d);
        parcel.writeInt(this.f3104e);
    }

    public OfflineMapCity(Parcel parcel) {
        super(parcel);
        this.f3100a = "";
        this.f3101b = 0L;
        this.f3102c = 6;
        this.f3103d = "";
        this.f3104e = 0;
        this.f3100a = parcel.readString();
        this.f3101b = parcel.readLong();
        this.f3102c = parcel.readInt();
        this.f3103d = parcel.readString();
        this.f3104e = parcel.readInt();
    }
}
