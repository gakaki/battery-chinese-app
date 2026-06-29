package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DrivePath extends Path implements Parcelable {
    public static final Parcelable.Creator<DrivePath> CREATOR = new Parcelable.Creator<DrivePath>() { // from class: com.amap.api.services.route.DrivePath.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ DrivePath[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DrivePath createFromParcel(Parcel parcel) {
            return m4094a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DrivePath m4094a(Parcel parcel) {
            return new DrivePath(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3600a;

    /* JADX INFO: renamed from: b */
    private float f3601b;

    /* JADX INFO: renamed from: c */
    private float f3602c;

    /* JADX INFO: renamed from: d */
    private int f3603d;

    /* JADX INFO: renamed from: e */
    private List<DriveStep> f3604e;

    /* JADX INFO: renamed from: f */
    private int f3605f;

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public int getRestriction() {
        return this.f3605f;
    }

    public List<DriveStep> getSteps() {
        return this.f3604e;
    }

    public String getStrategy() {
        return this.f3600a;
    }

    public float getTollDistance() {
        return this.f3602c;
    }

    public float getTolls() {
        return this.f3601b;
    }

    public int getTotalTrafficlights() {
        return this.f3603d;
    }

    public void setRestriction(int i) {
        this.f3605f = i;
    }

    public void setSteps(List<DriveStep> list) {
        this.f3604e = list;
    }

    public void setStrategy(String str) {
        this.f3600a = str;
    }

    public void setTollDistance(float f) {
        this.f3602c = f;
    }

    public void setTolls(float f) {
        this.f3601b = f;
    }

    public void setTotalTrafficlights(int i) {
        this.f3603d = i;
    }

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeString(this.f3600a);
        parcel.writeFloat(this.f3601b);
        parcel.writeFloat(this.f3602c);
        parcel.writeTypedList(this.f3604e);
        parcel.writeInt(this.f3603d);
    }

    public DrivePath(Parcel parcel) {
        super(parcel);
        this.f3604e = new ArrayList();
        this.f3600a = parcel.readString();
        this.f3601b = parcel.readFloat();
        this.f3602c = parcel.readFloat();
        this.f3604e = parcel.createTypedArrayList(DriveStep.CREATOR);
        this.f3603d = parcel.readInt();
    }

    public DrivePath() {
        this.f3604e = new ArrayList();
    }
}
