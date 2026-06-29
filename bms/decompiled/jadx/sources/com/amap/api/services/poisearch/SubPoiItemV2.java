package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class SubPoiItemV2 implements Parcelable {
    public static final Parcelable.Creator<SubPoiItemV2> CREATOR = new Parcelable.Creator<SubPoiItemV2>() { // from class: com.amap.api.services.poisearch.SubPoiItemV2.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ SubPoiItemV2[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ SubPoiItemV2 createFromParcel(Parcel parcel) {
            return m4075a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static SubPoiItemV2 m4075a(Parcel parcel) {
            return new SubPoiItemV2(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3518a;

    /* JADX INFO: renamed from: b */
    private String f3519b;

    /* JADX INFO: renamed from: c */
    private LatLonPoint f3520c;

    /* JADX INFO: renamed from: d */
    private String f3521d;

    /* JADX INFO: renamed from: e */
    private String f3522e;

    /* JADX INFO: renamed from: f */
    private String f3523f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getLatLonPoint() {
        return this.f3520c;
    }

    public String getPoiId() {
        return this.f3518a;
    }

    public String getSnippet() {
        return this.f3521d;
    }

    public String getSubTypeDes() {
        return this.f3522e;
    }

    public String getTitle() {
        return this.f3519b;
    }

    public String getTypeCode() {
        return this.f3523f;
    }

    public void setLatLonPoint(LatLonPoint latLonPoint) {
        this.f3520c = latLonPoint;
    }

    public void setPoiId(String str) {
        this.f3518a = str;
    }

    public void setSnippet(String str) {
        this.f3521d = str;
    }

    public void setSubTypeDes(String str) {
        this.f3522e = str;
    }

    public void setTitle(String str) {
        this.f3519b = str;
    }

    public void setTypeCode(String str) {
        this.f3523f = str;
    }

    public SubPoiItemV2(String str, LatLonPoint latLonPoint, String str2, String str3) {
        this.f3518a = str;
        this.f3520c = latLonPoint;
        this.f3519b = str2;
        this.f3521d = str3;
    }

    public SubPoiItemV2(Parcel parcel) {
        this.f3518a = parcel.readString();
        this.f3519b = parcel.readString();
        this.f3520c = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3521d = parcel.readString();
        this.f3522e = parcel.readString();
        this.f3523f = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3518a);
        parcel.writeString(this.f3519b);
        parcel.writeValue(this.f3520c);
        parcel.writeString(this.f3521d);
        parcel.writeString(this.f3522e);
        parcel.writeString(this.f3523f);
    }
}
