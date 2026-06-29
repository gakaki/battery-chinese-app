package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DrivePathV2 extends Path implements Parcelable {
    public static final Parcelable.Creator<DrivePathV2> CREATOR = new Parcelable.Creator<DrivePathV2>() { // from class: com.amap.api.services.route.DrivePathV2.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ DrivePathV2[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DrivePathV2 createFromParcel(Parcel parcel) {
            return m4095a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DrivePathV2 m4095a(Parcel parcel) {
            return new DrivePathV2(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3606a;

    /* JADX INFO: renamed from: b */
    private List<DriveStepV2> f3607b;

    /* JADX INFO: renamed from: c */
    private int f3608c;

    /* JADX INFO: renamed from: d */
    private Cost f3609d;

    /* JADX INFO: renamed from: e */
    private ElecConsumeInfo f3610e;

    /* JADX INFO: renamed from: f */
    private List<ChargeStationInfo> f3611f;

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<ChargeStationInfo> getChargeStationInfo() {
        return this.f3611f;
    }

    public Cost getCost() {
        return this.f3609d;
    }

    public ElecConsumeInfo getElecConsumeInfo() {
        return this.f3610e;
    }

    public int getRestriction() {
        return this.f3608c;
    }

    public List<DriveStepV2> getSteps() {
        return this.f3607b;
    }

    public String getStrategy() {
        return this.f3606a;
    }

    public void setChargeStationInfo(List<ChargeStationInfo> list) {
        this.f3611f = list;
    }

    public void setCost(Cost cost) {
        this.f3609d = cost;
    }

    public void setElecConsumeInfo(ElecConsumeInfo elecConsumeInfo) {
        this.f3610e = elecConsumeInfo;
    }

    public void setRestriction(int i) {
        this.f3608c = i;
    }

    public void setSteps(List<DriveStepV2> list) {
        this.f3607b = list;
    }

    public void setStrategy(String str) {
        this.f3606a = str;
    }

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3607b);
    }

    public DrivePathV2(Parcel parcel) {
        super(parcel);
        this.f3607b = new ArrayList();
        this.f3611f = new ArrayList();
        this.f3606a = parcel.readString();
        this.f3607b = parcel.createTypedArrayList(DriveStepV2.CREATOR);
    }

    public DrivePathV2() {
        this.f3607b = new ArrayList();
        this.f3611f = new ArrayList();
    }
}
