package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DriveRouteResult extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<DriveRouteResult> CREATOR = new Parcelable.Creator<DriveRouteResult>() { // from class: com.amap.api.services.route.DriveRouteResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveRouteResult createFromParcel(Parcel parcel) {
            return m4100a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveRouteResult[] newArray(int i) {
            return m4101a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DriveRouteResult m4100a(Parcel parcel) {
            return new DriveRouteResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DriveRouteResult[] m4101a(int i) {
            return new DriveRouteResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3623a;

    /* JADX INFO: renamed from: b */
    private List<DrivePath> f3624b;

    /* JADX INFO: renamed from: c */
    private RouteSearch.DriveRouteQuery f3625c;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public RouteSearch.DriveRouteQuery getDriveQuery() {
        return this.f3625c;
    }

    public List<DrivePath> getPaths() {
        return this.f3624b;
    }

    public float getTaxiCost() {
        return this.f3623a;
    }

    public void setDriveQuery(RouteSearch.DriveRouteQuery driveRouteQuery) {
        this.f3625c = driveRouteQuery;
    }

    public void setPaths(List<DrivePath> list) {
        this.f3624b = list;
    }

    public void setTaxiCost(float f) {
        this.f3623a = f;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3623a);
        parcel.writeTypedList(this.f3624b);
        parcel.writeParcelable(this.f3625c, i);
    }

    public DriveRouteResult(Parcel parcel) {
        super(parcel);
        this.f3624b = new ArrayList();
        this.f3623a = parcel.readFloat();
        this.f3624b = parcel.createTypedArrayList(DrivePath.CREATOR);
        this.f3625c = (RouteSearch.DriveRouteQuery) parcel.readParcelable(RouteSearch.DriveRouteQuery.class.getClassLoader());
    }

    public DriveRouteResult() {
        this.f3624b = new ArrayList();
    }
}
