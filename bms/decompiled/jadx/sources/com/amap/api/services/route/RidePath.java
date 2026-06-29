package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RidePath extends Path implements Parcelable {
    public static final Parcelable.Creator<RidePath> CREATOR = new Parcelable.Creator<RidePath>() { // from class: com.amap.api.services.route.RidePath.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ RidePath[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ RidePath createFromParcel(Parcel parcel) {
            return m4113a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static RidePath m4113a(Parcel parcel) {
            return new RidePath(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private List<RideStep> f3673a;

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<RideStep> getSteps() {
        return this.f3673a;
    }

    public void setSteps(List<RideStep> list) {
        this.f3673a = list;
    }

    @Override // com.amap.api.services.route.Path, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3673a);
    }

    public RidePath(Parcel parcel) {
        super(parcel);
        this.f3673a = new ArrayList();
        this.f3673a = parcel.createTypedArrayList(RideStep.CREATOR);
    }

    public RidePath() {
        this.f3673a = new ArrayList();
    }
}
