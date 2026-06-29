package io.dcloud.p093js.map.amap.overlay;

import android.content.Context;
import com.amap.api.maps.AMap;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.PolylineOptions;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.route.BusPath;
import com.amap.api.services.route.BusStep;
import com.amap.api.services.route.Doorway;
import com.amap.api.services.route.RailwayStationItem;
import com.amap.api.services.route.RouteBusLineItem;
import com.amap.api.services.route.RouteRailwayItem;
import com.amap.api.services.route.TaxiItem;
import com.amap.api.services.route.WalkStep;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.p093js.map.amap.util.AMapUtil;
import io.dcloud.p093js.map.amap.util.ChString;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class BusRouteOverlay extends RouteOverlay {
    private BusPath busPath;
    private LatLng latLng;

    public BusRouteOverlay(Context context, AMap amap, BusPath path, LatLonPoint start, LatLonPoint end) {
        super(context);
        this.busPath = path;
        this.startPoint = AMapUtil.convertToLatLng(start);
        this.endPoint = AMapUtil.convertToLatLng(end);
        this.mAMap = amap;
    }

    public void addToMap() {
        try {
            List<BusStep> steps = this.busPath.getSteps();
            for (int i = 0; i < steps.size(); i++) {
                BusStep busStep = steps.get(i);
                if (i < steps.size() - 1) {
                    BusStep busStep2 = steps.get(i + 1);
                    if (busStep.getWalk() != null && busStep.getBusLine() != null) {
                        checkWalkToBusline(busStep);
                    }
                    if (busStep.getBusLine() != null && busStep2.getWalk() != null && busStep2.getWalk().getSteps().size() > 0) {
                        checkBusLineToNextWalk(busStep, busStep2);
                    }
                    if (busStep.getBusLine() != null && busStep2.getWalk() == null && busStep2.getBusLine() != null) {
                        checkBusEndToNextBusStart(busStep, busStep2);
                    }
                    if (busStep.getBusLine() != null && busStep2.getWalk() == null && busStep2.getBusLine() != null) {
                        checkBusToNextBusNoWalk(busStep, busStep2);
                    }
                    if (busStep.getBusLine() != null && busStep2.getRailway() != null) {
                        checkBusLineToNextRailway(busStep, busStep2);
                    }
                    if (busStep2.getWalk() != null && busStep2.getWalk().getSteps().size() > 0 && busStep.getRailway() != null) {
                        checkRailwayToNextWalk(busStep, busStep2);
                    }
                    if (busStep2.getRailway() != null && busStep.getRailway() != null) {
                        checkRailwayToNextRailway(busStep, busStep2);
                    }
                    if (busStep.getRailway() != null && busStep2.getTaxi() != null) {
                        checkRailwayToNextTaxi(busStep, busStep2);
                    }
                }
                if (busStep.getWalk() != null && busStep.getWalk().getSteps().size() > 0) {
                    addWalkSteps(busStep);
                } else if (busStep.getBusLine() == null && busStep.getRailway() == null && busStep.getTaxi() == null) {
                    addWalkPolyline(this.latLng, this.endPoint);
                }
                if (busStep.getBusLine() != null) {
                    RouteBusLineItem busLine = busStep.getBusLine();
                    addBusLineSteps(busLine);
                    addBusStationMarkers(busLine);
                    if (i == steps.size() - 1) {
                        addWalkPolyline(AMapUtil.convertToLatLng(getLastBuslinePoint(busStep)), this.endPoint);
                    }
                }
                if (busStep.getRailway() != null) {
                    addRailwayStep(busStep.getRailway());
                    addRailwayMarkers(busStep.getRailway());
                    if (i == steps.size() - 1) {
                        addWalkPolyline(AMapUtil.convertToLatLng(busStep.getRailway().getArrivalstop().getLocation()), this.endPoint);
                    }
                }
                if (busStep.getTaxi() != null) {
                    addTaxiStep(busStep.getTaxi());
                    addTaxiMarkers(busStep.getTaxi());
                }
            }
            addStartAndEndMarker();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private void checkRailwayToNextTaxi(BusStep busStep, BusStep busStep1) {
        LatLonPoint location = busStep.getRailway().getArrivalstop().getLocation();
        LatLonPoint origin = busStep1.getTaxi().getOrigin();
        if (location.equals(origin)) {
            return;
        }
        addWalkPolyLineByLatLonPoints(location, origin);
    }

    private void checkRailwayToNextRailway(BusStep busStep, BusStep busStep1) {
        LatLonPoint location = busStep.getRailway().getArrivalstop().getLocation();
        LatLonPoint location2 = busStep1.getRailway().getDeparturestop().getLocation();
        if (location.equals(location2)) {
            return;
        }
        addWalkPolyLineByLatLonPoints(location, location2);
    }

    private void checkBusLineToNextRailway(BusStep busStep, BusStep busStep1) {
        LatLonPoint lastBuslinePoint = getLastBuslinePoint(busStep);
        LatLonPoint location = busStep1.getRailway().getDeparturestop().getLocation();
        if (lastBuslinePoint.equals(location)) {
            return;
        }
        addWalkPolyLineByLatLonPoints(lastBuslinePoint, location);
    }

    private void checkRailwayToNextWalk(BusStep busStep, BusStep busStep1) {
        LatLonPoint location = busStep.getRailway().getArrivalstop().getLocation();
        LatLonPoint firstWalkPoint = getFirstWalkPoint(busStep1);
        if (location.equals(firstWalkPoint)) {
            return;
        }
        addWalkPolyLineByLatLonPoints(location, firstWalkPoint);
    }

    private void addRailwayStep(RouteRailwayItem railway) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(railway.getDeparturestop());
        arrayList2.addAll(railway.getViastops());
        arrayList2.add(railway.getArrivalstop());
        for (int i = 0; i < arrayList2.size(); i++) {
            arrayList.add(AMapUtil.convertToLatLng(((RailwayStationItem) arrayList2.get(i)).getLocation()));
        }
        addRailwayPolyline(arrayList);
    }

    private void addTaxiStep(TaxiItem taxi) {
        addPolyLine(new PolylineOptions().width(getRouteWidth()).color(getBusColor()).add(AMapUtil.convertToLatLng(taxi.getOrigin())).add(AMapUtil.convertToLatLng(taxi.getDestination())));
    }

    private void addWalkSteps(BusStep busStep) {
        List<WalkStep> steps = busStep.getWalk().getSteps();
        for (int i = 0; i < steps.size(); i++) {
            WalkStep walkStep = steps.get(i);
            if (i == 0) {
                addWalkStationMarkers(AMapUtil.convertToLatLng(walkStep.getPolyline().get(0)), walkStep.getRoad(), getWalkSnippet(steps));
            }
            List<LatLng> listConvertArrList = AMapUtil.convertArrList(walkStep.getPolyline());
            this.latLng = listConvertArrList.get(listConvertArrList.size() - 1);
            addWalkPolyline(listConvertArrList);
            if (i < steps.size() - 1) {
                LatLng latLng = listConvertArrList.get(listConvertArrList.size() - 1);
                LatLng latLngConvertToLatLng = AMapUtil.convertToLatLng(steps.get(i + 1).getPolyline().get(0));
                if (!latLng.equals(latLngConvertToLatLng)) {
                    addWalkPolyline(latLng, latLngConvertToLatLng);
                }
            }
        }
    }

    private void addBusLineSteps(RouteBusLineItem routeBusLineItem) {
        addBusLineSteps(routeBusLineItem.getPolyline());
    }

    private void addBusLineSteps(List<LatLonPoint> listPoints) {
        if (listPoints.size() < 1) {
            return;
        }
        addPolyLine(new PolylineOptions().width(getRouteWidth()).color(getBusColor()).addAll(AMapUtil.convertArrList(listPoints)));
    }

    private void addWalkStationMarkers(LatLng latLng, String title, String snippet) {
        addStationMarker(new MarkerOptions().position(latLng).title(title).snippet(snippet).anchor(0.5f, 0.5f).visible(this.nodeIconVisible).icon(getWalkBitmapDescriptor()));
    }

    private void addBusStationMarkers(RouteBusLineItem routeBusLineItem) {
        LatLng latLngConvertToLatLng = AMapUtil.convertToLatLng(routeBusLineItem.getDepartureBusStation().getLatLonPoint());
        String busLineName = routeBusLineItem.getBusLineName();
        addStationMarker(new MarkerOptions().position(latLngConvertToLatLng).title(busLineName).snippet(getBusSnippet(routeBusLineItem)).anchor(0.5f, 0.5f).visible(this.nodeIconVisible).icon(getBusBitmapDescriptor()));
    }

    private void addTaxiMarkers(TaxiItem taxiItem) {
        addStationMarker(new MarkerOptions().position(AMapUtil.convertToLatLng(taxiItem.getOrigin())).title(taxiItem.getmSname() + "打车").snippet("到终点").anchor(0.5f, 0.5f).visible(this.nodeIconVisible).icon(getDriveBitmapDescriptor()));
    }

    private void addRailwayMarkers(RouteRailwayItem railway) {
        LatLng latLngConvertToLatLng = AMapUtil.convertToLatLng(railway.getDeparturestop().getLocation());
        addStationMarker(new MarkerOptions().position(latLngConvertToLatLng).title(railway.getDeparturestop().getName() + ChString.GetOn).snippet(railway.getName()).anchor(0.5f, 0.5f).visible(this.nodeIconVisible).icon(getBusBitmapDescriptor()));
        LatLng latLngConvertToLatLng2 = AMapUtil.convertToLatLng(railway.getArrivalstop().getLocation());
        addStationMarker(new MarkerOptions().position(latLngConvertToLatLng2).title(railway.getArrivalstop().getName() + ChString.GetOff).snippet(railway.getName()).anchor(0.5f, 0.5f).visible(this.nodeIconVisible).icon(getBusBitmapDescriptor()));
    }

    private void checkBusToNextBusNoWalk(BusStep busStep, BusStep busStep1) {
        LatLng latLngConvertToLatLng = AMapUtil.convertToLatLng(getLastBuslinePoint(busStep));
        LatLng latLngConvertToLatLng2 = AMapUtil.convertToLatLng(getFirstBuslinePoint(busStep1));
        if (latLngConvertToLatLng2.latitude - latLngConvertToLatLng.latitude > 1.0E-4d || latLngConvertToLatLng2.longitude - latLngConvertToLatLng.longitude > 1.0E-4d) {
            drawLineArrow(latLngConvertToLatLng, latLngConvertToLatLng2);
        }
    }

    private void checkBusEndToNextBusStart(BusStep busStep, BusStep busStep1) {
        LatLng latLngConvertToLatLng = AMapUtil.convertToLatLng(getLastBuslinePoint(busStep));
        LatLng latLngConvertToLatLng2 = AMapUtil.convertToLatLng(getFirstBuslinePoint(busStep1));
        if (latLngConvertToLatLng.equals(latLngConvertToLatLng2)) {
            return;
        }
        drawLineArrow(latLngConvertToLatLng, latLngConvertToLatLng2);
    }

    private void checkBusLineToNextWalk(BusStep busStep, BusStep busStep1) {
        LatLonPoint lastBuslinePoint = getLastBuslinePoint(busStep);
        LatLonPoint firstWalkPoint = getFirstWalkPoint(busStep1);
        if (lastBuslinePoint.equals(firstWalkPoint)) {
            return;
        }
        addWalkPolyLineByLatLonPoints(lastBuslinePoint, firstWalkPoint);
    }

    private void checkWalkToBusline(BusStep busStep) {
        LatLonPoint lastWalkPoint = getLastWalkPoint(busStep);
        LatLonPoint firstBuslinePoint = getFirstBuslinePoint(busStep);
        if (lastWalkPoint.equals(firstBuslinePoint)) {
            return;
        }
        addWalkPolyLineByLatLonPoints(lastWalkPoint, firstBuslinePoint);
    }

    private LatLonPoint getFirstWalkPoint(BusStep busStep1) {
        return busStep1.getWalk().getSteps().get(0).getPolyline().get(0);
    }

    private void addWalkPolyLineByLatLonPoints(LatLonPoint pointFrom, LatLonPoint pointTo) {
        addWalkPolyline(AMapUtil.convertToLatLng(pointFrom), AMapUtil.convertToLatLng(pointTo));
    }

    private void addWalkPolyline(LatLng latLngFrom, LatLng latLngTo) {
        addPolyLine(new PolylineOptions().add(latLngFrom, latLngTo).width(getRouteWidth()).color(getWalkColor()).setDottedLine(true));
    }

    private void addWalkPolyline(List<LatLng> listWalkPolyline) {
        addPolyLine(new PolylineOptions().addAll(listWalkPolyline).color(getWalkColor()).width(getRouteWidth()).setDottedLine(true));
    }

    private void addRailwayPolyline(List<LatLng> listPolyline) {
        addPolyLine(new PolylineOptions().addAll(listPolyline).color(getDriveColor()).width(getRouteWidth()));
    }

    private String getWalkSnippet(List<WalkStep> walkSteps) {
        Iterator<WalkStep> it = walkSteps.iterator();
        float distance = 0.0f;
        while (it.hasNext()) {
            distance += it.next().getDistance();
        }
        return ChString.ByFoot + distance + ChString.Meter;
    }

    public void drawLineArrow(LatLng latLngFrom, LatLng latLngTo) {
        addPolyLine(new PolylineOptions().add(latLngFrom, latLngTo).width(3.0f).color(getBusColor()).width(getRouteWidth()));
    }

    private String getBusSnippet(RouteBusLineItem routeBusLineItem) {
        return Operators.BRACKET_START_STR + routeBusLineItem.getDepartureBusStation().getBusStationName() + "-->" + routeBusLineItem.getArrivalBusStation().getBusStationName() + ") 经过" + (routeBusLineItem.getPassStationNum() + 1) + ChString.Zhan;
    }

    private LatLonPoint getLastWalkPoint(BusStep busStep) {
        return busStep.getWalk().getSteps().get(r2.size() - 1).getPolyline().get(r2.size() - 1);
    }

    private LatLonPoint getExitPoint(BusStep busStep) {
        Doorway exit = busStep.getExit();
        if (exit == null) {
            return null;
        }
        return exit.getLatLonPoint();
    }

    private LatLonPoint getLastBuslinePoint(BusStep busStep) {
        return busStep.getBusLine().getPolyline().get(r2.size() - 1);
    }

    private LatLonPoint getEntrancePoint(BusStep busStep) {
        Doorway entrance = busStep.getEntrance();
        if (entrance == null) {
            return null;
        }
        return entrance.getLatLonPoint();
    }

    private LatLonPoint getFirstBuslinePoint(BusStep busStep) {
        return busStep.getBusLine().getPolyline().get(0);
    }
}
