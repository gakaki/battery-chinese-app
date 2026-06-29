package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class WalkRouteResult extends RouteResult implements Parcelable {
    public static final Parcelable.Creator<WalkRouteResult> CREATOR = new Parcelable.Creator<WalkRouteResult>() { // from class: com.amap.api.services.route.WalkRouteResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ WalkRouteResult createFromParcel(Parcel parcel) {
            return m4168a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ WalkRouteResult[] newArray(int i) {
            return m4169a(i);
        }

        /* JADX INFO: renamed from: a */
        private static WalkRouteResult m4168a(Parcel parcel) {
            return new WalkRouteResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static WalkRouteResult[] m4169a(int i) {
            return new WalkRouteResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private List<WalkPath> f3881a;

    /* JADX INFO: renamed from: b */
    private RouteSearch.WalkRouteQuery f3882b;

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<WalkPath> getPaths() {
        return this.f3881a;
    }

    public RouteSearch.WalkRouteQuery getWalkQuery() {
        return this.f3882b;
    }

    public void setPaths(List<WalkPath> list) {
        this.f3881a = list;
    }

    public void setWalkQuery(RouteSearch.WalkRouteQuery walkRouteQuery) {
        this.f3882b = walkRouteQuery;
    }

    @Override // com.amap.api.services.route.RouteResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3881a);
        parcel.writeParcelable(this.f3882b, i);
    }

    public WalkRouteResult(Parcel parcel) {
        super(parcel);
        this.f3881a = new ArrayList();
        this.f3881a = parcel.createTypedArrayList(WalkPath.CREATOR);
        this.f3882b = (RouteSearch.WalkRouteQuery) parcel.readParcelable(RouteSearch.WalkRouteQuery.class.getClassLoader());
    }

    public WalkRouteResult() {
        this.f3881a = new ArrayList();
    }
}
