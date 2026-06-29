package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearchV2;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DriveRouteResultV2 extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<DriveRouteResultV2> CREATOR = new Parcelable.Creator<DriveRouteResultV2>() { // from class: com.amap.api.services.route.DriveRouteResultV2.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveRouteResultV2 createFromParcel(Parcel parcel) {
            return m4102a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveRouteResultV2[] newArray(int i) {
            return m4103a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DriveRouteResultV2 m4102a(Parcel parcel) {
            return new DriveRouteResultV2(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DriveRouteResultV2[] m4103a(int i) {
            return new DriveRouteResultV2[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private float f3626a;

    /* JADX INFO: renamed from: b */
    private List<DrivePathV2> f3627b;

    /* JADX INFO: renamed from: c */
    private RouteSearchV2.DriveRouteQuery f3628c;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public RouteSearchV2.DriveRouteQuery getDriveQuery() {
        return this.f3628c;
    }

    public List<DrivePathV2> getPaths() {
        return this.f3627b;
    }

    public float getTaxiCost() {
        return this.f3626a;
    }

    public void setDriveQuery(RouteSearchV2.DriveRouteQuery driveRouteQuery) {
        this.f3628c = driveRouteQuery;
    }

    public void setPaths(List<DrivePathV2> list) {
        this.f3627b = list;
    }

    public void setTaxiCost(float f) {
        this.f3626a = f;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeFloat(this.f3626a);
        parcel.writeTypedList(this.f3627b);
        parcel.writeParcelable(this.f3628c, i);
    }

    public DriveRouteResultV2(Parcel parcel) {
        super(parcel);
        this.f3627b = new ArrayList();
        this.f3626a = parcel.readFloat();
        this.f3627b = parcel.createTypedArrayList(DrivePathV2.CREATOR);
        this.f3628c = (RouteSearchV2.DriveRouteQuery) parcel.readParcelable(RouteSearchV2.DriveRouteQuery.class.getClassLoader());
    }

    public DriveRouteResultV2() {
        this.f3627b = new ArrayList();
    }
}
