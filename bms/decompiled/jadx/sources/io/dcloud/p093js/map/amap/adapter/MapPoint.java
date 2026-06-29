package io.dcloud.p093js.map.amap.adapter;

import com.amap.api.maps.model.LatLng;
import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes2.dex */
public class MapPoint {
    private float mLatitude;
    private float mLongitude;

    public double getLatitude() {
        return this.mLatitude;
    }

    public double getLongitude() {
        return this.mLongitude;
    }

    public MapPoint(String pLatitude, String pLongitude) {
        this.mLongitude = Float.parseFloat(pLongitude);
        this.mLatitude = Float.parseFloat(pLatitude);
    }

    public void setLongitude(String pLongitude) {
        this.mLongitude = Float.parseFloat(pLongitude);
    }

    public void setLatitude(String pLatitude) {
        this.mLatitude = Float.parseFloat(pLatitude);
    }

    public LatLng getLatLng() {
        try {
            return new LatLng(this.mLatitude, this.mLongitude);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            return new LatLng(39.90403d, 116.407525d);
        }
    }

    public LatLonPoint getLatLngPoint() {
        try {
            return new LatLonPoint(this.mLatitude, this.mLongitude);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            return new LatLonPoint(39.90403d, 116.407525d);
        }
    }
}
