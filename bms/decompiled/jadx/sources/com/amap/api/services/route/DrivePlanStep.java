package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.LatLonPoint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DrivePlanStep implements Parcelable {
    public static final Parcelable.Creator<DrivePlanStep> CREATOR = new Parcelable.Creator<DrivePlanStep>() { // from class: com.amap.api.services.route.DrivePlanStep.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ DrivePlanStep[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DrivePlanStep createFromParcel(Parcel parcel) {
            return m4097a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DrivePlanStep m4097a(Parcel parcel) {
            return new DrivePlanStep(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3615a;

    /* JADX INFO: renamed from: b */
    private String f3616b;

    /* JADX INFO: renamed from: c */
    private float f3617c;

    /* JADX INFO: renamed from: d */
    private boolean f3618d;

    /* JADX INFO: renamed from: e */
    private List<LatLonPoint> f3619e;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3616b;
    }

    public float getDistance() {
        return this.f3617c;
    }

    public List<LatLonPoint> getPolyline() {
        return this.f3619e;
    }

    public String getRoad() {
        return this.f3615a;
    }

    public boolean getToll() {
        return this.f3618d;
    }

    public void setAdCode(String str) {
        this.f3616b = str;
    }

    public void setDistance(float f) {
        this.f3617c = f;
    }

    public void setPolyline(List<LatLonPoint> list) {
        this.f3619e = list;
    }

    public void setRoad(String str) {
        this.f3615a = str;
    }

    public void setToll(boolean z) {
        this.f3618d = z;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3615a);
        parcel.writeString(this.f3616b);
        parcel.writeFloat(this.f3617c);
        parcel.writeInt(this.f3618d ? 1 : 0);
        parcel.writeFloat(this.f3617c);
        parcel.writeTypedList(this.f3619e);
    }

    public DrivePlanStep(Parcel parcel) {
        this.f3619e = new ArrayList();
        this.f3615a = parcel.readString();
        this.f3616b = parcel.readString();
        this.f3617c = parcel.readFloat();
        this.f3618d = parcel.readInt() == 1;
        this.f3617c = parcel.readFloat();
        this.f3619e = parcel.createTypedArrayList(LatLonPoint.CREATOR);
    }

    public DrivePlanStep() {
        this.f3619e = new ArrayList();
    }
}
