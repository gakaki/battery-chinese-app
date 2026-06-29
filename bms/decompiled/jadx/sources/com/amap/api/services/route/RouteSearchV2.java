package com.amap.api.services.route;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0703hv;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.IRouteSearchV2;
import com.amap.api.services.route.RouteSearch;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class RouteSearchV2 {

    /* JADX INFO: renamed from: a */
    private IRouteSearchV2 f3756a;

    public static class BusMode {
        public static final int BUS_COMFORTABLE = 4;
        public static final int BUS_DEFAULT = 0;
        public static final int BUS_LEASE_CHANGE = 2;
        public static final int BUS_LEASE_WALK = 3;
        public static final int BUS_NO_SUBWAY = 5;
        public static final int BUS_SAVE_MONEY = 1;
        public static final int BUS_SUBWAY = 6;
        public static final int BUS_SUBWAY_FIRST = 7;
        public static final int BUS_WASTE_LESS = 8;
    }

    public static class CurveCost {

        /* JADX INFO: renamed from: a */
        private float f3773a;

        /* JADX INFO: renamed from: b */
        private float f3774b;

        public float getAccess() {
            return this.f3773a;
        }

        public float getValue() {
            return this.f3774b;
        }

        public void setAccess(float f) {
            this.f3773a = f;
        }

        public void setValue(float f) {
            this.f3774b = f;
        }
    }

    public interface OnRoutePlanSearchListener {
        void onDriveRoutePlanSearched(DriveRoutePlanResult driveRoutePlanResult, int i);
    }

    public interface OnRouteSearchListener {
        void onBusRouteSearched(BusRouteResultV2 busRouteResultV2, int i);

        void onDriveRouteSearched(DriveRouteResultV2 driveRouteResultV2, int i);

        void onRideRouteSearched(RideRouteResultV2 rideRouteResultV2, int i);

        void onWalkRouteSearched(WalkRouteResultV2 walkRouteResultV2, int i);
    }

    public interface OnTruckRouteSearchListener {
        void onTruckRouteSearched(TruckRouteRestult truckRouteRestult, int i);
    }

    public static class PowerTrainLoss {

        /* JADX INFO: renamed from: a */
        private int f3811a;

        /* JADX INFO: renamed from: b */
        private float f3812b;

        /* JADX INFO: renamed from: c */
        private int f3813c;

        /* JADX INFO: renamed from: d */
        private int f3814d;

        public int getPowerDemand() {
            return this.f3811a;
        }

        public float getPowerDemandValue() {
            return this.f3812b;
        }

        public int getSpeed() {
            return this.f3813c;
        }

        public int getSpeedValue() {
            return this.f3814d;
        }

        public void setPowerDemand(int i) {
            this.f3811a = i;
        }

        public void setPowerDemandValue(float f) {
            this.f3812b = f;
        }

        public void setSpeed(int i) {
            this.f3813c = i;
        }

        public void setSpeedValue(int i) {
            this.f3814d = i;
        }
    }

    public static class ShowFields {
        public static final int ALL = -1;
        public static final int CHARGE_STATION_INFO = 64;
        public static final int CITIES = 8;
        public static final int COST = 1;
        public static final int ELEC_COSUME_INFO = 32;
        public static final int NAVI = 4;
        public static final int POLINE = 16;
        public static final int TMCS = 2;
    }

    public static class SlopeCost {

        /* JADX INFO: renamed from: a */
        private float f3818a;

        /* JADX INFO: renamed from: b */
        private float f3819b;

        public float getDown() {
            return this.f3819b;
        }

        public float getUp() {
            return this.f3818a;
        }

        public void setDown(float f) {
            this.f3819b = f;
        }

        public void setUp(float f) {
            this.f3818a = f;
        }
    }

    public static class SpeedCost {

        /* JADX INFO: renamed from: a */
        private int f3820a;

        /* JADX INFO: renamed from: b */
        private float f3821b;

        public int getSpeed() {
            return this.f3820a;
        }

        public float getValue() {
            return this.f3821b;
        }

        public void setSpeed(int i) {
            this.f3820a = i;
        }

        public void setValue(float f) {
            this.f3821b = f;
        }
    }

    public static class TransCost {

        /* JADX INFO: renamed from: a */
        private float f3822a;

        /* JADX INFO: renamed from: b */
        private float f3823b;

        public float getAccess() {
            return this.f3822a;
        }

        public float getDecess() {
            return this.f3823b;
        }

        public void setAccess(float f) {
            this.f3822a = f;
        }

        public void setDecess(float f) {
            this.f3823b = f;
        }
    }

    public enum DrivingStrategy {
        DEFAULT(32),
        AVOID_CONGESTION(33),
        HIGHWAY_PRIORITY(34),
        AVOID_HIGHWAY(35),
        LESS_CHARGE(36),
        ROAD_PRIORITY(37),
        SPEED_PRIORITY(38),
        AVOID_CONGESTION_HIGHWAY_PRIORITY(39),
        AVOID_CONGESTION_AVOID_HIGHWAY(40),
        AVOID_CONGESTION_LESS_CHARGE(41),
        LESS_CHARGE_AVOID_HIGHWAY(42),
        AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY(43),
        AVOID_CONGESTION_ROAD_PRIORITY(44),
        AVOID_CONGESTION_SPEED_PRIORITY(45);


        /* JADX INFO: renamed from: a */
        int f3793a;

        public final int getValue() {
            return this.f3793a;
        }

        DrivingStrategy(int i) {
            this.f3793a = i;
        }

        public static DrivingStrategy fromValue(int i) {
            return values()[i - 32];
        }
    }

    public RouteSearchV2(Context context) throws AMapException {
        if (this.f3756a == null) {
            try {
                this.f3756a = new C0703hv(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public void setRouteSearchListener(OnRouteSearchListener onRouteSearchListener) {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            iRouteSearchV2.setRouteSearchListener(onRouteSearchListener);
        }
    }

    public DriveRouteResultV2 calculateDriveRoute(DriveRouteQuery driveRouteQuery) throws AMapException {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            return iRouteSearchV2.calculateDriveRoute(driveRouteQuery);
        }
        return null;
    }

    public void calculateDriveRouteAsyn(DriveRouteQuery driveRouteQuery) {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            iRouteSearchV2.calculateDriveRouteAsyn(driveRouteQuery);
        }
    }

    public WalkRouteResultV2 calculateWalkRoute(WalkRouteQuery walkRouteQuery) throws AMapException {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            return iRouteSearchV2.calculateWalkRoute(walkRouteQuery);
        }
        return null;
    }

    public void calculateWalkRouteAsyn(WalkRouteQuery walkRouteQuery) {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            iRouteSearchV2.calculateWalkRouteAsyn(walkRouteQuery);
        }
    }

    public void calculateRideRouteAsyn(RideRouteQuery rideRouteQuery) {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            iRouteSearchV2.calculateRideRouteAsyn(rideRouteQuery);
        }
    }

    public RideRouteResultV2 calculateRideRoute(RideRouteQuery rideRouteQuery) throws AMapException {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            return iRouteSearchV2.calculateRideRoute(rideRouteQuery);
        }
        return null;
    }

    public BusRouteResultV2 calculateBusRoute(BusRouteQuery busRouteQuery) throws AMapException {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            return iRouteSearchV2.calculateBusRoute(busRouteQuery);
        }
        return null;
    }

    public void calculateBusRouteAsyn(BusRouteQuery busRouteQuery) {
        IRouteSearchV2 iRouteSearchV2 = this.f3756a;
        if (iRouteSearchV2 != null) {
            iRouteSearchV2.calculateBusRouteAsyn(busRouteQuery);
        }
    }

    public static class FromAndTo implements Parcelable, Cloneable {
        public static final Parcelable.Creator<FromAndTo> CREATOR = new Parcelable.Creator<FromAndTo>() { // from class: com.amap.api.services.route.RouteSearchV2.FromAndTo.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ FromAndTo createFromParcel(Parcel parcel) {
                return m4147a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ FromAndTo[] newArray(int i) {
                return m4148a(i);
            }

            /* JADX INFO: renamed from: a */
            private static FromAndTo m4147a(Parcel parcel) {
                return new FromAndTo(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static FromAndTo[] m4148a(int i) {
                return new FromAndTo[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3794a;

        /* JADX INFO: renamed from: b */
        private LatLonPoint f3795b;

        /* JADX INFO: renamed from: c */
        private String f3796c;

        /* JADX INFO: renamed from: d */
        private String f3797d;

        /* JADX INFO: renamed from: e */
        private String f3798e;

        /* JADX INFO: renamed from: f */
        private String f3799f;

        /* JADX INFO: renamed from: g */
        private String f3800g;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getDestinationPoiID() {
            return this.f3797d;
        }

        public String getDestinationType() {
            return this.f3799f;
        }

        public LatLonPoint getFrom() {
            return this.f3794a;
        }

        public String getOriginType() {
            return this.f3798e;
        }

        public String getPlateNumber() {
            return this.f3800g;
        }

        public String getStartPoiID() {
            return this.f3796c;
        }

        public LatLonPoint getTo() {
            return this.f3795b;
        }

        public void setDestinationPoiID(String str) {
            this.f3797d = str;
        }

        public void setDestinationType(String str) {
            this.f3799f = str;
        }

        public void setOriginType(String str) {
            this.f3798e = str;
        }

        public void setPlateNumber(String str) {
            this.f3800g = str;
        }

        public void setStartPoiID(String str) {
            this.f3796c = str;
        }

        public FromAndTo(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3794a = latLonPoint;
            this.f3795b = latLonPoint2;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3794a, i);
            parcel.writeParcelable(this.f3795b, i);
            parcel.writeString(this.f3796c);
            parcel.writeString(this.f3797d);
            parcel.writeString(this.f3798e);
            parcel.writeString(this.f3799f);
        }

        public FromAndTo(Parcel parcel) {
            this.f3794a = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
            this.f3795b = (LatLonPoint) parcel.readParcelable(LatLonPoint.class.getClassLoader());
            this.f3796c = parcel.readString();
            this.f3797d = parcel.readString();
            this.f3798e = parcel.readString();
            this.f3799f = parcel.readString();
        }

        public FromAndTo() {
        }

        public int hashCode() {
            String str = this.f3797d;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            LatLonPoint latLonPoint = this.f3794a;
            int iHashCode2 = (iHashCode + (latLonPoint == null ? 0 : latLonPoint.hashCode())) * 31;
            String str2 = this.f3796c;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            LatLonPoint latLonPoint2 = this.f3795b;
            int iHashCode4 = (iHashCode3 + (latLonPoint2 == null ? 0 : latLonPoint2.hashCode())) * 31;
            String str3 = this.f3798e;
            int iHashCode5 = (iHashCode4 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.f3799f;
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
            String str = this.f3797d;
            if (str == null) {
                if (fromAndTo.f3797d != null) {
                    return false;
                }
            } else if (!str.equals(fromAndTo.f3797d)) {
                return false;
            }
            LatLonPoint latLonPoint = this.f3794a;
            if (latLonPoint == null) {
                if (fromAndTo.f3794a != null) {
                    return false;
                }
            } else if (!latLonPoint.equals(fromAndTo.f3794a)) {
                return false;
            }
            String str2 = this.f3796c;
            if (str2 == null) {
                if (fromAndTo.f3796c != null) {
                    return false;
                }
            } else if (!str2.equals(fromAndTo.f3796c)) {
                return false;
            }
            LatLonPoint latLonPoint2 = this.f3795b;
            if (latLonPoint2 == null) {
                if (fromAndTo.f3795b != null) {
                    return false;
                }
            } else if (!latLonPoint2.equals(fromAndTo.f3795b)) {
                return false;
            }
            String str3 = this.f3798e;
            if (str3 == null) {
                if (fromAndTo.f3798e != null) {
                    return false;
                }
            } else if (!str3.equals(fromAndTo.f3798e)) {
                return false;
            }
            String str4 = this.f3799f;
            if (str4 == null) {
                if (fromAndTo.f3799f != null) {
                    return false;
                }
            } else if (!str4.equals(fromAndTo.f3799f)) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public FromAndTo m7811clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearchV2", "FromAndToclone");
            }
            FromAndTo fromAndTo = new FromAndTo(this.f3794a, this.f3795b);
            fromAndTo.setStartPoiID(this.f3796c);
            fromAndTo.setDestinationPoiID(this.f3797d);
            fromAndTo.setOriginType(this.f3798e);
            fromAndTo.setDestinationType(this.f3799f);
            return fromAndTo;
        }
    }

    public static class CustomCostMode {

        /* JADX INFO: renamed from: a */
        private List<SpeedCost> f3775a;

        /* JADX INFO: renamed from: b */
        private CurveCost f3776b;

        /* JADX INFO: renamed from: c */
        private SlopeCost f3777c;

        /* JADX INFO: renamed from: d */
        private float f3778d;

        /* JADX INFO: renamed from: e */
        private TransCost f3779e;

        /* JADX INFO: renamed from: f */
        private float f3780f;

        /* JADX INFO: renamed from: g */
        private PowerTrainLoss f3781g;

        public float getAuxCost() {
            return this.f3778d;
        }

        public CurveCost getCurveCost() {
            return this.f3776b;
        }

        public float getFerryCost() {
            return this.f3780f;
        }

        public PowerTrainLoss getPowerTrainLosses() {
            return this.f3781g;
        }

        public SlopeCost getSlopeCost() {
            return this.f3777c;
        }

        public List<SpeedCost> getSpeedCosts() {
            return this.f3775a;
        }

        public TransCost getTransCost() {
            return this.f3779e;
        }

        public void setAuxCost(float f) {
            this.f3778d = f;
        }

        public void setCurveCost(CurveCost curveCost) {
            this.f3776b = curveCost;
        }

        public void setFerryCost(float f) {
            this.f3780f = f;
        }

        public void setPowerTrainLosses(PowerTrainLoss powerTrainLoss) {
            this.f3781g = powerTrainLoss;
        }

        public void setSlopeCost(SlopeCost slopeCost) {
            this.f3777c = slopeCost;
        }

        public void setSpeedCosts(List<SpeedCost> list) {
            this.f3775a = list;
        }

        public void setTransCost(TransCost transCost) {
            this.f3779e = transCost;
        }

        public String toJson() {
            try {
                JSONObject jSONObject = new JSONObject();
                JSONArray jSONArray = new JSONArray();
                List<SpeedCost> list = this.f3775a;
                if (list != null) {
                    for (SpeedCost speedCost : list) {
                        JSONObject jSONObject2 = new JSONObject();
                        jSONObject2.put("speed", speedCost.getSpeed());
                        jSONObject2.put("value", speedCost.getValue());
                        jSONArray.put(jSONObject2);
                    }
                    jSONObject.put("speed_cost", jSONArray);
                }
                if (this.f3776b != null) {
                    JSONObject jSONObject3 = new JSONObject();
                    jSONObject3.put("access", this.f3776b.getAccess());
                    jSONObject3.put("value", this.f3776b.getValue());
                    jSONObject.put("curve_cost", jSONObject3);
                }
                if (this.f3777c != null) {
                    JSONObject jSONObject4 = new JSONObject();
                    jSONObject4.put("up", this.f3777c.getUp());
                    jSONObject4.put("down", this.f3777c.getDown());
                    jSONObject.put("slope_cost", jSONObject4);
                }
                jSONObject.put("aux_cost", this.f3778d);
                if (this.f3779e != null) {
                    JSONObject jSONObject5 = new JSONObject();
                    jSONObject5.put("access", this.f3779e.getAccess());
                    jSONObject5.put("decess", this.f3779e.getDecess());
                    jSONObject.put("trans_cost", jSONObject5);
                }
                jSONObject.put("ferry_cost", this.f3780f);
                if (this.f3781g != null) {
                    JSONArray jSONArray2 = new JSONArray();
                    JSONObject jSONObject6 = new JSONObject();
                    jSONObject6.put("powerdemand", this.f3781g.getPowerDemand());
                    jSONObject6.put("value", this.f3781g.getPowerDemandValue());
                    JSONObject jSONObject7 = new JSONObject();
                    jSONObject7.put("speed", this.f3781g.getSpeed());
                    jSONObject7.put("value", this.f3781g.getSpeedValue());
                    jSONArray2.put(jSONObject6);
                    jSONArray2.put(jSONObject7);
                    jSONObject.put("powertrain_loss", jSONArray2);
                }
                return jSONObject.toString();
            } catch (JSONException e) {
                e.printStackTrace();
                return null;
            }
        }
    }

    public static class NewEnergy {

        /* JADX INFO: renamed from: a */
        private String f3801a;

        /* JADX INFO: renamed from: b */
        private CustomCostMode f3802b;

        /* JADX INFO: renamed from: i */
        private String f3809i;

        /* JADX INFO: renamed from: c */
        private float f3803c = -1.0f;

        /* JADX INFO: renamed from: d */
        private float f3804d = -1.0f;

        /* JADX INFO: renamed from: e */
        private float f3805e = 1.5f;

        /* JADX INFO: renamed from: f */
        private float f3806f = 100.0f;

        /* JADX INFO: renamed from: g */
        private float f3807g = 0.0f;

        /* JADX INFO: renamed from: h */
        private float f3808h = 0.0f;

        /* JADX INFO: renamed from: j */
        private int f3810j = 0;

        public float getArrivingPercent() {
            return this.f3807g;
        }

        public String getCustomChargingArguments() {
            return this.f3809i;
        }

        public CustomCostMode getCustomCostMode() {
            return this.f3802b;
        }

        public float getDestinationArrivingPercent() {
            return this.f3808h;
        }

        public String getKey() {
            return this.f3801a;
        }

        public float getLeavingPercent() {
            return this.f3806f;
        }

        public float getLoad() {
            return this.f3805e;
        }

        public float getMaxVehicleCharge() {
            return this.f3803c;
        }

        public float getVehicleCharge() {
            return this.f3804d;
        }

        public int getWaypointsArrivingPercent() {
            return this.f3810j;
        }

        public void setArrivingPercent(float f) {
            this.f3807g = f;
        }

        public void setCustomChargingArguments(String str) {
            this.f3809i = str;
        }

        public void setCustomCostMode(CustomCostMode customCostMode) {
            this.f3802b = customCostMode;
        }

        public void setDestinationArrivingPercent(float f) {
            this.f3808h = f;
        }

        public void setKey(String str) {
            this.f3801a = str;
        }

        public void setLeavingPercent(float f) {
            this.f3806f = f;
        }

        public void setLoad(float f) {
            this.f3805e = f;
        }

        public void setMaxVehicleCharge(float f) {
            this.f3803c = f;
        }

        public void setVehicleCharge(float f) {
            this.f3804d = f;
        }

        public void setWaypointsArrivingPercent(int i) {
            this.f3810j = i;
        }

        public String buildParam() {
            StringBuilder sb = new StringBuilder();
            if (this.f3801a != null) {
                sb.append("&key=");
                sb.append(this.f3801a);
            }
            if (this.f3802b != null) {
                sb.append("&custom_cost_mode=");
                sb.append(this.f3802b.toJson());
            }
            if (this.f3803c > 0.0f) {
                sb.append("&max_vehicle_charge=");
                sb.append(this.f3803c);
            }
            if (this.f3804d > 0.0f) {
                sb.append("&vehicle_charge=");
                sb.append(this.f3804d);
            }
            sb.append("&load=");
            sb.append(this.f3805e);
            sb.append("&leaving_percent=");
            sb.append(this.f3806f);
            sb.append("&arriving_percent=");
            sb.append(this.f3807g);
            sb.append("&destination_arriving_percent=");
            sb.append(this.f3808h);
            if (this.f3809i != null) {
                sb.append("&custom_charging_arguments=");
                sb.append(this.f3809i);
            }
            if (this.f3810j > 0) {
                sb.append("&waypoints_arriving_percent=");
                sb.append(this.f3810j);
            }
            return sb.toString();
        }
    }

    public class AlternativeRoute {
        public static final int ALTERNATIVE_ROUTE_ONE = 1;
        public static final int ALTERNATIVE_ROUTE_THREE = 3;
        public static final int ALTERNATIVE_ROUTE_TWO = 2;

        public AlternativeRoute() {
        }
    }

    public static class WalkRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<WalkRouteQuery> CREATOR = new Parcelable.Creator<WalkRouteQuery>() { // from class: com.amap.api.services.route.RouteSearchV2.WalkRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ WalkRouteQuery createFromParcel(Parcel parcel) {
                return m4151a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ WalkRouteQuery[] newArray(int i) {
                return m4152a(i);
            }

            /* JADX INFO: renamed from: a */
            private static WalkRouteQuery m4151a(Parcel parcel) {
                return new WalkRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static WalkRouteQuery[] m4152a(int i) {
                return new WalkRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3824a;

        /* JADX INFO: renamed from: b */
        private int f3825b;

        /* JADX INFO: renamed from: c */
        private boolean f3826c;

        /* JADX INFO: renamed from: d */
        private int f3827d;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public int getAlternativeRoute() {
            return this.f3827d;
        }

        public FromAndTo getFromAndTo() {
            return this.f3824a;
        }

        public int getShowFields() {
            return this.f3825b;
        }

        public boolean isIndoor() {
            return this.f3826c;
        }

        public void setAlternativeRoute(int i) {
            this.f3827d = i;
        }

        public void setIndoor(boolean z) {
            this.f3826c = z;
        }

        public void setShowFields(int i) {
            this.f3825b = i;
        }

        public WalkRouteQuery(FromAndTo fromAndTo) {
            this.f3825b = 1;
            this.f3826c = false;
            this.f3827d = 1;
            this.f3824a = fromAndTo;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3824a, i);
            parcel.writeBooleanArray(new boolean[]{this.f3826c});
            parcel.writeInt(this.f3827d);
            parcel.writeInt(this.f3825b);
        }

        public WalkRouteQuery(Parcel parcel) {
            this.f3825b = 1;
            this.f3826c = false;
            this.f3827d = 1;
            this.f3824a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            boolean[] zArr = new boolean[1];
            parcel.readBooleanArray(zArr);
            this.f3826c = zArr[0];
            this.f3827d = parcel.readInt();
            this.f3825b = parcel.readInt();
        }

        public WalkRouteQuery() {
            this.f3825b = 1;
            this.f3826c = false;
            this.f3827d = 1;
        }

        public int hashCode() {
            return (((((this.f3824a.hashCode() * 31) + this.f3825b) * 31) + (this.f3826c ? 1 : 0)) * 31) + this.f3827d;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            WalkRouteQuery walkRouteQuery = (WalkRouteQuery) obj;
            if (this.f3825b == walkRouteQuery.f3825b && this.f3826c == walkRouteQuery.f3826c && this.f3827d == walkRouteQuery.f3827d) {
                return this.f3824a.equals(walkRouteQuery.f3824a);
            }
            return false;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public WalkRouteQuery m7813clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearchV2", "WalkRouteQueryclone");
            }
            WalkRouteQuery walkRouteQuery = new WalkRouteQuery(this.f3824a);
            walkRouteQuery.setShowFields(this.f3825b);
            walkRouteQuery.setIndoor(this.f3826c);
            walkRouteQuery.setAlternativeRoute(this.f3827d);
            return walkRouteQuery;
        }
    }

    public static class DriveRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<DriveRouteQuery> CREATOR = new Parcelable.Creator<DriveRouteQuery>() { // from class: com.amap.api.services.route.RouteSearchV2.DriveRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DriveRouteQuery createFromParcel(Parcel parcel) {
                return m4145a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ DriveRouteQuery[] newArray(int i) {
                return m4146a(i);
            }

            /* JADX INFO: renamed from: a */
            private static DriveRouteQuery m4145a(Parcel parcel) {
                return new DriveRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static DriveRouteQuery[] m4146a(int i) {
                return new DriveRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3782a;

        /* JADX INFO: renamed from: b */
        private NewEnergy f3783b;

        /* JADX INFO: renamed from: c */
        private int f3784c;

        /* JADX INFO: renamed from: d */
        private List<LatLonPoint> f3785d;

        /* JADX INFO: renamed from: e */
        private List<List<LatLonPoint>> f3786e;

        /* JADX INFO: renamed from: f */
        private String f3787f;

        /* JADX INFO: renamed from: g */
        private boolean f3788g;

        /* JADX INFO: renamed from: h */
        private int f3789h;

        /* JADX INFO: renamed from: i */
        private String f3790i;

        /* JADX INFO: renamed from: j */
        private int f3791j;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getAvoidRoad() {
            return this.f3787f;
        }

        public List<List<LatLonPoint>> getAvoidpolygons() {
            return this.f3786e;
        }

        public int getCarType() {
            return this.f3789h;
        }

        public String getExclude() {
            return this.f3790i;
        }

        public FromAndTo getFromAndTo() {
            return this.f3782a;
        }

        public NewEnergy getNewEnergy() {
            return this.f3783b;
        }

        public List<LatLonPoint> getPassedByPoints() {
            return this.f3785d;
        }

        public int getShowFields() {
            return this.f3791j;
        }

        public boolean isUseFerry() {
            return this.f3788g;
        }

        public void setCarType(int i) {
            this.f3789h = i;
        }

        public void setExclude(String str) {
            this.f3790i = str;
        }

        public void setNewEnergy(NewEnergy newEnergy) {
            this.f3783b = newEnergy;
        }

        public void setShowFields(int i) {
            this.f3791j = i;
        }

        public void setUseFerry(boolean z) {
            this.f3788g = z;
        }

        public DriveRouteQuery(FromAndTo fromAndTo, DrivingStrategy drivingStrategy, List<LatLonPoint> list, List<List<LatLonPoint>> list2, String str) {
            this.f3784c = DrivingStrategy.DEFAULT.getValue();
            this.f3788g = true;
            this.f3789h = 0;
            this.f3790i = null;
            this.f3791j = 1;
            this.f3782a = fromAndTo;
            this.f3784c = drivingStrategy.getValue();
            this.f3785d = list;
            this.f3786e = list2;
            this.f3787f = str;
        }

        public DrivingStrategy getMode() {
            return DrivingStrategy.fromValue(this.f3784c);
        }

        public String getPassedPointStr() {
            StringBuffer stringBuffer = new StringBuffer();
            List<LatLonPoint> list = this.f3785d;
            if (list == null || list.size() == 0) {
                return null;
            }
            for (int i = 0; i < this.f3785d.size(); i++) {
                LatLonPoint latLonPoint = this.f3785d.get(i);
                stringBuffer.append(latLonPoint.getLongitude());
                stringBuffer.append(",");
                stringBuffer.append(latLonPoint.getLatitude());
                if (i < this.f3785d.size() - 1) {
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
            List<List<LatLonPoint>> list = this.f3786e;
            if (list == null || list.size() == 0) {
                return null;
            }
            for (int i = 0; i < this.f3786e.size(); i++) {
                List<LatLonPoint> list2 = this.f3786e.get(i);
                for (int i2 = 0; i2 < list2.size(); i2++) {
                    LatLonPoint latLonPoint = list2.get(i2);
                    stringBuffer.append(latLonPoint.getLongitude());
                    stringBuffer.append(",");
                    stringBuffer.append(latLonPoint.getLatitude());
                    if (i2 < list2.size() - 1) {
                        stringBuffer.append(";");
                    }
                }
                if (i < this.f3786e.size() - 1) {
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
            parcel.writeParcelable(this.f3782a, i);
            parcel.writeInt(this.f3784c);
            parcel.writeTypedList(this.f3785d);
            List<List<LatLonPoint>> list = this.f3786e;
            if (list == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(list.size());
                Iterator<List<LatLonPoint>> it = this.f3786e.iterator();
                while (it.hasNext()) {
                    parcel.writeTypedList(it.next());
                }
            }
            parcel.writeString(this.f3787f);
            parcel.writeInt(this.f3788g ? 1 : 0);
            parcel.writeInt(this.f3789h);
            parcel.writeString(this.f3790i);
            parcel.writeInt(this.f3791j);
        }

        public DriveRouteQuery(Parcel parcel) {
            this.f3784c = DrivingStrategy.DEFAULT.getValue();
            this.f3788g = true;
            this.f3789h = 0;
            this.f3790i = null;
            this.f3791j = 1;
            this.f3782a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3784c = parcel.readInt();
            this.f3785d = parcel.createTypedArrayList(LatLonPoint.CREATOR);
            int i = parcel.readInt();
            if (i == 0) {
                this.f3786e = null;
            } else {
                this.f3786e = new ArrayList();
            }
            for (int i2 = 0; i2 < i; i2++) {
                this.f3786e.add(parcel.createTypedArrayList(LatLonPoint.CREATOR));
            }
            this.f3787f = parcel.readString();
            this.f3788g = parcel.readInt() == 1;
            this.f3789h = parcel.readInt();
            this.f3790i = parcel.readString();
            this.f3791j = parcel.readInt();
        }

        public DriveRouteQuery() {
            this.f3784c = DrivingStrategy.DEFAULT.getValue();
            this.f3788g = true;
            this.f3789h = 0;
            this.f3790i = null;
            this.f3791j = 1;
        }

        public int hashCode() {
            String str = this.f3787f;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            List<List<LatLonPoint>> list = this.f3786e;
            int iHashCode2 = (iHashCode + (list == null ? 0 : list.hashCode())) * 31;
            FromAndTo fromAndTo = this.f3782a;
            int iHashCode3 = (((iHashCode2 + (fromAndTo == null ? 0 : fromAndTo.hashCode())) * 31) + this.f3784c) * 31;
            List<LatLonPoint> list2 = this.f3785d;
            return ((iHashCode3 + (list2 != null ? list2.hashCode() : 0)) * 31) + this.f3789h;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            DriveRouteQuery driveRouteQuery = (DriveRouteQuery) obj;
            String str = this.f3787f;
            if (str == null) {
                if (driveRouteQuery.f3787f != null) {
                    return false;
                }
            } else if (!str.equals(driveRouteQuery.f3787f)) {
                return false;
            }
            List<List<LatLonPoint>> list = this.f3786e;
            if (list == null) {
                if (driveRouteQuery.f3786e != null) {
                    return false;
                }
            } else if (!list.equals(driveRouteQuery.f3786e)) {
                return false;
            }
            FromAndTo fromAndTo = this.f3782a;
            if (fromAndTo == null) {
                if (driveRouteQuery.f3782a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(driveRouteQuery.f3782a)) {
                return false;
            }
            if (this.f3784c != driveRouteQuery.f3784c) {
                return false;
            }
            List<LatLonPoint> list2 = this.f3785d;
            if (list2 == null) {
                if (driveRouteQuery.f3785d != null) {
                    return false;
                }
            } else if (!list2.equals(driveRouteQuery.f3785d) || this.f3788g != driveRouteQuery.isUseFerry() || this.f3789h != driveRouteQuery.f3789h || this.f3791j != driveRouteQuery.f3791j) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public DriveRouteQuery m7810clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearchV2", "DriveRouteQueryclone");
            }
            DriveRouteQuery driveRouteQuery = new DriveRouteQuery(this.f3782a, DrivingStrategy.fromValue(this.f3784c), this.f3785d, this.f3786e, this.f3787f);
            driveRouteQuery.setUseFerry(this.f3788g);
            driveRouteQuery.setCarType(this.f3789h);
            driveRouteQuery.setExclude(this.f3790i);
            driveRouteQuery.setShowFields(this.f3791j);
            driveRouteQuery.setNewEnergy(this.f3783b);
            return driveRouteQuery;
        }
    }

    public static class RideRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<RideRouteQuery> CREATOR = new Parcelable.Creator<RideRouteQuery>() { // from class: com.amap.api.services.route.RouteSearchV2.RideRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ RideRouteQuery createFromParcel(Parcel parcel) {
                return m4149a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ RideRouteQuery[] newArray(int i) {
                return m4150a(i);
            }

            /* JADX INFO: renamed from: a */
            private static RideRouteQuery m4149a(Parcel parcel) {
                return new RideRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static RideRouteQuery[] m4150a(int i) {
                return new RideRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3815a;

        /* JADX INFO: renamed from: b */
        private int f3816b;

        /* JADX INFO: renamed from: c */
        private int f3817c;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public int getAlternativeRoute() {
            return this.f3817c;
        }

        public FromAndTo getFromAndTo() {
            return this.f3815a;
        }

        public int getShowFields() {
            return this.f3816b;
        }

        public void setAlternativeRoute(int i) {
            this.f3817c = i;
        }

        public void setShowFields(int i) {
            this.f3816b = i;
        }

        public RideRouteQuery(FromAndTo fromAndTo) {
            this.f3816b = 1;
            this.f3817c = 1;
            this.f3815a = fromAndTo;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3815a, i);
            parcel.writeInt(this.f3817c);
            parcel.writeInt(this.f3816b);
        }

        public RideRouteQuery(Parcel parcel) {
            this.f3816b = 1;
            this.f3817c = 1;
            this.f3815a = (FromAndTo) parcel.readParcelable(RouteSearch.FromAndTo.class.getClassLoader());
            this.f3817c = parcel.readInt();
            this.f3816b = parcel.readInt();
        }

        public RideRouteQuery() {
            this.f3816b = 1;
            this.f3817c = 1;
        }

        public int hashCode() {
            FromAndTo fromAndTo = this.f3815a;
            return (((((fromAndTo == null ? 0 : fromAndTo.hashCode()) + 31) * 31) + this.f3816b) * 31) + this.f3817c;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            RideRouteQuery rideRouteQuery = (RideRouteQuery) obj;
            FromAndTo fromAndTo = this.f3815a;
            if (fromAndTo == null) {
                if (rideRouteQuery.f3815a != null) {
                    return false;
                }
            } else if (!fromAndTo.equals(rideRouteQuery.f3815a)) {
                return false;
            }
            return this.f3816b == rideRouteQuery.f3816b && this.f3817c == rideRouteQuery.f3817c;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public RideRouteQuery m7812clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearchV2", "RideRouteQueryclone");
            }
            RideRouteQuery rideRouteQuery = new RideRouteQuery(this.f3815a);
            rideRouteQuery.setShowFields(this.f3816b);
            rideRouteQuery.setAlternativeRoute(this.f3817c);
            return rideRouteQuery;
        }
    }

    public static class BusRouteQuery implements Parcelable, Cloneable {
        public static final Parcelable.Creator<BusRouteQuery> CREATOR = new Parcelable.Creator<BusRouteQuery>() { // from class: com.amap.api.services.route.RouteSearchV2.BusRouteQuery.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ BusRouteQuery createFromParcel(Parcel parcel) {
                return m4143a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ BusRouteQuery[] newArray(int i) {
                return m4144a(i);
            }

            /* JADX INFO: renamed from: a */
            private static BusRouteQuery m4143a(Parcel parcel) {
                return new BusRouteQuery(parcel);
            }

            /* JADX INFO: renamed from: a */
            private static BusRouteQuery[] m4144a(int i) {
                return new BusRouteQuery[i];
            }
        };

        /* JADX INFO: renamed from: a */
        private FromAndTo f3758a;

        /* JADX INFO: renamed from: b */
        private int f3759b;

        /* JADX INFO: renamed from: c */
        private String f3760c;

        /* JADX INFO: renamed from: d */
        private String f3761d;

        /* JADX INFO: renamed from: e */
        private String f3762e;

        /* JADX INFO: renamed from: f */
        private String f3763f;

        /* JADX INFO: renamed from: g */
        private int f3764g;

        /* JADX INFO: renamed from: h */
        private String f3765h;

        /* JADX INFO: renamed from: i */
        private String f3766i;

        /* JADX INFO: renamed from: j */
        private String f3767j;

        /* JADX INFO: renamed from: k */
        private String f3768k;

        /* JADX INFO: renamed from: l */
        private int f3769l;

        /* JADX INFO: renamed from: m */
        private int f3770m;

        /* JADX INFO: renamed from: n */
        private int f3771n;

        /* JADX INFO: renamed from: o */
        private int f3772o;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public String getAd1() {
            return this.f3767j;
        }

        public String getAd2() {
            return this.f3768k;
        }

        public int getAlternativeRoute() {
            return this.f3769l;
        }

        public String getCity() {
            return this.f3760c;
        }

        public String getCityd() {
            return this.f3761d;
        }

        public String getDate() {
            return this.f3762e;
        }

        public String getDestinationPoiId() {
            return this.f3766i;
        }

        public FromAndTo getFromAndTo() {
            return this.f3758a;
        }

        public int getMaxTrans() {
            return this.f3771n;
        }

        public int getMode() {
            return this.f3759b;
        }

        public int getMultiExport() {
            return this.f3770m;
        }

        public int getNightFlag() {
            return this.f3764g;
        }

        public String getOriginPoiId() {
            return this.f3765h;
        }

        public int getShowFields() {
            return this.f3772o;
        }

        public String getTime() {
            return this.f3763f;
        }

        public void setAd1(String str) {
            this.f3767j = str;
        }

        public void setAd2(String str) {
            this.f3768k = str;
        }

        public void setAlternativeRoute(int i) {
            this.f3769l = i;
        }

        public void setCityd(String str) {
            this.f3761d = str;
        }

        public void setDate(String str) {
            this.f3762e = str;
        }

        public void setDestinationPoiId(String str) {
            this.f3766i = str;
        }

        public void setMaxTrans(int i) {
            this.f3771n = i;
        }

        public void setMultiExport(int i) {
            this.f3770m = i;
        }

        public void setOriginPoiId(String str) {
            this.f3765h = str;
        }

        public void setShowFields(int i) {
            this.f3772o = i;
        }

        public void setTime(String str) {
            this.f3763f = str;
        }

        public BusRouteQuery(FromAndTo fromAndTo, int i, String str, int i2) {
            this.f3769l = 5;
            this.f3770m = 0;
            this.f3771n = 4;
            this.f3772o = 1;
            this.f3758a = fromAndTo;
            this.f3759b = i;
            this.f3760c = str;
            this.f3764g = i2;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeParcelable(this.f3758a, i);
            parcel.writeInt(this.f3759b);
            parcel.writeString(this.f3760c);
            parcel.writeInt(this.f3764g);
            parcel.writeString(this.f3761d);
            parcel.writeInt(this.f3772o);
            parcel.writeString(this.f3765h);
            parcel.writeString(this.f3766i);
            parcel.writeString(this.f3767j);
            parcel.writeString(this.f3768k);
            parcel.writeInt(this.f3769l);
            parcel.writeInt(this.f3771n);
            parcel.writeInt(this.f3770m);
            parcel.writeString(this.f3762e);
            parcel.writeString(this.f3763f);
        }

        public BusRouteQuery(Parcel parcel) {
            this.f3759b = 0;
            this.f3764g = 0;
            this.f3769l = 5;
            this.f3770m = 0;
            this.f3771n = 4;
            this.f3772o = 1;
            this.f3758a = (FromAndTo) parcel.readParcelable(FromAndTo.class.getClassLoader());
            this.f3759b = parcel.readInt();
            this.f3760c = parcel.readString();
            this.f3764g = parcel.readInt();
            this.f3761d = parcel.readString();
            this.f3772o = parcel.readInt();
            this.f3765h = parcel.readString();
            this.f3766i = parcel.readString();
            this.f3762e = parcel.readString();
            this.f3763f = parcel.readString();
            this.f3771n = parcel.readInt();
            this.f3770m = parcel.readInt();
            this.f3769l = parcel.readInt();
            this.f3767j = parcel.readString();
            this.f3768k = parcel.readString();
        }

        public BusRouteQuery() {
            this.f3759b = 0;
            this.f3764g = 0;
            this.f3769l = 5;
            this.f3770m = 0;
            this.f3771n = 4;
            this.f3772o = 1;
        }

        public int hashCode() {
            return (((((((((((((((((((((((((((this.f3758a.hashCode() * 31) + this.f3759b) * 31) + this.f3760c.hashCode()) * 31) + this.f3761d.hashCode()) * 31) + this.f3762e.hashCode()) * 31) + this.f3763f.hashCode()) * 31) + this.f3764g) * 31) + this.f3765h.hashCode()) * 31) + this.f3766i.hashCode()) * 31) + this.f3767j.hashCode()) * 31) + this.f3768k.hashCode()) * 31) + this.f3769l) * 31) + this.f3770m) * 31) + this.f3771n) * 31) + this.f3772o;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            BusRouteQuery busRouteQuery = (BusRouteQuery) obj;
            if (this.f3759b == busRouteQuery.f3759b && this.f3764g == busRouteQuery.f3764g && this.f3765h.equals(busRouteQuery.f3765h) && this.f3766i.equals(busRouteQuery.f3766i) && this.f3769l == busRouteQuery.f3769l && this.f3770m == busRouteQuery.f3770m && this.f3771n == busRouteQuery.f3771n && this.f3772o == busRouteQuery.f3772o && this.f3758a.equals(busRouteQuery.f3758a) && this.f3760c.equals(busRouteQuery.f3760c) && this.f3761d.equals(busRouteQuery.f3761d) && this.f3762e.equals(busRouteQuery.f3762e) && this.f3763f.equals(busRouteQuery.f3763f) && this.f3767j.equals(busRouteQuery.f3767j)) {
                return this.f3768k.equals(busRouteQuery.f3768k);
            }
            return false;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public BusRouteQuery m7809clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "RouteSearchV2", "BusRouteQueryclone");
            }
            BusRouteQuery busRouteQuery = new BusRouteQuery(this.f3758a, this.f3759b, this.f3760c, this.f3764g);
            busRouteQuery.setCityd(this.f3761d);
            busRouteQuery.setShowFields(this.f3772o);
            busRouteQuery.setDate(this.f3762e);
            busRouteQuery.setTime(this.f3763f);
            busRouteQuery.setAd1(this.f3767j);
            busRouteQuery.setAd2(this.f3768k);
            busRouteQuery.setOriginPoiId(this.f3765h);
            busRouteQuery.setDestinationPoiId(this.f3766i);
            busRouteQuery.setMaxTrans(this.f3771n);
            busRouteQuery.setMultiExport(this.f3770m);
            busRouteQuery.setAlternativeRoute(this.f3769l);
            return busRouteQuery;
        }
    }
}
