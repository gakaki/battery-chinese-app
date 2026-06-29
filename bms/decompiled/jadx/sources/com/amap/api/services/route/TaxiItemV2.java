package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TaxiItemV2 implements Parcelable {
    public static final Parcelable.Creator<TaxiItemV2> CREATOR = new Parcelable.Creator<TaxiItemV2>() { // from class: com.amap.api.services.route.TaxiItemV2.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TaxiItemV2 createFromParcel(Parcel parcel) {
            return m4157a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TaxiItemV2[] newArray(int i) {
            return m4158a(i);
        }

        /* JADX INFO: renamed from: a */
        private static TaxiItemV2 m4157a(Parcel parcel) {
            return new TaxiItemV2(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TaxiItemV2[] m4158a(int i) {
            return new TaxiItemV2[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3840a;

    /* JADX INFO: renamed from: b */
    private LatLonPoint f3841b;

    /* JADX INFO: renamed from: c */
    private float f3842c;

    /* JADX INFO: renamed from: d */
    private float f3843d;

    /* JADX INFO: renamed from: e */
    private String f3844e;

    /* JADX INFO: renamed from: f */
    private String f3845f;

    /* JADX INFO: renamed from: g */
    private float f3846g;

    /* JADX INFO: renamed from: h */
    private List<LatLonPoint> f3847h;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LatLonPoint getDestination() {
        return this.f3841b;
    }

    public float getDistance() {
        return this.f3842c;
    }

    public float getDuration() {
        return this.f3843d;
    }

    public LatLonPoint getOrigin() {
        return this.f3840a;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3847h;
    }

    public float getPrice() {
        return this.f3846g;
    }

    public String getmSname() {
        return this.f3844e;
    }

    public String getmTname() {
        return this.f3845f;
    }

    public void setDestination(LatLonPoint latLonPoint) {
        this.f3841b = latLonPoint;
    }

    public void setDistance(float f) {
        this.f3842c = f;
    }

    public void setDuration(float f) {
        this.f3843d = f;
    }

    public void setOrigin(LatLonPoint latLonPoint) {
        this.f3840a = latLonPoint;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3847h = list;
    }

    public void setPrice(float f) {
        this.f3846g = f;
    }

    public void setSname(String str) {
        this.f3844e = str;
    }

    public void setTname(String str) {
        this.f3845f = str;
    }

    public TaxiItemV2() {
        this.f3847h = new ArrayList();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3840a, i);
        parcel.writeParcelable(this.f3841b, i);
        parcel.writeFloat(this.f3842c);
        parcel.writeFloat(this.f3843d);
        parcel.writeString(this.f3844e);
        parcel.writeString(this.f3845f);
        parcel.writeFloat(this.f3846g);
        parcel.writeTypedList(this.f3847h);
    }

    protected TaxiItemV2(Parcel parcel) {
        this.f3847h = new ArrayList();
        this.f3840a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3841b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
        this.f3842c = parcel.readFloat();
        this.f3843d = parcel.readFloat();
        this.f3844e = parcel.readString();
        this.f3845f = parcel.readString();
        this.f3846g = parcel.readFloat();
        this.f3847h = parcel.createTypedArrayList(LatLonPoint.CREATOR);
    }
}
