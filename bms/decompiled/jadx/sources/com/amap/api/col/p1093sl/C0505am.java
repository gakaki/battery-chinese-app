package com.amap.api.col.p1093sl;

import android.graphics.Point;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.autonavi.amap.mapcore.AbstractCameraUpdateMessage;
import com.autonavi.amap.mapcore.DPoint;
import com.autonavi.amap.mapcore.VirtualEarthProjection;

/* JADX INFO: renamed from: com.amap.api.col.3sl.am */
/* JADX INFO: compiled from: CameraUpdateFactoryDelegate.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0505am {
    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m840a() {
        C0504al c0504al = new C0504al();
        c0504al.nowType = AbstractCameraUpdateMessage.Type.zoomBy;
        c0504al.amount = 1.0f;
        return c0504al;
    }

    /* JADX INFO: renamed from: b */
    public static AbstractCameraUpdateMessage m851b() {
        C0504al c0504al = new C0504al();
        c0504al.nowType = AbstractCameraUpdateMessage.Type.zoomBy;
        c0504al.amount = -1.0f;
        return c0504al;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m842a(float f, float f2) {
        C0503ak c0503ak = new C0503ak();
        c0503ak.nowType = AbstractCameraUpdateMessage.Type.scrollBy;
        c0503ak.xPixel = f;
        c0503ak.yPixel = f2;
        return c0503ak;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m841a(float f) {
        C0502aj c0502aj = new C0502aj();
        c0502aj.nowType = AbstractCameraUpdateMessage.Type.newCameraPosition;
        c0502aj.zoom = f;
        return c0502aj;
    }

    /* JADX INFO: renamed from: b */
    public static AbstractCameraUpdateMessage m852b(float f) {
        return m843a(f, (Point) null);
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m843a(float f, Point point) {
        C0504al c0504al = new C0504al();
        c0504al.nowType = AbstractCameraUpdateMessage.Type.zoomBy;
        c0504al.amount = f;
        c0504al.focus = point;
        return c0504al;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m845a(CameraPosition cameraPosition) {
        C0502aj c0502aj = new C0502aj();
        c0502aj.nowType = AbstractCameraUpdateMessage.Type.newCameraPosition;
        if (cameraPosition != null && cameraPosition.target != null) {
            DPoint dPointLatLongToPixelsDouble = VirtualEarthProjection.latLongToPixelsDouble(cameraPosition.target.latitude, cameraPosition.target.longitude, 20);
            c0502aj.geoPoint = new DPoint(dPointLatLongToPixelsDouble.f3974x, dPointLatLongToPixelsDouble.f3975y);
            c0502aj.zoom = cameraPosition.zoom;
            c0502aj.bearing = cameraPosition.bearing;
            c0502aj.tilt = cameraPosition.tilt;
            c0502aj.cameraPosition = cameraPosition;
        }
        return c0502aj;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m844a(Point point) {
        C0502aj c0502aj = new C0502aj();
        c0502aj.nowType = AbstractCameraUpdateMessage.Type.newCameraPosition;
        c0502aj.geoPoint = new DPoint(point.x, point.y);
        return c0502aj;
    }

    /* JADX INFO: renamed from: c */
    public static AbstractCameraUpdateMessage m855c(float f) {
        C0502aj c0502aj = new C0502aj();
        c0502aj.nowType = AbstractCameraUpdateMessage.Type.newCameraPosition;
        c0502aj.tilt = f;
        return c0502aj;
    }

    /* JADX INFO: renamed from: d */
    public static AbstractCameraUpdateMessage m856d(float f) {
        C0502aj c0502aj = new C0502aj();
        c0502aj.nowType = AbstractCameraUpdateMessage.Type.newCameraPosition;
        c0502aj.bearing = f;
        return c0502aj;
    }

    /* JADX INFO: renamed from: b */
    public static AbstractCameraUpdateMessage m853b(float f, Point point) {
        C0502aj c0502aj = new C0502aj();
        c0502aj.nowType = AbstractCameraUpdateMessage.Type.newCameraPosition;
        c0502aj.geoPoint = new DPoint(point.x, point.y);
        c0502aj.bearing = f;
        return c0502aj;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m846a(LatLng latLng) {
        return m845a(CameraPosition.builder().target(latLng).zoom(Float.NaN).bearing(Float.NaN).tilt(Float.NaN).build());
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m847a(LatLng latLng, float f) {
        return m845a(CameraPosition.builder().target(latLng).zoom(f).bearing(Float.NaN).tilt(Float.NaN).build());
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m848a(LatLngBounds latLngBounds, int i) {
        C0501ai c0501ai = new C0501ai();
        c0501ai.nowType = AbstractCameraUpdateMessage.Type.newLatLngBounds;
        c0501ai.bounds = latLngBounds;
        c0501ai.paddingLeft = i;
        c0501ai.paddingRight = i;
        c0501ai.paddingTop = i;
        c0501ai.paddingBottom = i;
        return c0501ai;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m849a(LatLngBounds latLngBounds, int i, int i2, int i3) {
        C0501ai c0501ai = new C0501ai();
        c0501ai.nowType = AbstractCameraUpdateMessage.Type.newLatLngBoundsWithSize;
        c0501ai.bounds = latLngBounds;
        c0501ai.paddingLeft = i3;
        c0501ai.paddingRight = i3;
        c0501ai.paddingTop = i3;
        c0501ai.paddingBottom = i3;
        c0501ai.width = i;
        c0501ai.height = i2;
        return c0501ai;
    }

    /* JADX INFO: renamed from: a */
    public static AbstractCameraUpdateMessage m850a(LatLngBounds latLngBounds, int i, int i2, int i3, int i4) {
        C0501ai c0501ai = new C0501ai();
        c0501ai.nowType = AbstractCameraUpdateMessage.Type.newLatLngBounds;
        c0501ai.bounds = latLngBounds;
        c0501ai.paddingLeft = i;
        c0501ai.paddingRight = i2;
        c0501ai.paddingTop = i3;
        c0501ai.paddingBottom = i4;
        return c0501ai;
    }

    /* JADX INFO: renamed from: c */
    public static AbstractCameraUpdateMessage m854c() {
        return new C0502aj();
    }
}
