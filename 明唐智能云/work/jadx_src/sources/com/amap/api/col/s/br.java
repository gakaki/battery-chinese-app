package com.amap.api.col.s;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.s.cf;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IRouteSearch;
import com.amap.api.services.route.BusRouteResult;
import com.amap.api.services.route.DriveRoutePlanResult;
import com.amap.api.services.route.DriveRouteResult;
import com.amap.api.services.route.RideRouteResult;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.TruckRouteRestult;
import com.amap.api.services.route.WalkRouteResult;

/* JADX INFO: compiled from: RouteSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class br implements IRouteSearch {
    private RouteSearch.OnRouteSearchListener a;
    private RouteSearch.OnTruckRouteSearchListener b;
    private RouteSearch.OnRoutePlanSearchListener c;
    private Context d;
    private Handler e;

    public br(Context context) throws AMapException {
        cg cgVarA = cf.a(context, m.a(false));
        if (cgVarA.a != cf.c.SuccessCode) {
            throw new AMapException(cgVarA.b, 1, cgVarA.b, cgVarA.a.a());
        }
        this.d = context.getApplicationContext();
        this.e = y.a();
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void setRouteSearchListener(RouteSearch.OnRouteSearchListener onRouteSearchListener) {
        this.a = onRouteSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void setOnTruckRouteSearchListener(RouteSearch.OnTruckRouteSearchListener onTruckRouteSearchListener) {
        this.b = onTruckRouteSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void setOnRoutePlanSearchListener(RouteSearch.OnRoutePlanSearchListener onRoutePlanSearchListener) {
        this.c = onRoutePlanSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final WalkRouteResult calculateWalkRoute(RouteSearch.WalkRouteQuery walkRouteQuery) throws AMapException {
        try {
            w.a(this.d);
            if (walkRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!a(walkRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            ap.a().b(walkRouteQuery.getFromAndTo());
            RouteSearch.WalkRouteQuery walkRouteQueryClone = walkRouteQuery.m183clone();
            WalkRouteResult walkRouteResultC = new az(this.d, walkRouteQueryClone).c();
            if (walkRouteResultC != null) {
                walkRouteResultC.setWalkQuery(walkRouteQueryClone);
            }
            return walkRouteResultC;
        } catch (AMapException e) {
            n.a(e, "RouteSearch", "calculateWalkRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void calculateWalkRouteAsyn(final RouteSearch.WalkRouteQuery walkRouteQuery) {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.br.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.what = 102;
                    messageObtainMessage.arg1 = 1;
                    Bundle bundle = new Bundle();
                    WalkRouteResult walkRouteResultCalculateWalkRoute = null;
                    try {
                        try {
                            walkRouteResultCalculateWalkRoute = br.this.calculateWalkRoute(walkRouteQuery);
                            bundle.putInt("errorCode", 1000);
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = br.this.a;
                        bundle.putParcelable("result", walkRouteResultCalculateWalkRoute);
                        messageObtainMessage.setData(bundle);
                        br.this.e.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            n.a(th, "RouteSearch", "calculateWalkRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final BusRouteResult calculateBusRoute(RouteSearch.BusRouteQuery busRouteQuery) throws AMapException {
        try {
            w.a(this.d);
            if (busRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!a(busRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            RouteSearch.BusRouteQuery busRouteQueryClone = busRouteQuery.m177clone();
            BusRouteResult busRouteResultC = new g(this.d, busRouteQueryClone).c();
            if (busRouteResultC != null) {
                busRouteResultC.setBusQuery(busRouteQueryClone);
            }
            return busRouteResultC;
        } catch (AMapException e) {
            n.a(e, "RouteSearch", "calculateBusRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void calculateBusRouteAsyn(final RouteSearch.BusRouteQuery busRouteQuery) {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.br.2
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.what = 100;
                    messageObtainMessage.arg1 = 1;
                    Bundle bundle = new Bundle();
                    BusRouteResult busRouteResultCalculateBusRoute = null;
                    try {
                        try {
                            busRouteResultCalculateBusRoute = br.this.calculateBusRoute(busRouteQuery);
                            bundle.putInt("errorCode", 1000);
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = br.this.a;
                        bundle.putParcelable("result", busRouteResultCalculateBusRoute);
                        messageObtainMessage.setData(bundle);
                        br.this.e.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            n.a(th, "RouteSearch", "calculateBusRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final DriveRouteResult calculateDriveRoute(RouteSearch.DriveRouteQuery driveRouteQuery) throws AMapException {
        try {
            w.a(this.d);
            if (driveRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!a(driveRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            ap.a().a(driveRouteQuery.getPassedByPoints());
            ap.a().c(driveRouteQuery.getAvoidpolygons());
            RouteSearch.DriveRouteQuery driveRouteQueryClone = driveRouteQuery.m179clone();
            DriveRouteResult driveRouteResultC = new r(this.d, driveRouteQueryClone).c();
            if (driveRouteResultC != null) {
                driveRouteResultC.setDriveQuery(driveRouteQueryClone);
            }
            return driveRouteResultC;
        } catch (AMapException e) {
            n.a(e, "RouteSearch", "calculateDriveRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void calculateDriveRouteAsyn(final RouteSearch.DriveRouteQuery driveRouteQuery) {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.br.3
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.what = 101;
                    messageObtainMessage.arg1 = 1;
                    Bundle bundle = new Bundle();
                    DriveRouteResult driveRouteResultCalculateDriveRoute = null;
                    try {
                        try {
                            driveRouteResultCalculateDriveRoute = br.this.calculateDriveRoute(driveRouteQuery);
                            bundle.putInt("errorCode", 1000);
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = br.this.a;
                        bundle.putParcelable("result", driveRouteResultCalculateDriveRoute);
                        messageObtainMessage.setData(bundle);
                        br.this.e.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            n.a(th, "RouteSearch", "calculateDriveRouteAsyn");
        }
    }

    private static boolean a(RouteSearch.FromAndTo fromAndTo) {
        return (fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) ? false : true;
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void calculateRideRouteAsyn(final RouteSearch.RideRouteQuery rideRouteQuery) {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.br.4
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.what = 103;
                    messageObtainMessage.arg1 = 1;
                    Bundle bundle = new Bundle();
                    RideRouteResult rideRouteResultCalculateRideRoute = null;
                    try {
                        try {
                            rideRouteResultCalculateRideRoute = br.this.calculateRideRoute(rideRouteQuery);
                            bundle.putInt("errorCode", 1000);
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = br.this.a;
                        bundle.putParcelable("result", rideRouteResultCalculateRideRoute);
                        messageObtainMessage.setData(bundle);
                        br.this.e.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            n.a(th, "RouteSearch", "calculateRideRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final RideRouteResult calculateRideRoute(RouteSearch.RideRouteQuery rideRouteQuery) throws AMapException {
        try {
            w.a(this.d);
            if (rideRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!a(rideRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            ap.a().a(rideRouteQuery.getFromAndTo());
            RouteSearch.RideRouteQuery rideRouteQueryClone = rideRouteQuery.m181clone();
            RideRouteResult rideRouteResultC = new ar(this.d, rideRouteQueryClone).c();
            if (rideRouteResultC != null) {
                rideRouteResultC.setRideQuery(rideRouteQueryClone);
            }
            return rideRouteResultC;
        } catch (AMapException e) {
            n.a(e, "RouteSearch", "calculaterideRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final TruckRouteRestult calculateTruckRoute(RouteSearch.TruckRouteQuery truckRouteQuery) throws AMapException {
        try {
            w.a(this.d);
            if (truckRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!a(truckRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            ap.a().a(truckRouteQuery.getFromAndTo(), truckRouteQuery.getPassedByPoints());
            ap.a();
            ap.b(truckRouteQuery.getPassedByPoints());
            RouteSearch.TruckRouteQuery truckRouteQueryClone = truckRouteQuery.m182clone();
            TruckRouteRestult truckRouteRestultC = new ay(this.d, truckRouteQueryClone).c();
            if (truckRouteRestultC != null) {
                truckRouteRestultC.setTruckQuery(truckRouteQueryClone);
            }
            return truckRouteRestultC;
        } catch (AMapException e) {
            n.a(e, "RouteSearch", "calculateDriveRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void calculateTruckRouteAsyn(final RouteSearch.TruckRouteQuery truckRouteQuery) {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.br.5
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.what = 104;
                    messageObtainMessage.arg1 = 17;
                    Bundle bundle = new Bundle();
                    TruckRouteRestult truckRouteRestultCalculateTruckRoute = null;
                    try {
                        try {
                            truckRouteRestultCalculateTruckRoute = br.this.calculateTruckRoute(truckRouteQuery);
                            bundle.putInt("errorCode", 1000);
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = br.this.b;
                        bundle.putParcelable("result", truckRouteRestultCalculateTruckRoute);
                        messageObtainMessage.setData(bundle);
                        br.this.e.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            n.a(th, "RouteSearch", "calculateTruckRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final DriveRoutePlanResult calculateDrivePlan(RouteSearch.DrivePlanQuery drivePlanQuery) throws AMapException {
        try {
            w.a(this.d);
            if (drivePlanQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!a(drivePlanQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            DriveRoutePlanResult driveRoutePlanResultC = new q(this.d, drivePlanQuery.m178clone()).c();
            if (driveRoutePlanResultC != null) {
                driveRoutePlanResultC.setDrivePlanQuery(drivePlanQuery);
            }
            return driveRoutePlanResultC;
        } catch (AMapException e) {
            n.a(e, "RouteSearch", "calculateDrivePlan");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearch
    public final void calculateDrivePlanAsyn(final RouteSearch.DrivePlanQuery drivePlanQuery) {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.br.6
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.what = 105;
                    messageObtainMessage.arg1 = 18;
                    Bundle bundle = new Bundle();
                    DriveRoutePlanResult driveRoutePlanResultCalculateDrivePlan = null;
                    try {
                        try {
                            driveRoutePlanResultCalculateDrivePlan = br.this.calculateDrivePlan(drivePlanQuery);
                            bundle.putInt("errorCode", 1000);
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = br.this.c;
                        bundle.putParcelable("result", driveRoutePlanResultCalculateDrivePlan);
                        messageObtainMessage.setData(bundle);
                        br.this.e.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            n.a(th, "RouteSearch", "calculateTruckRouteAsyn");
        }
    }
}
