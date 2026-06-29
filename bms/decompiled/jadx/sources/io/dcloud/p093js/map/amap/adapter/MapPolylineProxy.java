package io.dcloud.p093js.map.amap.adapter;

import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Polyline;
import com.amap.api.maps.model.PolylineOptions;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class MapPolylineProxy {
    private String mJsId;
    private ArrayList<MapPoint> mMapPoints;
    private int mStrokeColor = -16777216;
    private float mStrokeOpacity = 1.0f;
    private int mLineWidth = 5;
    Polyline mMapPolylineImpl = null;

    private int combineOpacity(int color, double opacity) {
        return (((int) (opacity * 255.0d)) << 24) + color;
    }

    public float getLineWidth() {
        return this.mLineWidth;
    }

    public Polyline getPolyline() {
        return this.mMapPolylineImpl;
    }

    public int getStrokeColor() {
        return this.mStrokeColor;
    }

    public float getStrokeOpacity() {
        return this.mStrokeOpacity;
    }

    public MapPolylineProxy(ArrayList<MapPoint> pMapPoints) {
        this.mMapPoints = pMapPoints;
    }

    public void initMapPolyline(DHMapView mapView) {
        this.mMapPolylineImpl = mapView.getMap().addPolyline(getNewGraphic());
    }

    private List<LatLng> createRectangle() {
        ArrayList arrayList = new ArrayList();
        ArrayList<MapPoint> arrayList2 = this.mMapPoints;
        if (arrayList2 != null && !arrayList2.isEmpty()) {
            Iterator<MapPoint> it = this.mMapPoints.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().getLatLng());
            }
        }
        return arrayList;
    }

    public void setPath(ArrayList<MapPoint> pMapPoints) {
        this.mMapPoints = pMapPoints;
        Polyline polyline = this.mMapPolylineImpl;
        if (polyline != null) {
            polyline.setPoints(createRectangle());
        }
    }

    public void setStrokeColor(int pStrokeColor) {
        int i = pStrokeColor | (-2013265920);
        this.mStrokeColor = i;
        Polyline polyline = this.mMapPolylineImpl;
        if (polyline != null) {
            polyline.setColor(combineOpacity(i, this.mStrokeOpacity));
        }
    }

    public void setStrokeOpacity(float pStrokeOpacity) {
        this.mStrokeOpacity = pStrokeOpacity;
        Polyline polyline = this.mMapPolylineImpl;
        if (polyline != null) {
            polyline.setColor(combineOpacity(this.mStrokeColor, pStrokeOpacity));
        }
    }

    public void setLineWidth(int pLineWidth) {
        this.mLineWidth = pLineWidth;
        Polyline polyline = this.mMapPolylineImpl;
        if (polyline != null) {
            polyline.setWidth(pLineWidth);
        }
    }

    private PolylineOptions getNewGraphic() {
        PolylineOptions polylineOptions = new PolylineOptions();
        polylineOptions.width(this.mLineWidth);
        float f = this.mStrokeOpacity;
        if (f != 1.0f) {
            polylineOptions.color(combineOpacity(this.mStrokeColor, f));
        } else {
            polylineOptions.color(this.mStrokeColor);
        }
        polylineOptions.addAll(createRectangle());
        return polylineOptions;
    }
}
