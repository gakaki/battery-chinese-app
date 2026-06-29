package com.amap.api.services.district;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.core.AMapException;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class DistrictResult implements Parcelable {
    public Parcelable.Creator<DistrictResult> CREATOR;

    /* JADX INFO: renamed from: a */
    private DistrictSearchQuery f3322a;

    /* JADX INFO: renamed from: b */
    private ArrayList<DistrictItem> f3323b;

    /* JADX INFO: renamed from: c */
    private int f3324c;

    /* JADX INFO: renamed from: d */
    private AMapException f3325d;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final AMapException getAMapException() {
        return this.f3325d;
    }

    public final ArrayList<DistrictItem> getDistrict() {
        return this.f3323b;
    }

    public final int getPageCount() {
        return this.f3324c;
    }

    public final DistrictSearchQuery getQuery() {
        return this.f3322a;
    }

    public final void setAMapException(AMapException aMapException) {
        this.f3325d = aMapException;
    }

    public final void setDistrict(ArrayList<DistrictItem> arrayList) {
        this.f3323b = arrayList;
    }

    public final void setPageCount(int i) {
        this.f3324c = i;
    }

    public final void setQuery(DistrictSearchQuery districtSearchQuery) {
        this.f3322a = districtSearchQuery;
    }

    public DistrictResult(DistrictSearchQuery districtSearchQuery, ArrayList<DistrictItem> arrayList) {
        this.f3323b = new ArrayList<>();
        this.CREATOR = new Parcelable.Creator<DistrictResult>() { // from class: com.amap.api.services.district.DistrictResult.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistrictResult createFromParcel(Parcel parcel) {
                return m4039a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistrictResult[] newArray(int i) {
                return m4040a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DistrictResult m4039a(Parcel parcel) {
                return new DistrictResult(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static DistrictResult[] m4040a(int i) {
                return new DistrictResult[i];
            }
        };
        this.f3322a = districtSearchQuery;
        this.f3323b = arrayList;
    }

    public DistrictResult() {
        this.f3323b = new ArrayList<>();
        this.CREATOR = new Parcelable.Creator<DistrictResult>() { // from class: com.amap.api.services.district.DistrictResult.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistrictResult createFromParcel(Parcel parcel) {
                return m4039a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistrictResult[] newArray(int i) {
                return m4040a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DistrictResult m4039a(Parcel parcel) {
                return new DistrictResult(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static DistrictResult[] m4040a(int i) {
                return new DistrictResult[i];
            }
        };
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeParcelable(this.f3322a, i);
        parcel.writeTypedList(this.f3323b);
    }

    protected DistrictResult(Parcel parcel) {
        this.f3323b = new ArrayList<>();
        this.CREATOR = new Parcelable.Creator<DistrictResult>() { // from class: com.amap.api.services.district.DistrictResult.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistrictResult createFromParcel(Parcel parcel2) {
                return m4039a(parcel2);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DistrictResult[] newArray(int i) {
                return m4040a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DistrictResult m4039a(Parcel parcel2) {
                return new DistrictResult(parcel2);
            }

            /* JADX INFO: renamed from: a */
            private static DistrictResult[] m4040a(int i) {
                return new DistrictResult[i];
            }
        };
        this.f3322a = (DistrictSearchQuery) parcel.readParcelable(DistrictSearchQuery.class.getClassLoader());
        this.f3323b = parcel.createTypedArrayList(DistrictItem.CREATOR);
    }

    public final int hashCode() {
        DistrictSearchQuery districtSearchQuery = this.f3322a;
        int iHashCode = ((districtSearchQuery == null ? 0 : districtSearchQuery.hashCode()) + 31) * 31;
        ArrayList<DistrictItem> arrayList = this.f3323b;
        return iHashCode + (arrayList != null ? arrayList.hashCode() : 0);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        DistrictResult districtResult = (DistrictResult) obj;
        DistrictSearchQuery districtSearchQuery = this.f3322a;
        if (districtSearchQuery == null) {
            if (districtResult.f3322a != null) {
                return false;
            }
        } else if (!districtSearchQuery.equals(districtResult.f3322a)) {
            return false;
        }
        ArrayList<DistrictItem> arrayList = this.f3323b;
        if (arrayList == null) {
            if (districtResult.f3323b != null) {
                return false;
            }
        } else if (!arrayList.equals(districtResult.f3323b)) {
            return false;
        }
        return true;
    }

    public final String toString() {
        return "DistrictResult [mDisQuery=" + this.f3322a + ", mDistricts=" + this.f3323b + Operators.ARRAY_END_STR;
    }
}
