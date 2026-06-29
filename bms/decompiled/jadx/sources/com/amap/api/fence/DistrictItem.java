package com.amap.api.fence;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.location.DPoint;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DistrictItem implements Parcelable {
    public static final Parcelable.Creator<DistrictItem> CREATOR = new Parcelable.Creator<DistrictItem>() { // from class: com.amap.api.fence.DistrictItem.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistrictItem createFromParcel(Parcel parcel) {
            return m3759a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistrictItem[] newArray(int i) {
            return m3760a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DistrictItem m3759a(Parcel parcel) {
            return new DistrictItem(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DistrictItem[] m3760a(int i) {
            return new DistrictItem[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f2820a;

    /* JADX INFO: renamed from: b */
    private String f2821b;

    /* JADX INFO: renamed from: c */
    private String f2822c;

    /* JADX INFO: renamed from: d */
    private List<DPoint> f2823d;

    public static Parcelable.Creator<DistrictItem> getCreator() {
        return CREATOR;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdcode() {
        return this.f2822c;
    }

    public String getCitycode() {
        return this.f2821b;
    }

    public String getDistrictName() {
        return this.f2820a;
    }

    public List<DPoint> getPolyline() {
        return this.f2823d;
    }

    public void setAdcode(String str) {
        this.f2822c = str;
    }

    public void setCitycode(String str) {
        this.f2821b = str;
    }

    public void setDistrictName(String str) {
        this.f2820a = str;
    }

    public void setPolyline(List<DPoint> list) {
        this.f2823d = list;
    }

    public DistrictItem() {
        this.f2820a = "";
        this.f2821b = null;
        this.f2822c = null;
        this.f2823d = null;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f2820a);
        parcel.writeString(this.f2821b);
        parcel.writeString(this.f2822c);
        parcel.writeTypedList(this.f2823d);
    }

    protected DistrictItem(Parcel parcel) {
        this.f2820a = "";
        this.f2821b = null;
        this.f2822c = null;
        this.f2823d = null;
        this.f2820a = parcel.readString();
        this.f2821b = parcel.readString();
        this.f2822c = parcel.readString();
        this.f2823d = parcel.createTypedArrayList(DPoint.CREATOR);
    }
}
