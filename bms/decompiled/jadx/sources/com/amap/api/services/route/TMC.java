package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TMC implements Parcelable {
    public static final Parcelable.Creator<TMC> CREATOR = new Parcelable.Creator<TMC>() { // from class: com.amap.api.services.route.TMC.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ TMC[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TMC createFromParcel(Parcel parcel) {
            return m4154a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TMC m4154a(Parcel parcel) {
            return new TMC(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private int f3831a;

    /* JADX INFO: renamed from: b */
    private String f3832b;

    /* JADX INFO: renamed from: c */
    private List<LatLonPoint> f3833c;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getDistance() {
        return this.f3831a;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3833c;
    }

    public String getStatus() {
        return this.f3832b;
    }

    public void setDistance(int i) {
        this.f3831a = i;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3833c = list;
    }

    public void setStatus(String str) {
        this.f3832b = str;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.f3831a);
        parcel.writeString(this.f3832b);
        parcel.writeTypedList(this.f3833c);
    }

    public TMC(Parcel parcel) {
        this.f3833c = new ArrayList();
        this.f3831a = parcel.readInt();
        this.f3832b = parcel.readString();
        this.f3833c = parcel.createTypedArrayList(LatLonPoint.CREATOR);
    }

    public TMC() {
        this.f3833c = new ArrayList();
    }
}
