package com.amap.api.trace;

import com.amap.api.maps.AMap;
import com.amap.api.maps.CameraUpdateFactory;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.amap.api.maps.model.Polyline;
import com.amap.api.maps.model.PolylineOptions;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TraceOverlay {
    public static final int TRACE_STATUS_FAILURE = 3;
    public static final int TRACE_STATUS_FINISH = 2;
    public static final int TRACE_STATUS_PREPARE = 4;
    public static final int TRACE_STATUS_PROCESSING = 1;

    /* JADX INFO: renamed from: a */
    private Polyline f3962a;

    /* JADX INFO: renamed from: b */
    private PolylineOptions f3963b;

    /* JADX INFO: renamed from: c */
    private AMap f3964c;

    /* JADX INFO: renamed from: d */
    private List<LatLng> f3965d;

    /* JADX INFO: renamed from: e */
    private int f3966e;

    /* JADX INFO: renamed from: f */
    private int f3967f;

    /* JADX INFO: renamed from: g */
    private int f3968g;

    public int getDistance() {
        return this.f3967f;
    }

    public int getTraceStatus() {
        return this.f3966e;
    }

    public int getWaitTime() {
        return this.f3968g;
    }

    public void setDistance(int i) {
        this.f3967f = i;
    }

    public void setTraceStatus(int i) {
        this.f3966e = i;
    }

    public void setWaitTime(int i) {
        this.f3968g = i;
    }

    public TraceOverlay(AMap aMap, List<LatLng> list) {
        this.f3965d = new ArrayList();
        this.f3966e = 4;
        this.f3964c = aMap;
        m4181a();
        this.f3965d = list;
        this.f3963b.addAll(list);
        this.f3962a = aMap.addPolyline(this.f3963b);
    }

    public TraceOverlay(AMap aMap) {
        this.f3965d = new ArrayList();
        this.f3966e = 4;
        this.f3964c = aMap;
        m4181a();
    }

    public void add(List<LatLng> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        this.f3965d.addAll(list);
        m4181a();
        if (this.f3962a == null) {
            this.f3962a = this.f3964c.addPolyline(this.f3963b);
        }
        Polyline polyline = this.f3962a;
        if (polyline != null) {
            polyline.setPoints(this.f3965d);
        }
    }

    public void remove() {
        Polyline polyline = this.f3962a;
        if (polyline != null) {
            polyline.remove();
        }
    }

    public void setProperCamera(List<LatLng> list) {
        LatLngBounds.Builder builder = LatLngBounds.builder();
        if (list == null || list.size() == 0) {
            return;
        }
        Iterator<LatLng> it = list.iterator();
        while (it.hasNext()) {
            builder.include(it.next());
        }
        try {
            this.f3964c.moveCamera(CameraUpdateFactory.newLatLngBounds(builder.build(), 20));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public void zoopToSpan() {
        setProperCamera(this.f3963b.getPoints());
    }

    /* JADX INFO: renamed from: a */
    private PolylineOptions m4181a() {
        if (this.f3963b == null) {
            PolylineOptions polylineOptions = new PolylineOptions();
            this.f3963b = polylineOptions;
            polylineOptions.setCustomTexture(BitmapDescriptorFactory.fromAsset("tracelinetexture.png"));
            this.f3963b.width(40.0f);
        }
        return this.f3963b;
    }
}
