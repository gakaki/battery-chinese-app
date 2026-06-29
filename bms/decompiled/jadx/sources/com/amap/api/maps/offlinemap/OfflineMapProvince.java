package com.amap.api.maps.offlinemap;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class OfflineMapProvince extends Province {
    public static final Parcelable.Creator<OfflineMapProvince> CREATOR = new Parcelable.Creator<OfflineMapProvince>() { // from class: com.amap.api.maps.offlinemap.OfflineMapProvince.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ OfflineMapProvince createFromParcel(Parcel parcel) {
            return m3943a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ OfflineMapProvince[] newArray(int i) {
            return m3944a(i);
        }

        /* JADX INFO: renamed from: a */
        private static OfflineMapProvince m3943a(Parcel parcel) {
            return new OfflineMapProvince(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static OfflineMapProvince[] m3944a(int i) {
            return new OfflineMapProvince[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3124a;

    /* JADX INFO: renamed from: b */
    private int f3125b;

    /* JADX INFO: renamed from: c */
    private long f3126c;

    /* JADX INFO: renamed from: d */
    private String f3127d;

    /* JADX INFO: renamed from: e */
    private int f3128e;

    /* JADX INFO: renamed from: f */
    private ArrayList<OfflineMapCity> f3129f;

    @Override // com.amap.api.maps.offlinemap.Province, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public long getSize() {
        return this.f3126c;
    }

    public int getState() {
        return this.f3125b;
    }

    public String getUrl() {
        return this.f3124a;
    }

    public String getVersion() {
        return this.f3127d;
    }

    public int getcompleteCode() {
        return this.f3128e;
    }

    public void setCityList(ArrayList<OfflineMapCity> arrayList) {
        this.f3129f = arrayList;
    }

    public void setCompleteCode(int i) {
        this.f3128e = i;
    }

    public void setSize(long j) {
        this.f3126c = j;
    }

    public void setState(int i) {
        this.f3125b = i;
    }

    public void setUrl(String str) {
        this.f3124a = str;
    }

    public void setVersion(String str) {
        this.f3127d = str;
    }

    public OfflineMapProvince() {
        this.f3125b = 6;
        this.f3128e = 0;
    }

    @Override // com.amap.api.maps.offlinemap.Province, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeString(this.f3124a);
        parcel.writeInt(this.f3125b);
        parcel.writeLong(this.f3126c);
        parcel.writeString(this.f3127d);
        parcel.writeInt(this.f3128e);
        parcel.writeTypedList(this.f3129f);
    }

    public ArrayList<OfflineMapCity> getCityList() {
        ArrayList<OfflineMapCity> arrayList = this.f3129f;
        return arrayList == null ? new ArrayList<>() : arrayList;
    }

    public ArrayList<OfflineMapCity> getDownloadedCityList() {
        ArrayList<OfflineMapCity> arrayList = new ArrayList<>();
        ArrayList<OfflineMapCity> arrayList2 = this.f3129f;
        if (arrayList2 == null) {
            return arrayList;
        }
        for (OfflineMapCity offlineMapCity : arrayList2) {
            if (offlineMapCity.getState() != 6) {
                arrayList.add(offlineMapCity);
            }
        }
        return arrayList;
    }

    public OfflineMapProvince(Parcel parcel) {
        super(parcel);
        this.f3125b = 6;
        this.f3128e = 0;
        this.f3124a = parcel.readString();
        this.f3125b = parcel.readInt();
        this.f3126c = parcel.readLong();
        this.f3127d = parcel.readString();
        this.f3128e = parcel.readInt();
        this.f3129f = parcel.createTypedArrayList(OfflineMapCity.CREATOR);
    }
}
