package io.dcloud.p093js.map.amap.adapter;

import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Polygon;
import com.amap.api.maps.model.PolygonOptions;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class MapPolygonProxy {
    private String mJsId;
    private ArrayList<MapPoint> mMapPoints;
    private float mScale;
    private int mStrokeColor = -16777216;
    private float mStrokeOpacity = 1.0f;
    private float mLineWidth = 5.0f;
    private int mFillColor = 0;
    private float mFillOpacity = 0.0f;
    Polygon mMapPolygonImpl = null;

    private int combineOpacity(int color, double opacity) {
        return (((int) (opacity * 255.0d)) << 24) + color;
    }

    public int getFillColor() {
        return this.mFillColor;
    }

    public float getFillOpacity() {
        return this.mFillOpacity;
    }

    public float getLineWidth() {
        return this.mLineWidth;
    }

    public Polygon getPolygon() {
        return this.mMapPolygonImpl;
    }

    public int getStrokeColor() {
        return this.mStrokeColor;
    }

    public float getStrokeOpacity() {
        return this.mStrokeOpacity;
    }

    public MapPolygonProxy(ArrayList<MapPoint> pMapPoints, float scale) {
        this.mMapPoints = pMapPoints;
        this.mScale = scale;
    }

    public void initMapPolygon(DHMapView mapview) {
        this.mMapPolygonImpl = mapview.getMap().addPolygon(getPolygonOptions());
    }

    public void setPath(ArrayList<MapPoint> pAryPoint) {
        this.mMapPoints = pAryPoint;
        Polygon polygon = this.mMapPolygonImpl;
        if (polygon != null) {
            polygon.setPoints(createRectangle());
        }
    }

    public void setStrokeColor(int pStrokeColor) {
        int i = pStrokeColor - 16777216;
        this.mStrokeColor = i;
        Polygon polygon = this.mMapPolygonImpl;
        if (polygon != null) {
            polygon.setStrokeColor(combineOpacity(i, this.mStrokeOpacity));
        }
    }

    public void setStrokeOpacity(float pStrokeOpacity) {
        this.mStrokeOpacity = pStrokeOpacity;
        Polygon polygon = this.mMapPolygonImpl;
        if (polygon != null) {
            polygon.setStrokeColor(combineOpacity(this.mStrokeColor, pStrokeOpacity));
        }
    }

    public void setLineWidth(float pLineWidth) {
        this.mLineWidth = pLineWidth;
        Polygon polygon = this.mMapPolygonImpl;
        if (polygon != null) {
            polygon.setStrokeWidth(pLineWidth * this.mScale);
        }
    }

    public void setFillColor(int pFillColor) {
        int i = pFillColor | (-16777216);
        this.mFillColor = i;
        Polygon polygon = this.mMapPolygonImpl;
        if (polygon != null) {
            polygon.setFillColor(combineOpacity(i, this.mFillOpacity));
        }
    }

    public void setFillOpacity(float pFillOpacity) {
        this.mFillOpacity = pFillOpacity;
        Polygon polygon = this.mMapPolygonImpl;
        if (polygon != null) {
            polygon.setFillColor(combineOpacity(this.mFillColor, pFillOpacity));
        }
    }

    private PolygonOptions getPolygonOptions() {
        PolygonOptions polygonOptions = new PolygonOptions();
        polygonOptions.addAll(createRectangle());
        polygonOptions.strokeColor(combineOpacity(this.mStrokeColor, this.mStrokeOpacity));
        polygonOptions.fillColor(combineOpacity(this.mFillColor, this.mFillOpacity));
        polygonOptions.strokeWidth(this.mLineWidth * this.mScale);
        return polygonOptions;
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
}
