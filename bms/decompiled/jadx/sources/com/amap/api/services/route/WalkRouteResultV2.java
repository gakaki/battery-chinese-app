package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearchV2;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class WalkRouteResultV2 extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<WalkRouteResultV2> CREATOR = new Parcelable.Creator<WalkRouteResultV2>() { // from class: com.amap.api.services.route.WalkRouteResultV2.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ WalkRouteResultV2 createFromParcel(Parcel parcel) {
            return m4170a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ WalkRouteResultV2[] newArray(int i) {
            return m4171a(i);
        }

        /* JADX INFO: renamed from: a */
        private static WalkRouteResultV2 m4170a(Parcel parcel) {
            return new WalkRouteResultV2(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static WalkRouteResultV2[] m4171a(int i) {
            return new WalkRouteResultV2[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private List<WalkPath> f3883a;

    /* JADX INFO: renamed from: b */
    private RouteSearchV2.WalkRouteQuery f3884b;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<WalkPath> getPaths() {
        return this.f3883a;
    }

    public RouteSearchV2.WalkRouteQuery getWalkQuery() {
        return this.f3884b;
    }

    public void setPaths(List<WalkPath> list) {
        this.f3883a = list;
    }

    public void setWalkQuery(RouteSearchV2.WalkRouteQuery walkRouteQuery) {
        this.f3884b = walkRouteQuery;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3883a);
        parcel.writeParcelable(this.f3884b, i);
    }

    public WalkRouteResultV2(Parcel parcel) {
        super(parcel);
        this.f3883a = new ArrayList();
        this.f3883a = parcel.createTypedArrayList(WalkPath.CREATOR);
        this.f3884b = (RouteSearchV2.WalkRouteQuery) parcel.readParcelable(RouteSearchV2.WalkRouteQuery.class.getClassLoader());
    }

    public WalkRouteResultV2() {
        this.f3883a = new ArrayList();
    }
}
