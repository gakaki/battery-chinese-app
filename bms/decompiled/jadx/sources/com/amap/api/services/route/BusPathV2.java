package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusPathV2 extends Path implements Parcelable {
    public static final Parcelable.Creator<BusPathV2> CREATOR = new Parcelable.Creator<BusPathV2>() { // from class: com.amap.api.services.route.BusPathV2.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ BusPathV2[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusPathV2 createFromParcel(Parcel parcel) {
            return m4079a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusPathV2 m4079a(Parcel parcel) {
            return new BusPathV2(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3541a;

    /* JADX INFO: renamed from: b */
    private boolean f3542b;

    /* JADX INFO: renamed from: c */
    private float f3543c;

    /* JADX INFO: renamed from: d */
    private float f3544d;

    /* JADX INFO: renamed from: e */
    private List<BusStepV2> f3545e;

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getBusDistance() {
        return this.f3544d;
    }

    public float getCost() {
        return this.f3541a;
    }

    public List<BusStepV2> getSteps() {
        return this.f3545e;
    }

    public float getWalkDistance() {
        return this.f3543c;
    }

    public boolean isNightBus() {
        return this.f3542b;
    }

    public void setBusDistance(float f) {
        this.f3544d = f;
    }

    public void setCost(float f) {
        this.f3541a = f;
    }

    public void setNightBus(boolean z) {
        this.f3542b = z;
    }

    public void setSteps(List<BusStepV2> list) {
        this.f3545e = list;
    }

    public void setWalkDistance(float f) {
        this.f3543c = f;
    }

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3541a);
        parcel.writeBooleanArray(new boolean[]{this.f3542b});
        parcel.writeFloat(this.f3543c);
        parcel.writeFloat(this.f3544d);
        parcel.writeTypedList(this.f3545e);
    }

    public BusPathV2(Parcel parcel) {
        super(parcel);
        this.f3545e = new ArrayList();
        this.f3541a = parcel.readFloat();
        boolean[] zArr = new boolean[1];
        parcel.readBooleanArray(zArr);
        this.f3542b = zArr[0];
        this.f3543c = parcel.readFloat();
        this.f3544d = parcel.readFloat();
        this.f3545e = parcel.createTypedArrayList(BusStepV2.CREATOR);
    }

    public BusPathV2() {
        this.f3545e = new ArrayList();
    }
}
