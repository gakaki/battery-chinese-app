package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DrivePlanPath implements Parcelable {
    public static final Parcelable.Creator<DrivePlanPath> CREATOR = new Parcelable.Creator<DrivePlanPath>() { // from class: com.amap.api.services.route.DrivePlanPath.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ DrivePlanPath[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DrivePlanPath createFromParcel(Parcel parcel) {
            return m4096a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DrivePlanPath m4096a(Parcel parcel) {
            return new DrivePlanPath(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    float f3612a;

    /* JADX INFO: renamed from: b */
    int f3613b;

    /* JADX INFO: renamed from: c */
    private List<DrivePlanStep> f3614c;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public float getDistance() {
        return this.f3612a;
    }

    public List<DrivePlanStep> getSteps() {
        return this.f3614c;
    }

    public float getTrafficLights() {
        return this.f3613b;
    }

    public void setDistance(float f) {
        this.f3612a = f;
    }

    public void setSteps(List<DrivePlanStep> list) {
        this.f3614c = list;
    }

    public void setTrafficLights(int i) {
        this.f3613b = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeFloat(this.f3612a);
        parcel.writeInt(this.f3613b);
        parcel.writeTypedList(this.f3614c);
    }

    public DrivePlanPath(Parcel parcel) {
        this.f3614c = new ArrayList();
        this.f3612a = parcel.readFloat();
        this.f3613b = parcel.readInt();
        this.f3614c = parcel.createTypedArrayList(DrivePlanStep.CREATOR);
    }

    public DrivePlanPath() {
        this.f3614c = new ArrayList();
    }
}
