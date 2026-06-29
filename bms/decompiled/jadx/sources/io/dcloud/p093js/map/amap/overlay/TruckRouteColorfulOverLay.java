package io.dcloud.p093js.map.amap.overlay;

import android.content.Context;
import android.graphics.Color;
import com.amap.api.maps.AMap;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.PolylineOptions;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.route.TMC;
import com.amap.api.services.route.TruckPath;
import com.amap.api.services.route.TruckStep;
import io.dcloud.p093js.map.amap.adapter.AMapR;
import io.dcloud.p093js.map.amap.util.AMapUtil;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class TruckRouteColorfulOverLay extends RouteOverlay {
    private boolean isColorfulline;
    private Context mContext;
    private List<LatLng> mLatLngsOfPath;
    private PolylineOptions mPolylineOptions;
    private float mWidth;
    private List<LatLonPoint> throughPointList;
    private List<Marker> throughPointMarkerList;
    private boolean throughPointMarkerVisible;
    private List<TMC> tmcs;
    private TruckPath truckPath;

    private void addLimitMarker(TruckStep step, LatLng latLng) {
    }

    @Override // io.dcloud.p093js.map.amap.overlay.RouteOverlay
    public float getRouteWidth() {
        return this.mWidth;
    }

    public void setIsColorfulline(boolean iscolorfulline) {
        this.isColorfulline = iscolorfulline;
    }

    public void setRouteWidth(float mWidth) {
        this.mWidth = mWidth;
    }

    public TruckRouteColorfulOverLay(Context context, AMap amap, TruckPath path, LatLonPoint start, LatLonPoint end, List<LatLonPoint> throughPointList) {
        super(context);
        this.throughPointMarkerList = new ArrayList();
        this.throughPointMarkerVisible = true;
        this.isColorfulline = true;
        this.mWidth = 17.0f;
        this.mContext = context;
        this.mAMap = amap;
        this.truckPath = path;
        this.startPoint = AMapUtil.convertToLatLng(start);
        this.endPoint = AMapUtil.convertToLatLng(end);
        this.throughPointList = throughPointList;
    }

    public void addToMap() {
        initPolylineOptions();
        try {
            if (this.mAMap != null && this.mWidth != 0.0f && this.truckPath != null) {
                this.mLatLngsOfPath = new ArrayList();
                this.tmcs = new ArrayList();
                List<TruckStep> steps = this.truckPath.getSteps();
                this.mPolylineOptions.add(this.startPoint);
                for (TruckStep truckStep : steps) {
                    List<LatLonPoint> polyline = truckStep.getPolyline();
                    this.tmcs.addAll(truckStep.getTMCs());
                    for (LatLonPoint latLonPoint : polyline) {
                        this.mPolylineOptions.add(convertToLatLng(latLonPoint));
                        this.mLatLngsOfPath.add(convertToLatLng(latLonPoint));
                    }
                }
                this.mPolylineOptions.add(this.endPoint);
                if (this.startMarker != null) {
                    this.startMarker.remove();
                    this.startMarker = null;
                }
                if (this.endMarker != null) {
                    this.endMarker.remove();
                    this.endMarker = null;
                }
                addStartAndEndMarker();
                addThroughPointMarker();
                if (this.isColorfulline && this.tmcs.size() > 0) {
                    colorWayUpdate(this.tmcs);
                } else {
                    showPolyline();
                }
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private void initPolylineOptions() {
        this.mPolylineOptions = null;
        PolylineOptions polylineOptions = new PolylineOptions();
        this.mPolylineOptions = polylineOptions;
        polylineOptions.color(getDriveColor()).width(getRouteWidth());
    }

    private void showPolyline() {
        addPolyLine(this.mPolylineOptions);
    }

    private void colorWayUpdate(List<TMC> tmcSection) {
        List<LatLng> list;
        if (this.mAMap == null || (list = this.mLatLngsOfPath) == null || list.size() <= 0 || tmcSection == null || tmcSection.size() <= 0) {
            return;
        }
        LatLng pointForDis = this.mLatLngsOfPath.get(0);
        ArrayList arrayList = new ArrayList();
        addPolyLine(new PolylineOptions().add(this.startPoint, pointForDis).setDottedLine(true));
        PolylineOptions polylineOptions = new PolylineOptions();
        List<LatLng> list2 = this.mLatLngsOfPath;
        addPolyLine(polylineOptions.add(list2.get(list2.size() - 1), this.endPoint).setDottedLine(true));
        int i = 0;
        int i2 = 0;
        double d = 0.0d;
        while (i < this.mLatLngsOfPath.size() && i2 < tmcSection.size()) {
            TMC tmc = tmcSection.get(i2);
            LatLng latLng = this.mLatLngsOfPath.get(i);
            double dCalculateDistance = calculateDistance(pointForDis, latLng);
            Double.isNaN(dCalculateDistance);
            d += dCalculateDistance;
            int i3 = i2;
            if (d > tmc.getDistance() + 1) {
                double distance = tmc.getDistance();
                Double.isNaN(distance);
                Double.isNaN(dCalculateDistance);
                pointForDis = getPointForDis(pointForDis, latLng, dCalculateDistance - (d - distance));
                arrayList.add(pointForDis);
                i--;
            } else {
                arrayList.add(latLng);
                pointForDis = latLng;
            }
            if (d >= tmc.getDistance() || i == this.mLatLngsOfPath.size() - 1) {
                if (i3 == tmcSection.size() - 1 && i < this.mLatLngsOfPath.size() - 1) {
                    while (true) {
                        i++;
                        if (i >= this.mLatLngsOfPath.size()) {
                            break;
                        } else {
                            arrayList.add(this.mLatLngsOfPath.get(i));
                        }
                    }
                }
                i2 = i3 + 1;
                if (tmc.getStatus().equals("畅通")) {
                    addPolyLine(new PolylineOptions().addAll(arrayList).width(this.mWidth).color(-16711936));
                } else if (tmc.getStatus().equals("缓行")) {
                    addPolyLine(new PolylineOptions().addAll(arrayList).width(this.mWidth).color(-256));
                } else if (tmc.getStatus().equals("拥堵")) {
                    addPolyLine(new PolylineOptions().addAll(arrayList).width(this.mWidth).color(-65536));
                } else if (tmc.getStatus().equals("严重拥堵")) {
                    addPolyLine(new PolylineOptions().addAll(arrayList).width(this.mWidth).color(Color.parseColor("#990033")));
                } else {
                    addPolyLine(new PolylineOptions().addAll(arrayList).width(this.mWidth).color(Color.parseColor("#537edc")));
                }
                arrayList.clear();
                arrayList.add(pointForDis);
                d = 0.0d;
            } else {
                i2 = i3;
            }
            if (i == this.mLatLngsOfPath.size() - 1) {
                addPolyLine(new PolylineOptions().add(latLng, this.endPoint).setDottedLine(true));
            }
            i++;
        }
    }

    public LatLng convertToLatLng(LatLonPoint point) {
        return new LatLng(point.getLatitude(), point.getLongitude());
    }

    @Override // io.dcloud.p093js.map.amap.overlay.RouteOverlay
    protected LatLngBounds getLatLngBounds() {
        LatLngBounds.Builder builder = LatLngBounds.builder();
        builder.include(new LatLng(this.startPoint.latitude, this.startPoint.longitude));
        builder.include(new LatLng(this.endPoint.latitude, this.endPoint.longitude));
        List<LatLonPoint> list = this.throughPointList;
        if (list != null && list.size() > 0) {
            for (int i = 0; i < this.throughPointList.size(); i++) {
                builder.include(new LatLng(this.throughPointList.get(i).getLatitude(), this.throughPointList.get(i).getLongitude()));
            }
        }
        return builder.build();
    }

    public void setThroughPointIconVisibility(boolean visible) {
        try {
            this.throughPointMarkerVisible = visible;
            List<Marker> list = this.throughPointMarkerList;
            if (list == null || list.size() <= 0) {
                return;
            }
            for (int i = 0; i < this.throughPointMarkerList.size(); i++) {
                this.throughPointMarkerList.get(i).setVisible(visible);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private void addThroughPointMarker() {
        List<LatLonPoint> list = this.throughPointList;
        if (list == null || list.size() <= 0) {
            return;
        }
        for (int i = 0; i < this.throughPointList.size(); i++) {
            LatLonPoint latLonPoint = this.throughPointList.get(i);
            if (latLonPoint != null) {
                this.throughPointMarkerList.add(this.mAMap.addMarker(new MarkerOptions().position(new LatLng(latLonPoint.getLatitude(), latLonPoint.getLongitude())).visible(this.throughPointMarkerVisible).icon(getThroughPointBitDes()).title("途经点")));
            }
        }
    }

    private BitmapDescriptor getThroughPointBitDes() {
        return BitmapDescriptorFactory.fromResource(AMapR.AMAP_DRAWABLE_AMAP_THROUGH);
    }

    public static int calculateDistance(LatLng start, LatLng end) {
        return calculateDistance(start.longitude, start.latitude, end.longitude, end.latitude);
    }

    public static int calculateDistance(double x1, double y1, double x2, double y2) {
        double d = x1 * 0.01745329251994329d;
        double d2 = y1 * 0.01745329251994329d;
        double d3 = x2 * 0.01745329251994329d;
        double d4 = y2 * 0.01745329251994329d;
        double dSin = Math.sin(d);
        double dSin2 = Math.sin(d2);
        double dCos = Math.cos(d);
        double dCos2 = Math.cos(d2);
        double dSin3 = Math.sin(d3);
        double dSin4 = Math.sin(d4);
        double dCos3 = Math.cos(d3);
        double dCos4 = Math.cos(d4);
        double d5 = (dCos * dCos2) - (dCos3 * dCos4);
        double d6 = (dCos2 * dSin) - (dCos4 * dSin3);
        double d7 = dSin2 - dSin4;
        return (int) (Math.asin(Math.sqrt(((d5 * d5) + (d6 * d6)) + (d7 * d7)) / 2.0d) * 1.27420015798544E7d);
    }

    public static LatLng getPointForDis(LatLng sPt, LatLng ePt, double dis) {
        double dCalculateDistance = calculateDistance(sPt, ePt);
        Double.isNaN(dCalculateDistance);
        double d = dis / dCalculateDistance;
        return new LatLng(((ePt.latitude - sPt.latitude) * d) + sPt.latitude, ((ePt.longitude - sPt.longitude) * d) + sPt.longitude);
    }

    @Override // io.dcloud.p093js.map.amap.overlay.RouteOverlay
    public void removeFromMap() {
        try {
            super.removeFromMap();
            List<Marker> list = this.throughPointMarkerList;
            if (list == null || list.size() <= 0) {
                return;
            }
            for (int i = 0; i < this.throughPointMarkerList.size(); i++) {
                this.throughPointMarkerList.get(i).remove();
            }
            this.throughPointMarkerList.clear();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
