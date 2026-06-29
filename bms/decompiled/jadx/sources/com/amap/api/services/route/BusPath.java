package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BusPath extends Path implements Parcelable {
    public static final Parcelable.Creator<BusPath> CREATOR = new Parcelable.Creator<BusPath>() { // from class: com.amap.api.services.route.BusPath.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ BusPath[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ BusPath createFromParcel(Parcel parcel) {
            return m4078a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static BusPath m4078a(Parcel parcel) {
            return new BusPath(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3536a;

    /* JADX INFO: renamed from: b */
    private boolean f3537b;

    /* JADX INFO: renamed from: c */
    private float f3538c;

    /* JADX INFO: renamed from: d */
    private float f3539d;

    /* JADX INFO: renamed from: e */
    private List<BusStep> f3540e;

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getBusDistance() {
        return this.f3539d;
    }

    public float getCost() {
        return this.f3536a;
    }

    public List<BusStep> getSteps() {
        return this.f3540e;
    }

    public float getWalkDistance() {
        return this.f3538c;
    }

    public boolean isNightBus() {
        return this.f3537b;
    }

    public void setBusDistance(float f) {
        this.f3539d = f;
    }

    public void setCost(float f) {
        this.f3536a = f;
    }

    public void setNightBus(boolean z) {
        this.f3537b = z;
    }

    public void setSteps(List<BusStep> list) {
        this.f3540e = list;
    }

    public void setWalkDistance(float f) {
        this.f3538c = f;
    }

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3536a);
        parcel.writeBooleanArray(new boolean[]{this.f3537b});
        parcel.writeFloat(this.f3538c);
        parcel.writeFloat(this.f3539d);
        parcel.writeTypedList(this.f3540e);
    }

    public BusPath(Parcel parcel) {
        super(parcel);
        this.f3540e = new ArrayList();
        this.f3536a = parcel.readFloat();
        boolean[] zArr = new boolean[1];
        parcel.readBooleanArray(zArr);
        this.f3537b = zArr[0];
        this.f3538c = parcel.readFloat();
        this.f3539d = parcel.readFloat();
        this.f3540e = parcel.createTypedArrayList(BusStep.CREATOR);
    }

    public BusPath() {
        this.f3540e = new ArrayList();
    }
}
