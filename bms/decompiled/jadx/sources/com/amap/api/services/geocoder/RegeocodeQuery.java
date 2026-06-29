package com.amap.api.services.geocoder;

import com.amap.api.services.core.LatLonPoint;

/* JADX INFO: loaded from: classes.dex */
public class RegeocodeQuery {

    /* JADX INFO: renamed from: a */
    private LatLonPoint f3379a;

    /* JADX INFO: renamed from: b */
    private float f3380b;

    /* JADX INFO: renamed from: c */
    private String f3381c = GeocodeSearch.AMAP;

    /* JADX INFO: renamed from: d */
    private String f3382d = "";

    /* JADX INFO: renamed from: e */
    private String f3383e = "distance";

    /* JADX INFO: renamed from: f */
    private String f3384f = "base";

    public String getExtensions() {
        return this.f3384f;
    }

    public String getLatLonType() {
        return this.f3381c;
    }

    public String getMode() {
        return this.f3383e;
    }

    public String getPoiType() {
        return this.f3382d;
    }

    public LatLonPoint getPoint() {
        return this.f3379a;
    }

    public float getRadius() {
        return this.f3380b;
    }

    public void setExtensions(String str) {
        this.f3384f = str;
    }

    public void setMode(String str) {
        this.f3383e = str;
    }

    public void setPoiType(String str) {
        this.f3382d = str;
    }

    public void setPoint(LatLonPoint latLonPoint) {
        this.f3379a = latLonPoint;
    }

    public void setRadius(float f) {
        this.f3380b = f;
    }

    public RegeocodeQuery(LatLonPoint latLonPoint, float f, String str) {
        this.f3379a = latLonPoint;
        this.f3380b = f;
        setLatLonType(str);
    }

    public void setLatLonType(String str) {
        if (str != null) {
            if (str.equals(GeocodeSearch.AMAP) || str.equals(GeocodeSearch.GPS)) {
                this.f3381c = str;
            }
        }
    }

    public int hashCode() {
        String str = this.f3381c;
        int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
        LatLonPoint latLonPoint = this.f3379a;
        return ((iHashCode + (latLonPoint != null ? latLonPoint.hashCode() : 0)) * 31) + Float.floatToIntBits(this.f3380b);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        RegeocodeQuery regeocodeQuery = (RegeocodeQuery) obj;
        String str = this.f3381c;
        if (str == null) {
            if (regeocodeQuery.f3381c != null) {
                return false;
            }
        } else if (!str.equals(regeocodeQuery.f3381c)) {
            return false;
        }
        LatLonPoint latLonPoint = this.f3379a;
        if (latLonPoint == null) {
            if (regeocodeQuery.f3379a != null) {
                return false;
            }
        } else if (!latLonPoint.equals(regeocodeQuery.f3379a)) {
            return false;
        }
        if (Float.floatToIntBits(this.f3380b) != Float.floatToIntBits(regeocodeQuery.f3380b) || !this.f3383e.equals(regeocodeQuery.f3383e)) {
            return false;
        }
        String str2 = this.f3384f;
        if (str2 == null) {
            if (regeocodeQuery.f3384f != null) {
                return false;
            }
        } else if (!str2.equals(regeocodeQuery.f3384f)) {
            return false;
        }
        return true;
    }
}
