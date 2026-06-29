package com.amap.api.services.route;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.services.route.RouteSearch;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DriveRoutePlanResult extends RoutePlanResult implements Parcelable {
    public static final Parcelable.Creator<DriveRoutePlanResult> CREATOR = new Parcelable.Creator<DriveRoutePlanResult>() { // from class: com.amap.api.services.route.DriveRoutePlanResult.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveRoutePlanResult createFromParcel(Parcel parcel) {
            return m4098a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ DriveRoutePlanResult[] newArray(int i) {
            return m4099a(i);
        }

        /* JADX INFO: renamed from: a */
        private static DriveRoutePlanResult m4098a(Parcel parcel) {
            return new DriveRoutePlanResult(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static DriveRoutePlanResult[] m4099a(int i) {
            return new DriveRoutePlanResult[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private List<DrivePlanPath> f3620a;

    /* JADX INFO: renamed from: b */
    private List<TimeInfo> f3621b;

    /* JADX INFO: renamed from: c */
    private RouteSearch.DrivePlanQuery f3622c;

    @Override // com.amap.api.services.route.RoutePlanResult, android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public List<DrivePlanPath> getPaths() {
        return this.f3620a;
    }

    public List<TimeInfo> getTimeInfos() {
        return this.f3621b;
    }

    public void setPaths(List<DrivePlanPath> list) {
        this.f3620a = list;
    }

    public void setTimeInfos(List<TimeInfo> list) {
        this.f3621b = list;
    }

    public void setDrivePlanQuery(RouteSearch.DrivePlanQuery drivePlanQuery) {
        this.f3622c = drivePlanQuery;
        RouteSearch.FromAndTo fromAndTo = drivePlanQuery.getFromAndTo();
        if (fromAndTo != null) {
            setStartPos(fromAndTo.getFrom());
            setTargetPos(fromAndTo.getTo());
        }
    }

    @Override // com.amap.api.services.route.RoutePlanResult, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeTypedList(this.f3620a);
        parcel.writeTypedList(this.f3621b);
        parcel.writeParcelable(this.f3622c, i);
    }

    public DriveRoutePlanResult(Parcel parcel) {
        super(parcel);
        this.f3620a = new ArrayList();
        this.f3621b = new ArrayList();
        this.f3620a = parcel.createTypedArrayList(DrivePlanPath.CREATOR);
        this.f3621b = parcel.createTypedArrayList(TimeInfo.CREATOR);
        this.f3622c = (RouteSearch.DrivePlanQuery) parcel.readParcelable(RouteSearch.DrivePlanQuery.class.getClassLoader());
    }

    public DriveRoutePlanResult() {
        this.f3620a = new ArrayList();
        this.f3621b = new ArrayList();
    }
}
