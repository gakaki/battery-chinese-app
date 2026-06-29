package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TruckPath implements Parcelable {
    public static final Parcelable.Creator<TruckPath> CREATOR = new Parcelable.Creator<TruckPath>() { // from class: com.amap.api.services.route.TruckPath.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TruckPath createFromParcel(Parcel parcel) {
            return m4161a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ TruckPath[] newArray(int i) {
            return m4162a(i);
        }

        /* JADX INFO: renamed from: a */
        private static TruckPath m4161a(Parcel parcel) {
            return new TruckPath(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static TruckPath[] m4162a(int i) {
            return new TruckPath[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3855a;

    /* JADX INFO: renamed from: b */
    private long f3856b;

    /* JADX INFO: renamed from: c */
    private String f3857c;

    /* JADX INFO: renamed from: d */
    private float f3858d;

    /* JADX INFO: renamed from: e */
    private float f3859e;

    /* JADX INFO: renamed from: f */
    private int f3860f;

    /* JADX INFO: renamed from: g */
    private int f3861g;

    /* JADX INFO: renamed from: h */
    private List<TruckStep> f3862h;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getDistance() {
        return this.f3855a;
    }

    public long getDuration() {
        return this.f3856b;
    }

    public int getRestriction() {
        return this.f3861g;
    }

    public List<TruckStep> getSteps() {
        return this.f3862h;
    }

    public String getStrategy() {
        return this.f3857c;
    }

    public float getTollDistance() {
        return this.f3859e;
    }

    public float getTolls() {
        return this.f3858d;
    }

    public int getTotalTrafficlights() {
        return this.f3860f;
    }

    public void setDistance(float f) {
        this.f3855a = f;
    }

    public void setDuration(long j) {
        this.f3856b = j;
    }

    public void setRestriction(int i) {
        this.f3861g = i;
    }

    public void setSteps(List<TruckStep> list) {
        this.f3862h = list;
    }

    public void setStrategy(String str) {
        this.f3857c = str;
    }

    public void setTollDistance(float f) {
        this.f3859e = f;
    }

    public void setTolls(float f) {
        this.f3858d = f;
    }

    public void setTotalTrafficlights(int i) {
        this.f3860f = i;
    }

    public TruckPath() {
    }

    protected TruckPath(Parcel parcel) {
        this.f3855a = parcel.readFloat();
        this.f3856b = parcel.readLong();
        this.f3857c = parcel.readString();
        this.f3858d = parcel.readFloat();
        this.f3859e = parcel.readFloat();
        this.f3860f = parcel.readInt();
        this.f3861g = parcel.readInt();
        this.f3862h = parcel.createTypedArrayList(TruckStep.CREATOR);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeFloat(this.f3855a);
        parcel.writeLong(this.f3856b);
        parcel.writeString(this.f3857c);
        parcel.writeFloat(this.f3858d);
        parcel.writeFloat(this.f3859e);
        parcel.writeInt(this.f3860f);
        parcel.writeInt(this.f3861g);
        parcel.writeTypedList(this.f3862h);
    }
}
