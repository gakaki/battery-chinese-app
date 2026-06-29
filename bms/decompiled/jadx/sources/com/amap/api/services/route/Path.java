package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Path implements Parcelable {
    public static final Parcelable.Creator<Path> CREATOR = new Parcelable.Creator<Path>() { // from class: com.amap.api.services.route.Path.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ Path[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Path createFromParcel(Parcel parcel) {
            return m4106a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Path m4106a(Parcel parcel) {
            return new Path(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3658a;

    /* JADX INFO: renamed from: b */
    private long f3659b;

    /* JADX INFO: renamed from: c */
    private List<LatLonPoint> f3660c;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getDistance() {
        return this.f3658a;
    }

    public long getDuration() {
        return this.f3659b;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3660c;
    }

    public void setDistance(float f) {
        this.f3658a = f;
    }

    public void setDuration(long j) {
        this.f3659b = j;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3660c = list;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeFloat(this.f3658a);
        parcel.writeLong(this.f3659b);
        parcel.writeTypedList(this.f3660c);
    }

    public Path(Parcel parcel) {
        this.f3660c = new ArrayList();
        this.f3658a = parcel.readFloat();
        this.f3659b = parcel.readLong();
        this.f3660c = parcel.createTypedArrayList(LatLonPoint.CREATOR);
    }

    public Path() {
        this.f3660c = new ArrayList();
    }
}
