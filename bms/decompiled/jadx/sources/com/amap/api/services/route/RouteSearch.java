package com.amap.api.services.route;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0702hu;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.IRouteSearch;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RouteSearch {
    public static final int BUS_COMFORTABLE = 4;
    public static final int BUS_DEFAULT = 0;
    public static final int BUS_LEASE_CHANGE = 2;
    public static final int BUS_LEASE_WALK = 3;
    public static final int BUS_NO_SUBWAY = 5;
    public static final int BUS_SAVE_MONEY = 1;
    public static final int BusComfortable = 4;
    public static final int BusDefault = 0;
    public static final int BusLeaseChange = 2;
    public static final int BusLeaseWalk = 3;
    public static final int BusNoSubway = 5;
    public static final int BusSaveMoney = 1;
    public static final int DRIVEING_PLAN_AVOID_CONGESTION_CHOICE_HIGHWAY = 9;
    public static final int DRIVEING_PLAN_AVOID_CONGESTION_FASTEST_SAVE_MONEY = 11;
    public static final int DRIVEING_PLAN_AVOID_CONGESTION_NO_HIGHWAY = 4;
    public static final int DRIVEING_PLAN_AVOID_CONGESTION_SAVE_MONEY = 6;
    public static final int DRIVEING_PLAN_AVOID_CONGESTION_SAVE_MONEY_NO_HIGHWAY = 7;
    public static final int DRIVEING_PLAN_CHOICE_HIGHWAY = 8;
    public static final int DRIVEING_PLAN_DEFAULT = 1;
    public static final int DRIVEING_PLAN_FASTEST_SHORTEST = 10;
    public static final int DRIVEING_PLAN_NO_HIGHWAY = 2;
    public static final int DRIVEING_PLAN_SAVE_MONEY = 3;
    public static final int DRIVEING_PLAN_SAVE_MONEY_NO_HIGHWAY = 5;
    public static final String DRIVING_EXCLUDE_FERRY = "ferry";
    public static final String DRIVING_EXCLUDE_MOTORWAY = "motorway";
    public static final String DRIVING_EXCLUDE_TOLL = "toll";
    public static final int DRIVING_MULTI_CHOICE_AVOID_CONGESTION = 12;
    public static final int DRIVING_MULTI_CHOICE_AVOID_CONGESTION_NO_HIGHWAY = 15;
    public static final int DRIVING_MULTI_CHOICE_AVOID_CONGESTION_NO_HIGHWAY_SAVE_MONEY = 18;
    public static final int DRIVING_MULTI_CHOICE_AVOID_CONGESTION_SAVE_MONEY = 17;
    public static final int DRIVING_MULTI_CHOICE_HIGHWAY = 19;
    public static final int DRIVING_MULTI_CHOICE_HIGHWAY_AVOID_CONGESTION = 20;
    public static final int DRIVING_MULTI_CHOICE_NO_HIGHWAY = 13;
    public static final int DRIVING_MULTI_CHOICE_SAVE_MONEY = 14;
    public static final int DRIVING_MULTI_CHOICE_SAVE_MONEY_NO_HIGHWAY = 16;
    public static final int DRIVING_MULTI_STRATEGY_FASTEST_SAVE_MONEY_SHORTEST = 5;
    public static final int DRIVING_MULTI_STRATEGY_FASTEST_SHORTEST = 11;
    public static final int DRIVING_MULTI_STRATEGY_FASTEST_SHORTEST_AVOID_CONGESTION = 10;
    public static final int DRIVING_NORMAL_CAR = 0;
    public static final int DRIVING_PLUGIN_HYBRID_CAR = 2;
    public static final int DRIVING_PURE_ELECTRIC_VEHICLE = 1;
    public static final int DRIVING_SINGLE_AVOID_CONGESTION = 4;
    public static final int DRIVING_SINGLE_DEFAULT = 0;
    public static final int DRIVING_SINGLE_NO_EXPRESSWAYS = 3;
    public static final int DRIVING_SINGLE_NO_HIGHWAY = 6;
    public static final int DRIVING_SINGLE_NO_HIGHWAY_SAVE_MONEY = 7;
    public static final int DRIVING_SINGLE_NO_HIGHWAY_SAVE_MONEY_AVOID_CONGESTION = 9;
    public static final int DRIVING_SINGLE_SAVE_MONEY = 1;
    public static final int DRIVING_SINGLE_SAVE_MONEY_AVOID_CONGESTION = 8;
    public static final int DRIVING_SINGLE_SHORTEST = 2;
    public static final int DrivingAvoidCongestion = 4;
    public static final int DrivingDefault = 0;
    public static final int DrivingMultiStrategy = 5;
    public static final int DrivingNoExpressways = 3;
    public static final int DrivingNoHighAvoidCongestionSaveMoney = 9;
    public static final int DrivingNoHighWay = 6;
    public static final int DrivingNoHighWaySaveMoney = 7;
    public static final int DrivingSaveMoney = 1;
    public static final int DrivingSaveMoneyAvoidCongestion = 8;
    public static final int DrivingShortDistance = 2;
    public static final String EXTENSIONS_ALL = "all";
    public static final String EXTENSIONS_BASE = "base";
    public static final int RIDING_DEFAULT = 0;
    public static final int RIDING_FAST = 2;
    public static final int RIDING_RECOMMEND = 1;
    public static final int RidingDefault = 0;
    public static final int RidingFast = 2;
    public static final int RidingRecommend = 1;
    public static final int TRUCK_AVOID_CONGESTION = 1;
    public static final int TRUCK_AVOID_CONGESTION_CHOICE_HIGHWAY = 9;
    public static final int TRUCK_AVOID_CONGESTION_NO_HIGHWAY = 4;
    public static final int TRUCK_AVOID_CONGESTION__SAVE_MONEY = 6;
    public static final int TRUCK_AVOID_CONGESTION__SAVE_MONEY_NO_HIGHWAY = 7;
    public static final int TRUCK_CHOICE_HIGHWAY = 8;
    public static final int TRUCK_NO_HIGHWAY = 2;
    public static final int TRUCK_SAVE_MONEY = 3;
    public static final int TRUCK_SAVE_MONEY_NO_HIGHWAY = 5;
    public static final int TRUCK_SIZE_HEAVY = 4;
    public static final int TRUCK_SIZE_LIGHT = 2;
    public static final int TRUCK_SIZE_MEDIUM = 3;
    public static final int TRUCK_SIZE_MINI = 1;
    public static final int WALK_DEFAULT = 0;
    public static final int WALK_MULTI_PATH = 1;
    public static final int WalkDefault = 0;
    public static final int WalkMultipath = 1;

    /* JADX INFO: renamed from: a */
    private IRouteSearch f3708a;

    public interface OnRoutePlanSearchListener {
        void onDriveRoutePlanSearched(DriveRoutePlanResult driveRoutePlanResult, int i);
    }

    public interface OnRouteSearchListener {
        void onBusRouteSearched(BusRouteResult busRouteResult, int i);

        void onDriveRouteSearched(DriveRouteResult driveRouteResult, int i);

        void onRideRouteSearched(RideRouteResult rideRouteResult, int i);

        void onWalkRouteSearched(WalkRouteResult walkRouteResult, int i);
    }

    public interface OnTruckRouteSearchListener {
        void onTruckRouteSearched(TruckRouteRestult truckRouteRestult, int i);
    }

    public RouteSearch(Context context) throws AMapException {
        if (this.f3708a == null) {
            try {
                this.f3708a = new C0702hu(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public void setRouteSearchListener(OnRouteSearchListener onRouteSearchListener) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.setRouteSearchListener(onRouteSearchListener);
        }
    }

    public void setOnTruckRouteSearchListener(OnTruckRouteSearchListener onTruckRouteSearchListener) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.setOnTruckRouteSearchListener(onTruckRouteSearchListener);
        }
    }

    public void setOnRoutePlanSearchListener(OnRoutePlanSearchListener onRoutePlanSearchListener) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.setOnRoutePlanSearchListener(onRoutePlanSearchListener);
        }
    }

    public WalkRouteResult calculateWalkRoute(WalkRouteQuery walkRouteQuery) throws AMapException {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            return iRouteSearch.calculateWalkRoute(walkRouteQuery);
        }
        return null;
    }

    public void calculateWalkRouteAsyn(WalkRouteQuery walkRouteQuery) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.calculateWalkRouteAsyn(walkRouteQuery);
        }
    }

    public BusRouteResult calculateBusRoute(BusRouteQuery busRouteQuery) throws AMapException {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            return iRouteSearch.calculateBusRoute(busRouteQuery);
        }
        return null;
    }

    public void calculateBusRouteAsyn(BusRouteQuery busRouteQuery) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.calculateBusRouteAsyn(busRouteQuery);
        }
    }

    public DriveRouteResult calculateDriveRoute(DriveRouteQuery driveRouteQuery) throws AMapException {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            return iRouteSearch.calculateDriveRoute(driveRouteQuery);
        }
        return null;
    }

    public void calculateDriveRouteAsyn(DriveRouteQuery driveRouteQuery) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.calculateDriveRouteAsyn(driveRouteQuery);
        }
    }

    public void calculateRideRouteAsyn(RideRouteQuery rideRouteQuery) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.calculateRideRouteAsyn(rideRouteQuery);
        }
    }

    public RideRouteResult calculateRideRoute(RideRouteQuery rideRouteQuery) throws AMapException {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            return iRouteSearch.calculateRideRoute(rideRouteQuery);
        }
        return null;
    }

    public TruckRouteRestult calculateTruckRoute(TruckRouteQuery truckRouteQuery) throws AMapException {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            return iRouteSearch.calculateTruckRoute(truckRouteQuery);
        }
        return null;
    }

    public void calculateTruckRouteAsyn(TruckRouteQuery truckRouteQuery) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.calculateTruckRouteAsyn(truckRouteQuery);
        }
    }

    public DriveRoutePlanResult calculateDrivePlan(DrivePlanQuery drivePlanQuery) throws AMapException {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            return iRouteSearch.calculateDrivePlan(drivePlanQuery);
        }
        return null;
    }

    public void calculateDrivePlanAsyn(DrivePlanQuery drivePlanQuery) {
        IRouteSearch iRouteSearch = this.f3708a;
        if (iRouteSearch != null) {
            iRouteSearch.calculateDrivePlanAsyn(drivePlanQuery);
        }
    }

    public static class FromAndTo implements Parcelable, Cloneable {
        public static final Parcelable.Creator<FromAndTo> CREATOR = new Parcelable.Creator<FromAndTo>() { // from class: com.amap.api.services.route.RouteSearch.FromAndTo.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ FromAndTo createFromParcel(Parcel parcel) {
                return m4134a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ FromAndTo[] newArray(int i) {
                return m4135a(i);
            }

            /* JADX INFO: renamed from: a */
            private static FromAndTo m4134a(Parcel parcel) {
                return new FromAndTo(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static FromAndTo[] m4135a(int i) {
                return new FromAndTo[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3731a;

        /* JADX INFO: renamed from: b */
        private LatLonPoint f3732b;

        /* JADX INFO: renamed from: c */
        private String f3733c;

        /* JADX INFO: renamed from: d */
        private String f3734d;

        /* JADX INFO: renamed from: e */
        private String f3735e;

        /* JADX INFO: renamed from: f */
        private String f3736f;

        /* JADX INFO: renamed from: g */
        private String f3737g;

        /* JADX INFO: renamed from: h */
        private String f3738h;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getDestinationPoiID() {
            return this.f3734d;
        }

        public String getDestinationType() {
            return this.f3736f;
        }

        public LatLonPoint getFrom() {
            return this.f3731a;
        }

        public String getOriginType() {
            return this.f3735e;
        }

        public String getPlateNumber() {
            return this.f3738h;
        }

        public String getPlateProvince() {
            return this.f3737g;
        }

        public String getStartPoiID() {
            return this.f3733c;
        }

        public LatLonPoint getTo() {
            return this.f3732b;
        }

        public void setDestinationPoiID(String str) {
            this.f3734d = str;
        }

        public void setDestinationType(String str) {
            this.f3736f = str;
        }

        public void setOriginType(String str) {
            this.f3735e = str;
        }

        public void setPlateNumber(String str) {
            this.f3738h = str;
        }

        public void setPlateProvince(String str) {
            this.f3737g = str;
        }

        public void setStartPoiID(String str) {
            this.f3733c = str;
        }

        public FromAndTo(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3731a = latLonPoint;
            this.f3732b = latLonPoint2;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3731a, i);
            parcel.writeParcelable(this.f3732b, i);
            parcel.writeString(this.f3733c);
            parcel.writeString(this.f3734d);
            parcel.writeString(this.f3735e);
            parcel.writeString(this.f3736f);
        }

        public FromAndTo(Parcel parcel) {
            this.f3731a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
            this.f3732b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
            this.f3733c = parcel.readString();
            this.f3734d = parcel.readString();
            this.f3735e = parcel.readString();
            this.f3736f = parcel.readString();
        }

        public FromAndTo() {
        }

        public int hashCode() {
            String str = this.f3734d;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            LatLonPoint latLonPoint = this.f3731a;
            int iHashCode2 = (iHashCode + (latLonPoint == null ? 0 : latLonPoint.hashCode())) * 31;
            String str2 = this.f3733c;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            LatLonPoint latLonPoint2 = this.f3732b;
            int iHashCode4 = (iHashCode3 + (latLonPoint2 == null ? 0 : latLonPoint2.hashCode())) * 31;
            String str3 = this.f3735e;
            int iHashCode5 = (iHashCode4 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.f3736f;
            return iHashCode5 + (str4 != null ? str4.hashCode() : 0);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            FromAndTo fromAndTo = (FromAndTo) obj;
            String str = this.f3734d;
            if (str == null) {
                if (fromAndTo.f3734d != null) {
                    return false;
                }
            } else if (!str.equals(fromAndTo.f3734d)) {
                return false;
            }
            LatLonPoint latLonPoint = this.f3731a;
            if (latLonPoint == null) {
                if (fromAndTo.f3731a != null) {
                    return false;
                }
            } else if (!latLonPoint.equals(fromAndTo.f3731a)) {
                return false;
            }
            String str2 = this.f3733c;
            if (str2 == null) {
                if (fromAndTo.f3733c != null) {
                    return false;
                }
            } else if (!str2.equals(fromAndTo.f3733c)) {
                return false;
            }
            LatLonPoint latLonPoint2 = this.f3732b;
            if (latLonPoint2 == null) {
                if (fromAndTo.f3732b != null) {
                    return false;
                }
            } else if (!latLonPoint2.equals(fromAndTo.f3732b)) {
                return false;
            }
            String str3 = this.f3735e;
            if (str3 == null) {
                if (fromAndTo.f3735e != null) {
                    return false;
                }
            } else if (!str3.equals(fromAndTo.f3735e)) {
                return false;
            }
            String str4 = this.f3736f;
            if (str4 == null) {
                if (fromAndTo.f3736f != null) {
                    return false;
                }
            } else if (!str4.equals(fromAndTo.f3736f)) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public FromAndTo m7805clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "FromAndToclone");
            }
            FromAndTo fromAndTo = new FromAndTo(this.f3731a, this.f3732b);
            fromAndTo.setStartPoiID(this.f3733c);
            fromAndTo.setDestinationPoiID(this.f3734d);
            fromAndTo.setOriginType(this.f3735e);
            fromAndTo.setDestinationType(this.f3736f);
            return fromAndTo;
        }
    }

    public static class BusRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<BusRouteQuery> CREATOR = new Parcelable.Creator<BusRouteQuery>() { // from class: com.amap.api.services.route.RouteSearch.BusRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ BusRouteQuery createFromParcel(Parcel parcel) {
                return m4128a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ BusRouteQuery[] newArray(int i) {
                return m4129a(i);
            }

            /* JADX INFO: renamed from: a */
            private static BusRouteQuery m4128a(Parcel parcel) {
                return new BusRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static BusRouteQuery[] m4129a(int i) {
                return new BusRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3709a;

        /* JADX INFO: renamed from: b */
        private int f3710b;

        /* JADX INFO: renamed from: c */
        private String f3711c;

        /* JADX INFO: renamed from: d */
        private String f3712d;

        /* JADX INFO: renamed from: e */
        private int f3713e;

        /* JADX INFO: renamed from: f */
        private String f3714f;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getCity() {
            return this.f3711c;
        }

        public String getCityd() {
            return this.f3712d;
        }

        public String getExtensions() {
            return this.f3714f;
        }

        public FromAndTo getFromAndTo() {
            return this.f3709a;
        }

        public int getMode() {
            return this.f3710b;
        }

        public int getNightFlag() {
            return this.f3713e;
        }

        public void setCityd(String str) {
            this.f3712d = str;
        }

        public void setExtensions(String str) {
            this.f3714f = str;
        }

        public BusRouteQuery(FromAndTo fromAndTo, int i, String str, int i2) {
            this.f3714f = "base";
            this.f3709a = fromAndTo;
            this.f3710b = i;
            this.f3711c = str;
            this.f3713e = i2;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3709a, i);
            parcel.writeInt(this.f3710b);
            parcel.writeString(this.f3711c);
            parcel.writeInt(this.f3713e);
            parcel.writeString(this.f3712d);
            parcel.writeString(this.f3714f);
        }

        public BusRouteQuery(Parcel parcel) {
            this.f3714f = "base";
            this.f3709a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3710b = parcel.readInt();
            this.f3711c = parcel.readString();
            this.f3713e = parcel.readInt();
            this.f3712d = parcel.readString();
            this.f3714f = parcel.readString();
        }

        public BusRouteQuery() {
            this.f3714f = "base";
        }

        public int hashCode() {
            String str = this.f3711c;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            FromAndTo fromAndTo = this.f3709a;
            int iHashCode2 = (((((iHashCode + (fromAndTo == null ? 0 : fromAndTo.hashCode())) * 31) + this.f3710b) * 31) + this.f3713e) * 31;
            String str2 = this.f3712d;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            BusRouteQuery busRouteQuery = (BusRouteQuery) obj;
            String str = this.f3711c;
            if (str == null) {
                if (busRouteQuery.f3711c != null) {
                    return false;
                }
            } else if (!str.equals(busRouteQuery.f3711c)) {
                return false;
            }
            String str2 = this.f3712d;
            if (str2 == null) {
                if (busRouteQuery.f3712d != null) {
                    return false;
                }
            } else if (!str2.equals(busRouteQuery.f3712d)) {
                return false;
            }
            String str3 = this.f3714f;
            if (str3 == null) {
                if (busRouteQuery.f3714f != null) {
                    return false;
                }
            } else if (!str3.equals(busRouteQuery.f3714f)) {
                return false;
            }
            FromAndTo fromAndTo = this.f3709a;
            if (fromAndTo == null) {
                if (busRouteQuery.f3709a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(busRouteQuery.f3709a)) {
                return false;
            }
            return this.f3710b == busRouteQuery.f3710b && this.f3713e == busRouteQuery.f3713e;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public BusRouteQuery m7802clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "BusRouteQueryclone");
            }
            BusRouteQuery busRouteQuery = new BusRouteQuery(this.f3709a, this.f3710b, this.f3711c, this.f3713e);
            busRouteQuery.setCityd(this.f3712d);
            busRouteQuery.setExtensions(this.f3714f);
            return busRouteQuery;
        }
    }

    public static class WalkRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<WalkRouteQuery> CREATOR = new Parcelable.Creator<WalkRouteQuery>() { // from class: com.amap.api.services.route.RouteSearch.WalkRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ WalkRouteQuery createFromParcel(Parcel parcel) {
                return m4140a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ WalkRouteQuery[] newArray(int i) {
                return m4141a(i);
            }

            /* JADX INFO: renamed from: a */
            private static WalkRouteQuery m4140a(Parcel parcel) {
                return new WalkRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static WalkRouteQuery[] m4141a(int i) {
                return new WalkRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3752a;

        /* JADX INFO: renamed from: b */
        private int f3753b;

        /* JADX INFO: renamed from: c */
        private String f3754c;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getExtensions() {
            return this.f3754c;
        }

        public FromAndTo getFromAndTo() {
            return this.f3752a;
        }

        public int getMode() {
            return this.f3753b;
        }

        public void setExtensions(String str) {
            this.f3754c = str;
        }

        public WalkRouteQuery(FromAndTo fromAndTo, int i) {
            this.f3754c = "base";
            this.f3752a = fromAndTo;
            this.f3753b = i;
        }

        public WalkRouteQuery(FromAndTo fromAndTo) {
            this.f3754c = "base";
            this.f3752a = fromAndTo;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3752a, i);
            parcel.writeInt(this.f3753b);
            parcel.writeString(this.f3754c);
        }

        public WalkRouteQuery(Parcel parcel) {
            this.f3754c = "base";
            this.f3752a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3753b = parcel.readInt();
            this.f3754c = parcel.readString();
        }

        public WalkRouteQuery() {
            this.f3754c = "base";
        }

        public int hashCode() {
            FromAndTo fromAndTo = this.f3752a;
            return (((fromAndTo == null ? 0 : fromAndTo.hashCode()) + 31) * 31) + this.f3753b;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            WalkRouteQuery walkRouteQuery = (WalkRouteQuery) obj;
            FromAndTo fromAndTo = this.f3752a;
            if (fromAndTo == null) {
                if (walkRouteQuery.f3752a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(walkRouteQuery.f3752a)) {
                return false;
            }
            String str = this.f3754c;
            if (str == null) {
                if (walkRouteQuery.f3754c != null) {
                    return false;
                }
            } else if (!str.equals(walkRouteQuery.f3754c)) {
                return false;
            }
            return this.f3753b == walkRouteQuery.f3753b;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public WalkRouteQuery m7808clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "WalkRouteQueryclone");
            }
            WalkRouteQuery walkRouteQuery = new WalkRouteQuery(this.f3752a);
            walkRouteQuery.setExtensions(this.f3754c);
            return walkRouteQuery;
        }
    }

    public static class DriveRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<DriveRouteQuery> CREATOR = new Parcelable.Creator<DriveRouteQuery>() { // from class: com.amap.api.services.route.RouteSearch.DriveRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DriveRouteQuery createFromParcel(Parcel parcel) {
                return m4132a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DriveRouteQuery[] newArray(int i) {
                return m4133a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DriveRouteQuery m4132a(Parcel parcel) {
                return new DriveRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static DriveRouteQuery[] m4133a(int i) {
                return new DriveRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3722a;

        /* JADX INFO: renamed from: b */
        private int f3723b;

        /* JADX INFO: renamed from: c */
        private List<LatLonPoint> f3724c;

        /* JADX INFO: renamed from: d */
        private List<List<LatLonPoint>> f3725d;

        /* JADX INFO: renamed from: e */
        private String f3726e;

        /* JADX INFO: renamed from: f */
        private boolean f3727f;

        /* JADX INFO: renamed from: g */
        private int f3728g;

        /* JADX INFO: renamed from: h */
        private String f3729h;

        /* JADX INFO: renamed from: i */
        private String f3730i;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getAvoidRoad() {
            return this.f3726e;
        }

        public List<List<LatLonPoint>> getAvoidpolygons() {
            return this.f3725d;
        }

        public int getCarType() {
            return this.f3728g;
        }

        public String getExclude() {
            return this.f3729h;
        }

        public String getExtensions() {
            return this.f3730i;
        }

        public FromAndTo getFromAndTo() {
            return this.f3722a;
        }

        public int getMode() {
            return this.f3723b;
        }

        public List<LatLonPoint> getPassedByPoints() {
            return this.f3724c;
        }

        public boolean isUseFerry() {
            return this.f3727f;
        }

        public void setCarType(int i) {
            this.f3728g = i;
        }

        public void setExclude(String str) {
            this.f3729h = str;
        }

        public void setExtensions(String str) {
            this.f3730i = str;
        }

        public void setUseFerry(boolean z) {
            this.f3727f = z;
        }

        public DriveRouteQuery(FromAndTo fromAndTo, int i, List<LatLonPoint> list, List<List<LatLonPoint>> list2, String str) {
            this.f3727f = true;
            this.f3728g = 0;
            this.f3729h = null;
            this.f3730i = "base";
            this.f3722a = fromAndTo;
            this.f3723b = i;
            this.f3724c = list;
            this.f3725d = list2;
            this.f3726e = str;
        }

        public String getPassedPointStr() {
            StringBuffer stringBuffer = new StringBuffer();
            List<LatLonPoint> list = this.f3724c;
            if (list == null || list.size() == 0) {
                return null;
            }
            for (int i = 0; i < this.f3724c.size(); i++) {
                LatLonPoint latLonPoint = this.f3724c.get(i);
                stringBuffer.append(latLonPoint.getLongitude());
                stringBuffer.append(",");
                stringBuffer.append(latLonPoint.getLatitude());
                if (i < this.f3724c.size() - 1) {
                    stringBuffer.append(";");
                }
            }
            return stringBuffer.toString();
        }

        public boolean hasPassPoint() {
            return !C0644fq.m1912a(getPassedPointStr());
        }

        public String getAvoidpolygonsStr() {
            StringBuffer stringBuffer = new StringBuffer();
            List<List<LatLonPoint>> list = this.f3725d;
            if (list == null || list.size() == 0) {
                return null;
            }
            for (int i = 0; i < this.f3725d.size(); i++) {
                List<LatLonPoint> list2 = this.f3725d.get(i);
                for (int i2 = 0; i2 < list2.size(); i2++) {
                    LatLonPoint latLonPoint = list2.get(i2);
                    stringBuffer.append(latLonPoint.getLongitude());
                    stringBuffer.append(",");
                    stringBuffer.append(latLonPoint.getLatitude());
                    if (i2 < list2.size() - 1) {
                        stringBuffer.append(";");
                    }
                }
                if (i < this.f3725d.size() - 1) {
                    stringBuffer.append("|");
                }
            }
            return stringBuffer.toString();
        }

        public boolean hasAvoidpolygons() {
            return !C0644fq.m1912a(getAvoidpolygonsStr());
        }

        public boolean hasAvoidRoad() {
            return !C0644fq.m1912a(getAvoidRoad());
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3722a, i);
            parcel.writeInt(this.f3723b);
            parcel.writeTypedList(this.f3724c);
            List<List<LatLonPoint>> list = this.f3725d;
            if (list == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(list.size());
                Iterator<List<LatLonPoint>> it = this.f3725d.iterator();
                while (it.hasNext()) {
                    parcel.writeTypedList(it.next());
                }
            }
            parcel.writeString(this.f3726e);
            parcel.writeInt(this.f3727f ? 1 : 0);
            parcel.writeInt(this.f3728g);
            parcel.writeString(this.f3729h);
            parcel.writeString(this.f3730i);
        }

        public DriveRouteQuery(Parcel parcel) {
            this.f3727f = true;
            this.f3728g = 0;
            this.f3729h = null;
            this.f3730i = "base";
            this.f3722a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3723b = parcel.readInt();
            this.f3724c = parcel.createTypedArrayList(LatLonPoint.CREATOR);
            int i = parcel.readInt();
            if (i == 0) {
                this.f3725d = null;
            } else {
                this.f3725d = new ArrayList();
            }
            for (int i2 = 0; i2 < i; i2++) {
                this.f3725d.add(parcel.createTypedArrayList(LatLonPoint.CREATOR));
            }
            this.f3726e = parcel.readString();
            this.f3727f = parcel.readInt() == 1;
            this.f3728g = parcel.readInt();
            this.f3729h = parcel.readString();
            this.f3730i = parcel.readString();
        }

        public DriveRouteQuery() {
            this.f3727f = true;
            this.f3728g = 0;
            this.f3729h = null;
            this.f3730i = "base";
        }

        public int hashCode() {
            String str = this.f3726e;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            List<List<LatLonPoint>> list = this.f3725d;
            int iHashCode2 = (iHashCode + (list == null ? 0 : list.hashCode())) * 31;
            FromAndTo fromAndTo = this.f3722a;
            int iHashCode3 = (((iHashCode2 + (fromAndTo == null ? 0 : fromAndTo.hashCode())) * 31) + this.f3723b) * 31;
            List<LatLonPoint> list2 = this.f3724c;
            return ((iHashCode3 + (list2 != null ? list2.hashCode() : 0)) * 31) + this.f3728g;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            DriveRouteQuery driveRouteQuery = (DriveRouteQuery) obj;
            String str = this.f3726e;
            if (str == null) {
                if (driveRouteQuery.f3726e != null) {
                    return false;
                }
            } else if (!str.equals(driveRouteQuery.f3726e)) {
                return false;
            }
            List<List<LatLonPoint>> list = this.f3725d;
            if (list == null) {
                if (driveRouteQuery.f3725d != null) {
                    return false;
                }
            } else if (!list.equals(driveRouteQuery.f3725d)) {
                return false;
            }
            FromAndTo fromAndTo = this.f3722a;
            if (fromAndTo == null) {
                if (driveRouteQuery.f3722a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(driveRouteQuery.f3722a)) {
                return false;
            }
            if (this.f3723b != driveRouteQuery.f3723b) {
                return false;
            }
            List<LatLonPoint> list2 = this.f3724c;
            if (list2 == null) {
                if (driveRouteQuery.f3724c != null) {
                    return false;
                }
            } else if (!list2.equals(driveRouteQuery.f3724c) || this.f3727f != driveRouteQuery.isUseFerry() || this.f3728g != driveRouteQuery.f3728g) {
                return false;
            }
            String str2 = this.f3730i;
            if (str2 == null) {
                if (driveRouteQuery.f3730i != null) {
                    return false;
                }
            } else if (!str2.equals(driveRouteQuery.f3730i)) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public DriveRouteQuery m7804clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "DriveRouteQueryclone");
            }
            DriveRouteQuery driveRouteQuery = new DriveRouteQuery(this.f3722a, this.f3723b, this.f3724c, this.f3725d, this.f3726e);
            driveRouteQuery.setUseFerry(this.f3727f);
            driveRouteQuery.setCarType(this.f3728g);
            driveRouteQuery.setExclude(this.f3729h);
            driveRouteQuery.setExtensions(this.f3730i);
            return driveRouteQuery;
        }
    }

    public static class RideRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<RideRouteQuery> CREATOR = new Parcelable.Creator<RideRouteQuery>() { // from class: com.amap.api.services.route.RouteSearch.RideRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ RideRouteQuery createFromParcel(Parcel parcel) {
                return m4136a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ RideRouteQuery[] newArray(int i) {
                return m4137a(i);
            }

            /* JADX INFO: renamed from: a */
            private static RideRouteQuery m4136a(Parcel parcel) {
                return new RideRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static RideRouteQuery[] m4137a(int i) {
                return new RideRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3739a;

        /* JADX INFO: renamed from: b */
        private int f3740b;

        /* JADX INFO: renamed from: c */
        private String f3741c;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getExtensions() {
            return this.f3741c;
        }

        public FromAndTo getFromAndTo() {
            return this.f3739a;
        }

        public int getMode() {
            return this.f3740b;
        }

        public void setExtensions(String str) {
            this.f3741c = str;
        }

        public RideRouteQuery(FromAndTo fromAndTo, int i) {
            this.f3741c = "base";
            this.f3739a = fromAndTo;
            this.f3740b = i;
        }

        public RideRouteQuery(FromAndTo fromAndTo) {
            this.f3741c = "base";
            this.f3739a = fromAndTo;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3739a, i);
            parcel.writeInt(this.f3740b);
            parcel.writeString(this.f3741c);
        }

        public RideRouteQuery(Parcel parcel) {
            this.f3741c = "base";
            this.f3739a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3740b = parcel.readInt();
            this.f3741c = parcel.readString();
        }

        public RideRouteQuery() {
            this.f3741c = "base";
        }

        public int hashCode() {
            FromAndTo fromAndTo = this.f3739a;
            return (((fromAndTo == null ? 0 : fromAndTo.hashCode()) + 31) * 31) + this.f3740b;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            RideRouteQuery rideRouteQuery = (RideRouteQuery) obj;
            FromAndTo fromAndTo = this.f3739a;
            if (fromAndTo == null) {
                if (rideRouteQuery.f3739a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(rideRouteQuery.f3739a)) {
                return false;
            }
            return this.f3740b == rideRouteQuery.f3740b;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public RideRouteQuery m7806clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "RideRouteQueryclone");
            }
            RideRouteQuery rideRouteQuery = new RideRouteQuery(this.f3739a);
            rideRouteQuery.setExtensions(this.f3741c);
            return rideRouteQuery;
        }
    }

    public static class TruckRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<TruckRouteQuery> CREATOR = new Parcelable.Creator<TruckRouteQuery>() { // from class: com.amap.api.services.route.RouteSearch.TruckRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ TruckRouteQuery createFromParcel(Parcel parcel) {
                return m4138a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ TruckRouteQuery[] newArray(int i) {
                return m4139a(i);
            }

            /* JADX INFO: renamed from: a */
            private static TruckRouteQuery m4138a(Parcel parcel) {
                return new TruckRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static TruckRouteQuery[] m4139a(int i) {
                return new TruckRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3742a;

        /* JADX INFO: renamed from: b */
        private int f3743b;

        /* JADX INFO: renamed from: c */
        private int f3744c;

        /* JADX INFO: renamed from: d */
        private List<LatLonPoint> f3745d;

        /* JADX INFO: renamed from: e */
        private float f3746e;

        /* JADX INFO: renamed from: f */
        private float f3747f;

        /* JADX INFO: renamed from: g */
        private float f3748g;

        /* JADX INFO: renamed from: h */
        private float f3749h;

        /* JADX INFO: renamed from: i */
        private float f3750i;

        /* JADX INFO: renamed from: j */
        private String f3751j;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getExtensions() {
            return this.f3751j;
        }

        public FromAndTo getFromAndTo() {
            return this.f3742a;
        }

        public int getMode() {
            return this.f3744c;
        }

        public List<LatLonPoint> getPassedByPoints() {
            return this.f3745d;
        }

        public float getTruckAxis() {
            return this.f3750i;
        }

        public float getTruckHeight() {
            return this.f3746e;
        }

        public float getTruckLoad() {
            return this.f3748g;
        }

        public int getTruckSize() {
            return this.f3743b;
        }

        public float getTruckWeight() {
            return this.f3749h;
        }

        public float getTruckWidth() {
            return this.f3747f;
        }

        public void setExtensions(String str) {
            this.f3751j = str;
        }

        public void setMode(int i) {
            this.f3744c = i;
        }

        public void setTruckAxis(float f) {
            this.f3750i = f;
        }

        public void setTruckHeight(float f) {
            this.f3746e = f;
        }

        public void setTruckLoad(float f) {
            this.f3748g = f;
        }

        public void setTruckSize(int i) {
            this.f3743b = i;
        }

        public void setTruckWeight(float f) {
            this.f3749h = f;
        }

        public void setTruckWidth(float f) {
            this.f3747f = f;
        }

        public TruckRouteQuery(FromAndTo fromAndTo, int i, List<LatLonPoint> list, int i2) {
            this.f3751j = "base";
            this.f3742a = fromAndTo;
            this.f3744c = i;
            this.f3745d = list;
            this.f3743b = i2;
        }

        protected TruckRouteQuery(Parcel parcel) {
            this.f3743b = 2;
            this.f3751j = "base";
            this.f3742a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3743b = parcel.readInt();
            this.f3744c = parcel.readInt();
            this.f3745d = parcel.createTypedArrayList(LatLonPoint.CREATOR);
            this.f3746e = parcel.readFloat();
            this.f3747f = parcel.readFloat();
            this.f3748g = parcel.readFloat();
            this.f3749h = parcel.readFloat();
            this.f3750i = parcel.readFloat();
            this.f3751j = parcel.readString();
        }

        public boolean hasPassPoint() {
            return !C0644fq.m1912a(getPassedPointStr());
        }

        public String getPassedPointStr() {
            StringBuffer stringBuffer = new StringBuffer();
            List<LatLonPoint> list = this.f3745d;
            if (list == null || list.size() == 0) {
                return null;
            }
            for (int i = 0; i < this.f3745d.size(); i++) {
                LatLonPoint latLonPoint = this.f3745d.get(i);
                stringBuffer.append(latLonPoint.getLongitude());
                stringBuffer.append(",");
                stringBuffer.append(latLonPoint.getLatitude());
                if (i < this.f3745d.size() - 1) {
                    stringBuffer.append(";");
                }
            }
            return stringBuffer.toString();
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public TruckRouteQuery m7807clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "TruckRouteQueryclone");
            }
            TruckRouteQuery truckRouteQuery = new TruckRouteQuery(this.f3742a, this.f3744c, this.f3745d, this.f3743b);
            truckRouteQuery.setExtensions(this.f3751j);
            return truckRouteQuery;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3742a, i);
            parcel.writeInt(this.f3743b);
            parcel.writeInt(this.f3744c);
            parcel.writeTypedList(this.f3745d);
            parcel.writeFloat(this.f3746e);
            parcel.writeFloat(this.f3747f);
            parcel.writeFloat(this.f3748g);
            parcel.writeFloat(this.f3749h);
            parcel.writeFloat(this.f3750i);
            parcel.writeString(this.f3751j);
        }
    }

    public static class DrivePlanQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<DrivePlanQuery> CREATOR = new Parcelable.Creator<DrivePlanQuery>() { // from class: com.amap.api.services.route.RouteSearch.DrivePlanQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DrivePlanQuery createFromParcel(Parcel parcel) {
                return m4130a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DrivePlanQuery[] newArray(int i) {
                return m4131a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DrivePlanQuery m4130a(Parcel parcel) {
                return new DrivePlanQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static DrivePlanQuery[] m4131a(int i) {
                return new DrivePlanQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3715a;

        /* JADX INFO: renamed from: b */
        private String f3716b;

        /* JADX INFO: renamed from: c */
        private int f3717c;

        /* JADX INFO: renamed from: d */
        private int f3718d;

        /* JADX INFO: renamed from: e */
        private int f3719e;

        /* JADX INFO: renamed from: f */
        private int f3720f;

        /* JADX INFO: renamed from: g */
        private int f3721g;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public int getCarType() {
            return this.f3718d;
        }

        public int getCount() {
            return this.f3721g;
        }

        public String getDestParentPoiID() {
            return this.f3716b;
        }

        public int getFirstTime() {
            return this.f3719e;
        }

        public FromAndTo getFromAndTo() {
            return this.f3715a;
        }

        public int getInterval() {
            return this.f3720f;
        }

        public int getMode() {
            return this.f3717c;
        }

        public void setCarType(int i) {
            this.f3718d = i;
        }

        public void setDestParentPoiID(String str) {
            this.f3716b = str;
        }

        public void setMode(int i) {
            this.f3717c = i;
        }

        public DrivePlanQuery(FromAndTo fromAndTo, int i, int i2, int i3) {
            this.f3717c = 1;
            this.f3718d = 0;
            this.f3715a = fromAndTo;
            this.f3719e = i;
            this.f3720f = i2;
            this.f3721g = i3;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3715a, i);
            parcel.writeString(this.f3716b);
            parcel.writeInt(this.f3717c);
            parcel.writeInt(this.f3718d);
            parcel.writeInt(this.f3719e);
            parcel.writeInt(this.f3720f);
            parcel.writeInt(this.f3721g);
        }

        public DrivePlanQuery() {
            this.f3717c = 1;
            this.f3718d = 0;
            this.f3719e = 0;
            this.f3720f = 0;
            this.f3721g = 48;
        }

        protected DrivePlanQuery(Parcel parcel) {
            this.f3717c = 1;
            this.f3718d = 0;
            this.f3719e = 0;
            this.f3720f = 0;
            this.f3721g = 48;
            this.f3715a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3716b = parcel.readString();
            this.f3717c = parcel.readInt();
            this.f3718d = parcel.readInt();
            this.f3719e = parcel.readInt();
            this.f3720f = parcel.readInt();
            this.f3721g = parcel.readInt();
        }

        public int hashCode() {
            FromAndTo fromAndTo = this.f3715a;
            int iHashCode = ((fromAndTo == null ? 0 : fromAndTo.hashCode()) + 31) * 31;
            String str = this.f3716b;
            return ((((((((((iHashCode + (str != null ? str.hashCode() : 0)) * 31) + this.f3717c) * 31) + this.f3718d) * 31) + this.f3719e) * 31) + this.f3720f) * 31) + this.f3721g;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            DrivePlanQuery drivePlanQuery = (DrivePlanQuery) obj;
            FromAndTo fromAndTo = this.f3715a;
            if (fromAndTo == null) {
                if (drivePlanQuery.f3715a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(drivePlanQuery.f3715a)) {
                return false;
            }
            String str = this.f3716b;
            if (str == null) {
                if (drivePlanQuery.f3716b != null) {
                    return false;
                }
            } else if (!str.equals(drivePlanQuery.f3716b)) {
                return false;
            }
            return this.f3717c == drivePlanQuery.f3717c && this.f3718d == drivePlanQuery.f3718d && this.f3719e == drivePlanQuery.f3719e && this.f3720f == drivePlanQuery.f3720f && this.f3721g == drivePlanQuery.f3721g;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public DrivePlanQuery m7803clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearch", "DriveRouteQueryclone");
            }
            DrivePlanQuery drivePlanQuery = new DrivePlanQuery(this.f3715a, this.f3719e, this.f3720f, this.f3721g);
            drivePlanQuery.setDestParentPoiID(this.f3716b);
            drivePlanQuery.setMode(this.f3717c);
            drivePlanQuery.setCarType(this.f3718d);
            return drivePlanQuery;
        }
    }
}
