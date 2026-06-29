package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class SubPoiItem implements Parcelable {
    public static final Parcelable.Creator<SubPoiItem> CREATOR = new Parcelable.Creator<SubPoiItem>() { // from class: com.amap.api.services.poisearch.SubPoiItem.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ SubPoiItem[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ SubPoiItem createFromParcel(Parcel parcel) {
            return m4074a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static SubPoiItem m4074a(Parcel parcel) {
            return new SubPoiItem(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3511a;

    /* JADX INFO: renamed from: b */
    private String f3512b;

    /* JADX INFO: renamed from: c */
    private String f3513c;

    /* JADX INFO: renamed from: d */
    private int f3514d;

    /* JADX INFO: renamed from: e */
    private LatLonPoint f3515e;

    /* JADX INFO: renamed from: f */
    private String f3516f;

    /* JADX INFO: renamed from: g */
    private String f3517g;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getDistance() {
        return this.f3514d;
    }

    public LatLonPoint getLatLonPoint() {
        return this.f3515e;
    }

    public String getPoiId() {
        return this.f3511a;
    }

    public String getSnippet() {
        return this.f3516f;
    }

    public String getSubName() {
        return this.f3513c;
    }

    public String getSubTypeDes() {
        return this.f3517g;
    }

    public String getTitle() {
        return this.f3512b;
    }

    public void setDistance(int i) {
        this.f3514d = i;
    }

    public void setLatLonPoint(LatLonPoint latLonPoint) {
        this.f3515e = latLonPoint;
    }

    public void setPoiId(String str) {
        this.f3511a = str;
    }

    public void setSnippet(String str) {
        this.f3516f = str;
    }

    public void setSubName(String str) {
        this.f3513c = str;
    }

    public void setSubTypeDes(String str) {
        this.f3517g = str;
    }

    public void setTitle(String str) {
        this.f3512b = str;
    }

    public SubPoiItem(String str, LatLonPoint latLonPoint, String str2, String str3) {
        this.f3511a = str;
        this.f3515e = latLonPoint;
        this.f3512b = str2;
        this.f3516f = str3;
    }

    public SubPoiItem(Parcel parcel) {
        this.f3511a = parcel.readString();
        this.f3512b = parcel.readString();
        this.f3513c = parcel.readString();
        this.f3514d = parcel.readInt();
        this.f3515e = (LatLonPoint) parcel.readValue(LatLonPoint.class.getClassLoader());
        this.f3516f = parcel.readString();
        this.f3517g = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3511a);
        parcel.writeString(this.f3512b);
        parcel.writeString(this.f3513c);
        parcel.writeInt(this.f3514d);
        parcel.writeValue(this.f3515e);
        parcel.writeString(this.f3516f);
        parcel.writeString(this.f3517g);
    }
}
