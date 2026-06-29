package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.maps.offlinemap.OfflineMapStatus;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IRouteSearchV2;
import com.amap.api.services.route.BusRouteResultV2;
import com.amap.api.services.route.DriveRouteResultV2;
import com.amap.api.services.route.RideRouteResultV2;
import com.amap.api.services.route.RouteSearchV2;
import com.amap.api.services.route.WalkRouteResultV2;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hv */
/* JADX INFO: compiled from: RouteSearchCoreV2.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0703hv implements IRouteSearchV2 {

    /* JADX INFO: renamed from: a */
    private RouteSearchV2.OnRouteSearchListener f1348a;

    /* JADX INFO: renamed from: b */
    private Context f1349b;

    /* JADX INFO: renamed from: c */
    private Handler f1350c;

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final void setRouteSearchListener(RouteSearchV2.OnRouteSearchListener onRouteSearchListener) {
        this.f1348a = onRouteSearchListener;
    }

    public C0703hv(Context context) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1349b = context.getApplicationContext();
        this.f1350c = HandlerC0656gb.m2070a();
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2323a(RouteSearchV2.FromAndTo fromAndTo) {
        return (fromAndTo == null || fromAndTo.getFrom() == null || fromAndTo.getTo() == null) ? false : true;
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final DriveRouteResultV2 calculateDriveRoute(RouteSearchV2.DriveRouteQuery driveRouteQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1349b);
            if (driveRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!m2323a(driveRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            C0673gs.m2143a();
            C0673gs.m2144b(driveRouteQuery.getPassedByPoints());
            C0673gs.m2143a().m2157c(driveRouteQuery.getAvoidpolygons());
            RouteSearchV2.DriveRouteQuery driveRouteQueryClone = driveRouteQuery.m7810clone();
            DriveRouteResultV2 driveRouteResultV2D = new C0649fv(this.f1349b, driveRouteQueryClone).m1872d();
            if (driveRouteResultV2D != null) {
                driveRouteResultV2D.setDriveQuery(driveRouteQueryClone);
            }
            return driveRouteResultV2D;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "RouteSearch", "calculateDriveRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final void calculateDriveRouteAsyn(final RouteSearchV2.DriveRouteQuery driveRouteQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hv.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    messageObtainMessage.what = 101;
                    messageObtainMessage.arg1 = 101;
                    Bundle bundle = new Bundle();
                    DriveRouteResultV2 driveRouteResultV2CalculateDriveRoute = null;
                    try {
                        try {
                            driveRouteResultV2CalculateDriveRoute = C0703hv.this.calculateDriveRoute(driveRouteQuery);
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = C0703hv.this.f1348a;
                        bundle.putParcelable("result", driveRouteResultV2CalculateDriveRoute);
                        messageObtainMessage.setData(bundle);
                        C0703hv.this.f1350c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "RouteSearch", "calculateDriveRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final WalkRouteResultV2 calculateWalkRoute(RouteSearchV2.WalkRouteQuery walkRouteQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1349b);
            if (walkRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!m2323a(walkRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            C0673gs.m2143a().m2154b(walkRouteQuery.getFromAndTo());
            RouteSearchV2.WalkRouteQuery walkRouteQueryClone = walkRouteQuery.m7813clone();
            WalkRouteResultV2 walkRouteResultV2D = new C0685hd(this.f1349b, walkRouteQueryClone).m1872d();
            if (walkRouteResultV2D != null) {
                walkRouteResultV2D.setWalkQuery(walkRouteQueryClone);
            }
            return walkRouteResultV2D;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "RouteSearch", "calculateWalkRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final void calculateWalkRouteAsyn(final RouteSearchV2.WalkRouteQuery walkRouteQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hv.2
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    messageObtainMessage.what = 102;
                    messageObtainMessage.arg1 = 101;
                    Bundle bundle = new Bundle();
                    WalkRouteResultV2 walkRouteResultV2CalculateWalkRoute = null;
                    try {
                        try {
                            walkRouteResultV2CalculateWalkRoute = C0703hv.this.calculateWalkRoute(walkRouteQuery);
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = C0703hv.this.f1348a;
                        bundle.putParcelable("result", walkRouteResultV2CalculateWalkRoute);
                        messageObtainMessage.setData(bundle);
                        C0703hv.this.f1350c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "RouteSearch", "calculateWalkRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final RideRouteResultV2 calculateRideRoute(RouteSearchV2.RideRouteQuery rideRouteQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1349b);
            if (rideRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!m2323a(rideRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            C0673gs.m2143a().m2148a(rideRouteQuery.getFromAndTo());
            RouteSearchV2.RideRouteQuery rideRouteQueryClone = rideRouteQuery.m7812clone();
            RideRouteResultV2 rideRouteResultV2D = new C0676gv(this.f1349b, rideRouteQueryClone).m1872d();
            if (rideRouteResultV2D != null) {
                rideRouteResultV2D.setRideQuery(rideRouteQueryClone);
            }
            return rideRouteResultV2D;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "RouteSearch", "calculaterideRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final void calculateRideRouteAsyn(final RouteSearchV2.RideRouteQuery rideRouteQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hv.3
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    messageObtainMessage.what = OfflineMapStatus.EXCEPTION_SDCARD;
                    messageObtainMessage.arg1 = 101;
                    Bundle bundle = new Bundle();
                    RideRouteResultV2 rideRouteResultV2CalculateRideRoute = null;
                    try {
                        try {
                            rideRouteResultV2CalculateRideRoute = C0703hv.this.calculateRideRoute(rideRouteQuery);
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = C0703hv.this.f1348a;
                        bundle.putParcelable("result", rideRouteResultV2CalculateRideRoute);
                        messageObtainMessage.setData(bundle);
                        C0703hv.this.f1350c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "RouteSearch", "calculateRideRouteAsyn");
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final BusRouteResultV2 calculateBusRoute(RouteSearchV2.BusRouteQuery busRouteQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1349b);
            if (busRouteQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            if (!m2323a(busRouteQuery.getFromAndTo())) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            RouteSearchV2.BusRouteQuery busRouteQueryClone = busRouteQuery.m7809clone();
            BusRouteResultV2 busRouteResultV2D = new C0638fk(this.f1349b, busRouteQueryClone).m1872d();
            if (busRouteResultV2D != null) {
                busRouteResultV2D.setBusQuery(busRouteQueryClone);
            }
            return busRouteResultV2D;
        } catch (AMapException e) {
            C0644fq.m1911a(e, "RouteSearch", "calculateBusRoute");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IRouteSearchV2
    public final void calculateBusRouteAsyn(final RouteSearchV2.BusRouteQuery busRouteQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hv.4
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    messageObtainMessage.what = 100;
                    messageObtainMessage.arg1 = 101;
                    Bundle bundle = new Bundle();
                    BusRouteResultV2 busRouteResultV2CalculateBusRoute = null;
                    try {
                        try {
                            busRouteResultV2CalculateBusRoute = C0703hv.this.calculateBusRoute(busRouteQuery);
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                        }
                    } finally {
                        messageObtainMessage.obj = C0703hv.this.f1348a;
                        bundle.putParcelable("result", busRouteResultV2CalculateBusRoute);
                        messageObtainMessage.setData(bundle);
                        C0703hv.this.f1350c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "RouteSearch", "calculateBusRouteAsyn");
        }
    }
}
