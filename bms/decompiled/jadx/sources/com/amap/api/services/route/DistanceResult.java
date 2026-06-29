package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.DistanceSearch;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DistanceResult implements Parcelable {
    public static final Parcelable.Creator<DistanceResult> CREATOR = new Parcelable.Creator<DistanceResult>() { // from class: com.amap.api.services.route.DistanceResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistanceResult createFromParcel(Parcel parcel) {
            return m4088a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DistanceResult[] newArray(int i) {
            return m4089a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DistanceResult m4088a(Parcel parcel) {
            return new DistanceResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DistanceResult[] m4089a(int i) {
            return new DistanceResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private DistanceSearch.DistanceQuery f3588a;

    /* JADX INFO: renamed from: b */
    private List<DistanceItem> f3589b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public DistanceSearch.DistanceQuery getDistanceQuery() {
        return this.f3588a;
    }

    public List<DistanceItem> getDistanceResults() {
        return this.f3589b;
    }

    public void setDistanceQuery(DistanceSearch.DistanceQuery distanceQuery) {
        this.f3588a = distanceQuery;
    }

    public void setDistanceResults(List<DistanceItem> list) {
        this.f3589b = list;
    }

    public DistanceResult() {
        this.f3589b = null;
    }

    protected DistanceResult(Parcel parcel) {
        this.f3589b = null;
        this.f3589b = parcel.createTypedArrayList(DistanceItem.CREATOR);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeTypedList(this.f3589b);
    }
}
