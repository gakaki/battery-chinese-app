package com.amap.api.col.p1093sl;

import android.animation.Animator;
import android.animation.TypeEvaluator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.location.Location;
import android.os.RemoteException;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.Circle;
import com.amap.api.maps.model.CircleOptions;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.MyLocationStyle;
import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.p001ae.gmap.GLMapState;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cm */
/* JADX INFO: compiled from: MyLocationOverlay.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0559cm {

    /* JADX INFO: renamed from: b */
    ValueAnimator f495b;

    /* JADX INFO: renamed from: e */
    private IAMapDelegate f498e;

    /* JADX INFO: renamed from: f */
    private Marker f499f;

    /* JADX INFO: renamed from: g */
    private Circle f500g;

    /* JADX INFO: renamed from: i */
    private LatLng f502i;

    /* JADX INFO: renamed from: j */
    private double f503j;

    /* JADX INFO: renamed from: k */
    private Context f504k;

    /* JADX INFO: renamed from: l */
    private C0498af f505l;

    /* JADX INFO: renamed from: h */
    private MyLocationStyle f501h = new MyLocationStyle();

    /* JADX INFO: renamed from: m */
    private int f506m = 4;

    /* JADX INFO: renamed from: n */
    private boolean f507n = false;

    /* JADX INFO: renamed from: o */
    private boolean f508o = false;

    /* JADX INFO: renamed from: p */
    private boolean f509p = false;

    /* JADX INFO: renamed from: q */
    private boolean f510q = false;

    /* JADX INFO: renamed from: r */
    private boolean f511r = false;

    /* JADX INFO: renamed from: s */
    private boolean f512s = false;

    /* JADX INFO: renamed from: a */
    a f494a = null;

    /* JADX INFO: renamed from: c */
    Animator.AnimatorListener f496c = new Animator.AnimatorListener() { // from class: com.amap.api.col.3sl.cm.1
        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationCancel(Animator animator) {
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationRepeat(Animator animator) {
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationStart(Animator animator) {
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            C0559cm.this.m1243k();
        }
    };

    /* JADX INFO: renamed from: d */
    ValueAnimator.AnimatorUpdateListener f497d = new ValueAnimator.AnimatorUpdateListener() { // from class: com.amap.api.col.3sl.cm.2
        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public final void onAnimationUpdate(ValueAnimator valueAnimator) {
            try {
                if (C0559cm.this.f500g != null) {
                    LatLng latLng = (LatLng) valueAnimator.getAnimatedValue();
                    C0559cm.this.f500g.setCenter(latLng);
                    C0559cm.this.f499f.setPosition(latLng);
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    };

    /* JADX INFO: renamed from: a */
    public final MyLocationStyle m1247a() {
        return this.f501h;
    }

    /* JADX INFO: renamed from: f */
    public final void m1255f() {
        this.f500g = null;
        this.f499f = null;
    }

    public C0559cm(IAMapDelegate iAMapDelegate, Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f504k = applicationContext;
        this.f498e = iAMapDelegate;
        this.f505l = new C0498af(applicationContext, iAMapDelegate);
        m1231a(4, true);
    }

    /* JADX INFO: renamed from: a */
    public final void m1250a(MyLocationStyle myLocationStyle) {
        try {
            this.f501h = myLocationStyle;
            m1234a(myLocationStyle.isMyLocationShowing());
            if (!this.f501h.isMyLocationShowing()) {
                this.f505l.m828a(false);
                this.f506m = this.f501h.getMyLocationType();
                return;
            }
            m1244l();
            Marker marker = this.f499f;
            if (marker == null && this.f500g == null) {
                return;
            }
            this.f505l.m827a(marker);
            m1230a(this.f501h.getMyLocationType());
        } catch (Throwable th) {
            C0759jx.m2895c(th, "MyLocationOverlay", "setMyLocationStyle");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1230a(int i) {
        m1231a(i, false);
    }

    /* JADX INFO: renamed from: a */
    private void m1231a(int i, boolean z) {
        this.f506m = i;
        this.f507n = false;
        this.f509p = false;
        this.f508o = false;
        this.f511r = false;
        this.f512s = false;
        if (i == 1) {
            this.f508o = true;
            this.f509p = true;
            this.f510q = true;
        } else if (i != 2) {
            if (i == 3) {
                this.f508o = true;
            } else if (i == 4) {
                this.f508o = true;
                this.f511r = true;
                this.f510q = false;
            } else if (i == 5) {
                this.f511r = true;
                this.f510q = false;
            } else if (i == 7) {
            }
            this.f512s = true;
        } else {
            this.f508o = true;
            this.f510q = true;
        }
        if (this.f511r || this.f512s) {
            if (this.f512s) {
                this.f505l.m828a(true);
                if (!z) {
                    try {
                        this.f498e.moveCamera(C0505am.m841a(17.0f));
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                m1236b(45.0f);
            } else {
                this.f505l.m828a(false);
            }
            this.f505l.m826a();
            Marker marker = this.f499f;
            if (marker != null) {
                marker.setFlat(true);
                return;
            }
            return;
        }
        Marker marker2 = this.f499f;
        if (marker2 != null) {
            marker2.setFlat(false);
        }
        m1241i();
        m1240h();
        m1239g();
    }

    /* JADX INFO: renamed from: b */
    public final void m1251b() {
        C0498af c0498af;
        if (this.f506m != 3 || (c0498af = this.f505l) == null) {
            return;
        }
        c0498af.m826a();
    }

    /* JADX INFO: renamed from: g */
    private void m1239g() {
        this.f505l.m829b();
    }

    /* JADX INFO: renamed from: h */
    private void m1240h() {
        m1236b(0.0f);
    }

    /* JADX INFO: renamed from: i */
    private void m1241i() {
        m1242j();
    }

    /* JADX INFO: renamed from: b */
    private void m1236b(float f) {
        IAMapDelegate iAMapDelegate = this.f498e;
        if (iAMapDelegate == null) {
            return;
        }
        try {
            iAMapDelegate.moveCamera(C0505am.m855c(f));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: j */
    private void m1242j() {
        IAMapDelegate iAMapDelegate = this.f498e;
        if (iAMapDelegate == null) {
            return;
        }
        try {
            iAMapDelegate.moveCamera(C0505am.m856d(0.0f));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1249a(Location location) {
        if (location == null) {
            return;
        }
        m1234a(this.f501h.isMyLocationShowing());
        if (this.f501h.isMyLocationShowing()) {
            this.f502i = new LatLng(location.getLatitude(), location.getLongitude());
            this.f503j = location.getAccuracy();
            if (this.f499f == null && this.f500g == null) {
                m1244l();
            }
            Circle circle = this.f500g;
            if (circle != null) {
                try {
                    double d = this.f503j;
                    if (d != -1.0d) {
                        circle.setRadius(d);
                    }
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "MyLocationOverlay", "setCentAndRadius");
                    th.printStackTrace();
                }
            }
            m1238c(location.getBearing());
            if (!this.f502i.equals(this.f499f.getPosition())) {
                m1233a(this.f502i);
            } else {
                m1243k();
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private void m1238c(float f) {
        if (this.f510q) {
            float f2 = f % 360.0f;
            if (f2 > 180.0f) {
                f2 -= 360.0f;
            } else if (f2 < -180.0f) {
                f2 += 360.0f;
            }
            Marker marker = this.f499f;
            if (marker != null) {
                marker.setRotateAngle(-f2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: k */
    public void m1243k() {
        if (this.f502i != null && this.f508o) {
            if (this.f509p && this.f507n) {
                return;
            }
            this.f507n = true;
            try {
                IPoint iPointObtain = IPoint.obtain();
                GLMapState.lonlat2Geo(this.f502i.longitude, this.f502i.latitude, iPointObtain);
                this.f498e.animateCamera(C0505am.m844a(iPointObtain));
            } catch (Throwable th) {
                C0759jx.m2895c(th, "MyLocationOverlay", "moveMapToLocation");
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: l */
    private void m1244l() {
        MyLocationStyle myLocationStyle = this.f501h;
        if (myLocationStyle == null) {
            MyLocationStyle myLocationStyle2 = new MyLocationStyle();
            this.f501h = myLocationStyle2;
            myLocationStyle2.myLocationIcon(BitmapDescriptorFactory.fromAsset("location_map_gps_locked.png"));
        } else if (myLocationStyle.getMyLocationIcon() == null || this.f501h.getMyLocationIcon().getBitmap() == null) {
            this.f501h.myLocationIcon(BitmapDescriptorFactory.fromAsset("location_map_gps_locked.png"));
        }
        m1246n();
    }

    /* JADX INFO: renamed from: c */
    public final void m1252c() throws RemoteException {
        m1245m();
        if (this.f505l != null) {
            m1239g();
            this.f505l = null;
        }
    }

    /* JADX INFO: renamed from: m */
    private void m1245m() {
        Circle circle = this.f500g;
        if (circle != null) {
            try {
                this.f498e.removeGLOverlay(circle.getId());
            } catch (Throwable th) {
                C0759jx.m2895c(th, "MyLocationOverlay", "locationIconRemove");
                th.printStackTrace();
            }
            this.f500g = null;
        }
        Marker marker = this.f499f;
        if (marker != null) {
            marker.remove();
            this.f499f = null;
            this.f505l.m827a((Marker) null);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1234a(boolean z) {
        Circle circle = this.f500g;
        if (circle != null && circle.isVisible() != z) {
            this.f500g.setVisible(z);
        }
        Marker marker = this.f499f;
        if (marker == null || marker.isVisible() == z) {
            return;
        }
        this.f499f.setVisible(z);
    }

    /* JADX INFO: renamed from: n */
    private void m1246n() {
        try {
            if (this.f500g == null) {
                this.f500g = this.f498e.addCircle(new CircleOptions().zIndex(1.0f));
            }
            Circle circle = this.f500g;
            if (circle != null) {
                if (circle.getStrokeWidth() != this.f501h.getStrokeWidth()) {
                    this.f500g.setStrokeWidth(this.f501h.getStrokeWidth());
                }
                if (this.f500g.getFillColor() != this.f501h.getRadiusFillColor()) {
                    this.f500g.setFillColor(this.f501h.getRadiusFillColor());
                }
                if (this.f500g.getStrokeColor() != this.f501h.getStrokeColor()) {
                    this.f500g.setStrokeColor(this.f501h.getStrokeColor());
                }
                LatLng latLng = this.f502i;
                if (latLng != null) {
                    this.f500g.setCenter(latLng);
                }
                this.f500g.setRadius(this.f503j);
                this.f500g.setVisible(true);
            }
            if (this.f499f == null) {
                this.f499f = this.f498e.addMarker(new MarkerOptions().visible(false));
            }
            Marker marker = this.f499f;
            if (marker != null) {
                if (marker.getAnchorU() != this.f501h.getAnchorU() || this.f499f.getAnchorV() != this.f501h.getAnchorV()) {
                    this.f499f.setAnchor(this.f501h.getAnchorU(), this.f501h.getAnchorV());
                }
                if (this.f499f.getIcons() == null || this.f499f.getIcons().size() == 0) {
                    this.f499f.setIcon(this.f501h.getMyLocationIcon());
                } else if (this.f501h.getMyLocationIcon() != null && !this.f499f.getIcons().get(0).equals(this.f501h.getMyLocationIcon())) {
                    this.f499f.setIcon(this.f501h.getMyLocationIcon());
                }
                LatLng latLng2 = this.f502i;
                if (latLng2 != null) {
                    this.f499f.setPosition(latLng2);
                    this.f499f.setVisible(true);
                }
            }
            m1243k();
            this.f505l.m827a(this.f499f);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "MyLocationOverlay", "myLocStyle");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1248a(float f) {
        Marker marker = this.f499f;
        if (marker != null) {
            marker.setRotateAngle(f);
        }
    }

    /* JADX INFO: renamed from: d */
    public final String m1253d() {
        Marker marker = this.f499f;
        if (marker != null) {
            return marker.getId();
        }
        return null;
    }

    /* JADX INFO: renamed from: e */
    public final String m1254e() throws RemoteException {
        Circle circle = this.f500g;
        if (circle != null) {
            return circle.getId();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m1233a(LatLng latLng) {
        LatLng position = this.f499f.getPosition();
        if (position == null) {
            position = new LatLng(0.0d, 0.0d);
        }
        if (this.f494a == null) {
            this.f494a = new a();
        }
        ValueAnimator valueAnimator = this.f495b;
        if (valueAnimator == null) {
            ValueAnimator valueAnimatorOfObject = ValueAnimator.ofObject(new a(), position, latLng);
            this.f495b = valueAnimatorOfObject;
            valueAnimatorOfObject.addListener(this.f496c);
            this.f495b.addUpdateListener(this.f497d);
        } else {
            valueAnimator.setObjectValues(position, latLng);
            this.f495b.setEvaluator(this.f494a);
        }
        if (position.latitude == 0.0d && position.longitude == 0.0d) {
            this.f495b.setDuration(1L);
        } else {
            this.f495b.setDuration(1000L);
        }
        this.f495b.start();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.cm$a */
    /* JADX INFO: compiled from: MyLocationOverlay.java */
    public static class a implements TypeEvaluator {
        @Override // android.animation.TypeEvaluator
        public final Object evaluate(float f, Object obj, Object obj2) {
            LatLng latLng = (LatLng) obj;
            LatLng latLng2 = (LatLng) obj2;
            double d = latLng.latitude;
            double d2 = f;
            double d3 = latLng2.latitude - latLng.latitude;
            Double.isNaN(d2);
            double d4 = d + (d3 * d2);
            double d5 = latLng.longitude;
            double d6 = latLng2.longitude - latLng.longitude;
            Double.isNaN(d2);
            return new LatLng(d4, d5 + (d2 * d6));
        }
    }
}
