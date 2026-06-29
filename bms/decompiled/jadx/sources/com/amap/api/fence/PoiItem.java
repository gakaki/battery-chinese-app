package com.amap.api.fence;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class PoiItem implements Parcelable {
    public static final Parcelable.Creator<PoiItem> CREATOR = new Parcelable.Creator<PoiItem>() { // from class: com.amap.api.fence.PoiItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItem createFromParcel(Parcel parcel) {
            return m3764a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItem[] newArray(int i) {
            return m3765a(i);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItem m3764a(Parcel parcel) {
            return new PoiItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItem[] m3765a(int i) {
            return new PoiItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f2844a;

    /* JADX INFO: renamed from: b */
    private String f2845b;

    /* JADX INFO: renamed from: c */
    private String f2846c;

    /* JADX INFO: renamed from: d */
    private String f2847d;

    /* JADX INFO: renamed from: e */
    private String f2848e;

    /* JADX INFO: renamed from: f */
    private double f2849f;

    /* JADX INFO: renamed from: g */
    private double f2850g;

    /* JADX INFO: renamed from: h */
    private String f2851h;

    /* JADX INFO: renamed from: i */
    private String f2852i;

    /* JADX INFO: renamed from: j */
    private String f2853j;

    /* JADX INFO: renamed from: k */
    private String f2854k;

    public static Parcelable.Creator<PoiItem> getCreator() {
        return CREATOR;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAddress() {
        return this.f2848e;
    }

    public String getAdname() {
        return this.f2854k;
    }

    public String getCity() {
        return this.f2853j;
    }

    public double getLatitude() {
        return this.f2849f;
    }

    public double getLongitude() {
        return this.f2850g;
    }

    public String getPoiId() {
        return this.f2845b;
    }

    public String getPoiName() {
        return this.f2844a;
    }

    public String getPoiType() {
        return this.f2846c;
    }

    public String getProvince() {
        return this.f2852i;
    }

    public String getTel() {
        return this.f2851h;
    }

    public String getTypeCode() {
        return this.f2847d;
    }

    public void setAddress(String str) {
        this.f2848e = str;
    }

    public void setAdname(String str) {
        this.f2854k = str;
    }

    public void setCity(String str) {
        this.f2853j = str;
    }

    public void setLatitude(double d) {
        this.f2849f = d;
    }

    public void setLongitude(double d) {
        this.f2850g = d;
    }

    public void setPoiId(String str) {
        this.f2845b = str;
    }

    public void setPoiName(String str) {
        this.f2844a = str;
    }

    public void setPoiType(String str) {
        this.f2846c = str;
    }

    public void setProvince(String str) {
        this.f2852i = str;
    }

    public void setTel(String str) {
        this.f2851h = str;
    }

    public void setTypeCode(String str) {
        this.f2847d = str;
    }

    public PoiItem() {
        this.f2844a = "";
        this.f2845b = "";
        this.f2846c = "";
        this.f2847d = "";
        this.f2848e = "";
        this.f2849f = 0.0d;
        this.f2850g = 0.0d;
        this.f2851h = "";
        this.f2852i = "";
        this.f2853j = "";
        this.f2854k = "";
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f2844a);
        parcel.writeString(this.f2845b);
        parcel.writeString(this.f2846c);
        parcel.writeString(this.f2847d);
        parcel.writeString(this.f2848e);
        parcel.writeDouble(this.f2849f);
        parcel.writeDouble(this.f2850g);
        parcel.writeString(this.f2851h);
        parcel.writeString(this.f2852i);
        parcel.writeString(this.f2853j);
        parcel.writeString(this.f2854k);
    }

    protected PoiItem(Parcel parcel) {
        this.f2844a = "";
        this.f2845b = "";
        this.f2846c = "";
        this.f2847d = "";
        this.f2848e = "";
        this.f2849f = 0.0d;
        this.f2850g = 0.0d;
        this.f2851h = "";
        this.f2852i = "";
        this.f2853j = "";
        this.f2854k = "";
        this.f2844a = parcel.readString();
        this.f2845b = parcel.readString();
        this.f2846c = parcel.readString();
        this.f2847d = parcel.readString();
        this.f2848e = parcel.readString();
        this.f2849f = parcel.readDouble();
        this.f2850g = parcel.readDouble();
        this.f2851h = parcel.readString();
        this.f2852i = parcel.readString();
        this.f2853j = parcel.readString();
        this.f2854k = parcel.readString();
    }
}
