package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ListView;
import com.amap.api.col.p1093sl.C0607eg;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.interfaces.IGlOverlayLayer;
import com.amap.api.maps.model.BasePointOverlay;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.Marker;
import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.base.amap.api.mapcore.BaseOverlayImp;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.api.mapcore.IGLSurfaceView;
import com.autonavi.base.amap.mapcore.FPoint;
import com.autonavi.base.amap.mapcore.MapConfig;
import com.autonavi.base.p001ae.gmap.GLMapState;
import com.autonavi.base.p001ae.gmap.listener.AMapWidgetListener;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ei */
/* JADX INFO: compiled from: MapOverlayViewGroup.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0609ei extends ViewGroup implements InterfaceC0610ej {

    /* JADX INFO: renamed from: a */
    C0611ek f807a;

    /* JADX INFO: renamed from: b */
    C0515aw f808b;

    /* JADX INFO: renamed from: c */
    private IAMapDelegate f809c;

    /* JADX INFO: renamed from: d */
    private IGlOverlayLayer f810d;

    /* JADX INFO: renamed from: e */
    private Context f811e;

    /* JADX INFO: renamed from: f */
    private C0613em f812f;

    /* JADX INFO: renamed from: g */
    private C0608eh f813g;

    /* JADX INFO: renamed from: h */
    private C0606ef f814h;

    /* JADX INFO: renamed from: i */
    private C0612el f815i;

    /* JADX INFO: renamed from: j */
    private C0605ee f816j;

    /* JADX INFO: renamed from: k */
    private C0607eg f817k;

    /* JADX INFO: renamed from: l */
    private C0614en f818l;

    /* JADX INFO: renamed from: m */
    private View f819m;

    /* JADX INFO: renamed from: n */
    private BasePointOverlay f820n;

    /* JADX INFO: renamed from: o */
    private Drawable f821o;

    /* JADX INFO: renamed from: p */
    private boolean f822p;

    /* JADX INFO: renamed from: q */
    private View f823q;

    /* JADX INFO: renamed from: r */
    private boolean f824r;

    /* JADX INFO: renamed from: s */
    private boolean f825s;

    /* JADX INFO: renamed from: t */
    private boolean f826t;

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: d */
    public final C0605ee mo1698d() {
        return this.f816j;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: e */
    public final C0607eg mo1701e() {
        return this.f817k;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: f */
    public final C0613em mo1703f() {
        return this.f812f;
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final boolean isInfoWindowShown() {
        return false;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: j */
    public final View mo1711j() {
        return this;
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final void setInfoWindowAdapterManager(C0515aw c0515aw) {
        this.f808b = c0515aw;
    }

    /* JADX INFO: renamed from: f */
    static /* synthetic */ View m1678f(C0609ei c0609ei) {
        c0609ei.f819m = null;
        return null;
    }

    public C0609ei(Context context, IAMapDelegate iAMapDelegate, IGlOverlayLayer iGlOverlayLayer) {
        super(context);
        this.f821o = null;
        int i = 1;
        this.f822p = true;
        this.f825s = true;
        this.f826t = true;
        try {
            this.f810d = iGlOverlayLayer;
            this.f809c = iAMapDelegate;
            this.f811e = context;
            this.f807a = new C0611ek();
            this.f816j = new C0605ee(context);
            ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -1);
            if (this.f809c.getGLMapView() != null) {
                addView(this.f809c.getGLMapView(), 0, layoutParams);
            } else {
                i = 0;
            }
            addView(this.f816j, i, layoutParams);
            if (this.f825s) {
                return;
            }
            m1668a(context);
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1668a(Context context) {
        C0613em c0613em = new C0613em(context);
        this.f812f = c0613em;
        c0613em.m1740c(this.f826t);
        this.f815i = new C0612el(context, this.f809c);
        this.f817k = new C0607eg(context);
        this.f818l = new C0614en(context, this.f809c);
        this.f813g = new C0608eh(context, this.f809c);
        this.f814h = new C0606ef(context, this.f809c);
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -1);
        addView(this.f812f, layoutParams);
        addView(this.f815i, layoutParams);
        addView(this.f817k, new ViewGroup.LayoutParams(-2, -2));
        addView(this.f818l, new a(new FPoint(0.0f, 0.0f), 83));
        addView(this.f813g, new a(FPoint.obtain(0.0f, 0.0f), 83));
        addView(this.f814h, new a(FPoint.obtain(0.0f, 0.0f), 51));
        this.f814h.setVisibility(8);
        this.f809c.setMapWidgetListener(new AMapWidgetListener() { // from class: com.amap.api.col.3sl.ei.1
            @Override // com.autonavi.base.p001ae.gmap.listener.AMapWidgetListener
            public final void setFrontViewVisibility(boolean z) {
            }

            @Override // com.autonavi.base.p001ae.gmap.listener.AMapWidgetListener
            public final void invalidateScaleView() {
                if (C0609ei.this.f815i == null) {
                    return;
                }
                C0609ei.this.f815i.post(new Runnable() { // from class: com.amap.api.col.3sl.ei.1.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        C0609ei.this.f815i.m1722b();
                    }
                });
            }

            @Override // com.autonavi.base.p001ae.gmap.listener.AMapWidgetListener
            public final void invalidateCompassView() {
                if (C0609ei.this.f814h == null) {
                    return;
                }
                C0609ei.this.f814h.post(new Runnable() { // from class: com.amap.api.col.3sl.ei.1.2
                    @Override // java.lang.Runnable
                    public final void run() {
                        C0609ei.this.f814h.m1629b();
                    }
                });
            }

            @Override // com.autonavi.base.p001ae.gmap.listener.AMapWidgetListener
            public final void invalidateZoomController(final float f) {
                if (C0609ei.this.f818l == null) {
                    return;
                }
                C0609ei.this.f818l.post(new Runnable() { // from class: com.amap.api.col.3sl.ei.1.3
                    @Override // java.lang.Runnable
                    public final void run() {
                        C0609ei.this.f818l.m1752a(f);
                    }
                });
            }
        });
        try {
            if (this.f809c.getUiSettings().isMyLocationButtonEnabled()) {
                return;
            }
            this.f813g.setVisibility(8);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImpGLSurfaceView", "locationView gone");
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1686a(Boolean bool) {
        C0607eg c0607eg = this.f817k;
        if (c0607eg == null) {
            this.f807a.m1713a(this, bool);
        } else if (c0607eg != null && bool.booleanValue() && this.f809c.canShowIndoorSwitch()) {
            this.f817k.m1657a(true);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: b */
    public final void mo1692b(Boolean bool) {
        C0614en c0614en = this.f818l;
        if (c0614en == null) {
            this.f807a.m1713a(this, bool);
        } else {
            c0614en.m1754a(bool.booleanValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: c */
    public final void mo1696c(Boolean bool) {
        if (this.f813g == null) {
            this.f807a.m1713a(this, bool);
        } else if (bool.booleanValue()) {
            this.f813g.setVisibility(0);
        } else {
            this.f813g.setVisibility(8);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: d */
    public final void mo1699d(Boolean bool) {
        C0606ef c0606ef = this.f814h;
        if (c0606ef == null) {
            this.f807a.m1713a(this, bool);
        } else {
            c0606ef.m1628a(bool.booleanValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: e */
    public final void mo1702e(Boolean bool) {
        C0612el c0612el = this.f815i;
        if (c0612el == null) {
            this.f807a.m1713a(this, bool);
        } else {
            c0612el.m1721a(bool.booleanValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: f */
    public final void mo1704f(Boolean bool) {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, bool);
        } else {
            c0613em.setVisibility(bool.booleanValue() ? 0 : 8);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1690a(String str, Boolean bool, Integer num) {
        if (this.f812f == null) {
            this.f807a.m1713a(this, str, bool, num);
            return;
        }
        if (num.intValue() == 2) {
            this.f812f.m1737b(bool.booleanValue());
        } else {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            this.f812f.m1733a(str, num.intValue());
            this.f812f.m1742d(bool.booleanValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1687a(Float f) {
        C0614en c0614en = this.f818l;
        if (c0614en == null) {
            this.f807a.m1713a(this, f);
        } else if (c0614en != null) {
            c0614en.m1752a(f.floatValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1688a(Integer num) {
        C0614en c0614en = this.f818l;
        if (c0614en == null) {
            this.f807a.m1713a(this, num);
        } else if (c0614en != null) {
            c0614en.m1753a(num.intValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: b */
    public final void mo1693b(Integer num) {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, num);
        } else if (c0613em != null) {
            c0613em.m1731a(num.intValue());
            this.f812f.postInvalidate();
            m1679k();
        }
    }

    /* JADX INFO: renamed from: k */
    private void m1679k() {
        C0612el c0612el = this.f815i;
        if (c0612el == null) {
            this.f807a.m1713a(this, new Object[0]);
        } else {
            if (c0612el == null || c0612el.getVisibility() != 0) {
                return;
            }
            this.f815i.postInvalidate();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: c */
    public final void mo1697c(Integer num) {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, num);
        } else if (c0613em != null) {
            c0613em.m1736b(num.intValue());
            m1679k();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: d */
    public final void mo1700d(Integer num) {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, num);
        } else if (c0613em != null) {
            c0613em.m1739c(num.intValue());
            m1679k();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final float mo1681a(int i) {
        if (this.f812f == null) {
            return 0.0f;
        }
        m1679k();
        return this.f812f.m1741d(i);
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1689a(Integer num, Float f) {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, num, f);
        } else if (c0613em != null) {
            c0613em.m1732a(num.intValue(), f.floatValue());
            m1679k();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final Point mo1682a() {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            return null;
        }
        return c0613em.m1735b();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: g */
    public final void mo1706g(Boolean bool) {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, bool);
            return;
        }
        if (c0613em != null && bool.booleanValue()) {
            this.f812f.m1734a(true);
            return;
        }
        C0613em c0613em2 = this.f812f;
        if (c0613em2 != null) {
            c0613em2.m1734a(false);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: b */
    public final boolean mo1694b() {
        C0613em c0613em = this.f812f;
        if (c0613em != null) {
            return c0613em.m1743d();
        }
        return false;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: c */
    public final void mo1695c() {
        C0613em c0613em = this.f812f;
        if (c0613em == null) {
            this.f807a.m1713a(this, new Object[0]);
        } else if (c0613em != null) {
            c0613em.m1738c();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1685a(CameraPosition cameraPosition) {
        if (this.f812f == null) {
            this.f807a.m1713a(this, cameraPosition);
            return;
        }
        if (this.f809c.getUiSettings().isLogoEnable()) {
            if (MapsInitializer.isLoadWorldGridMap() && cameraPosition.zoom >= 6.0f && !C0591dr.m1473a(cameraPosition.target.latitude, cameraPosition.target.longitude)) {
                this.f812f.setVisibility(8);
            } else if (this.f809c.getMaskLayerType() == -1) {
                this.f812f.setVisibility(0);
            }
        }
    }

    /* JADX INFO: renamed from: l */
    private void m1680l() {
        C0614en c0614en = this.f818l;
        if (c0614en != null) {
            c0614en.m1751a();
        }
        C0612el c0612el = this.f815i;
        if (c0612el != null) {
            c0612el.m1720a();
        }
        C0613em c0613em = this.f812f;
        if (c0613em != null) {
            c0613em.m1730a();
        }
        C0608eh c0608eh = this.f813g;
        if (c0608eh != null) {
            c0608eh.m1664a();
        }
        C0606ef c0606ef = this.f814h;
        if (c0606ef != null) {
            c0606ef.m1627a();
        }
        C0607eg c0607eg = this.f817k;
        if (c0607eg != null) {
            c0607eg.m1654a();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1691a(boolean z) {
        C0613em c0613em = this.f812f;
        if (c0613em != null) {
            c0613em.m1740c(z);
        }
        this.f826t = z;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ei$a */
    /* JADX INFO: compiled from: MapOverlayViewGroup.java */
    public static class a extends ViewGroup.LayoutParams {

        /* JADX INFO: renamed from: a */
        public FPoint f833a;

        /* JADX INFO: renamed from: b */
        public boolean f834b;

        /* JADX INFO: renamed from: c */
        public int f835c;

        /* JADX INFO: renamed from: d */
        public int f836d;

        /* JADX INFO: renamed from: e */
        public int f837e;

        public a(FPoint fPoint, int i) {
            this(-2, -2, fPoint.x, fPoint.y, 0, 0, i);
        }

        public a(int i, int i2, float f, float f2, int i3, int i4, int i5) {
            super(i, i2);
            FPoint fPoint = new FPoint();
            this.f833a = fPoint;
            this.f834b = false;
            this.f835c = 0;
            this.f836d = 0;
            this.f837e = 51;
            fPoint.x = f;
            this.f833a.y = f2;
            this.f835c = i3;
            this.f836d = i4;
            this.f837e = i5;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z, int i, int i2, int i3, int i4) {
        try {
            int childCount = getChildCount();
            for (int i5 = 0; i5 < childCount; i5++) {
                View childAt = getChildAt(i5);
                if (childAt != null) {
                    if (childAt.getLayoutParams() instanceof a) {
                        m1673a(childAt, (a) childAt.getLayoutParams());
                    } else {
                        m1672a(childAt, childAt.getLayoutParams());
                    }
                }
            }
            C0613em c0613em = this.f812f;
            if (c0613em != null) {
                c0613em.m1738c();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1672a(View view, ViewGroup.LayoutParams layoutParams) {
        int[] iArr = new int[2];
        m1671a(view, layoutParams.width, layoutParams.height, iArr);
        if (view instanceof C0607eg) {
            m1670a(view, iArr[0], iArr[1], 20, (this.f809c.getWaterMarkerPositon().y - 80) - iArr[1], 51);
        } else {
            m1670a(view, iArr[0], iArr[1], 0, 0, 51);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1673a(View view, a aVar) {
        int[] iArr = new int[2];
        m1671a(view, aVar.width, aVar.height, iArr);
        if (view instanceof C0614en) {
            m1670a(view, iArr[0], iArr[1], getWidth() - iArr[0], getHeight(), aVar.f837e);
            return;
        }
        if (view instanceof C0608eh) {
            m1670a(view, iArr[0], iArr[1], getWidth() - iArr[0], iArr[1], aVar.f837e);
            return;
        }
        if (view instanceof C0606ef) {
            m1670a(view, iArr[0], iArr[1], 0, 0, aVar.f837e);
            return;
        }
        if (aVar.f833a != null) {
            IPoint iPointObtain = IPoint.obtain();
            MapConfig mapConfig = this.f809c.getMapConfig();
            GLMapState mapProjection = this.f809c.getMapProjection();
            if (mapConfig != null && mapProjection != null) {
                iPointObtain.x = (int) aVar.f833a.x;
                iPointObtain.y = (int) aVar.f833a.y;
            }
            iPointObtain.x += aVar.f835c;
            iPointObtain.y += aVar.f836d;
            m1670a(view, iArr[0], iArr[1], iPointObtain.x, iPointObtain.y, aVar.f837e);
            iPointObtain.recycle();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final void showInfoWindow(BasePointOverlay basePointOverlay) {
        if (basePointOverlay == null) {
            return;
        }
        try {
            C0515aw c0515aw = this.f808b;
            if (!(c0515aw != null && c0515aw.m933a() && basePointOverlay.getTitle() == null && basePointOverlay.getSnippet() == null) && basePointOverlay.isInfoWindowEnable()) {
                BasePointOverlay basePointOverlay2 = this.f820n;
                if (basePointOverlay2 != null && !basePointOverlay2.getId().equals(basePointOverlay.getId())) {
                    hideInfoWindow();
                }
                if (this.f808b != null) {
                    this.f820n = basePointOverlay;
                    this.f824r = true;
                    this.f810d.getNativeProperties(basePointOverlay.getId(), "setInfoWindowShown", new Object[]{Boolean.TRUE});
                }
            }
        } catch (Throwable unused) {
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final void showInfoWindow(BaseOverlayImp baseOverlayImp) {
        if (baseOverlayImp == null) {
            return;
        }
        try {
            C0515aw c0515aw = this.f808b;
            if (!(c0515aw != null && c0515aw.m933a() && baseOverlayImp.getTitle() == null && baseOverlayImp.getSnippet() == null) && baseOverlayImp.isInfoWindowEnable()) {
                BasePointOverlay basePointOverlay = this.f820n;
                if (basePointOverlay != null && !basePointOverlay.getId().equals(baseOverlayImp.getId())) {
                    hideInfoWindow();
                }
                if (this.f808b != null) {
                    baseOverlayImp.setInfoWindowShown(true);
                    this.f824r = true;
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private View m1666a(BasePointOverlay basePointOverlay) throws RemoteException {
        View viewM925a;
        View viewM925a2;
        View viewM925a3 = null;
        if (basePointOverlay instanceof Marker) {
            try {
                if (this.f821o == null) {
                    this.f821o = C0587dn.m1444a(this.f811e, "infowindow_bg.9.png");
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "MapOverlayViewGroup", "showInfoWindow decodeDrawableFromAsset");
                th.printStackTrace();
            }
            try {
                if (this.f824r) {
                    viewM925a = this.f808b.m925a(basePointOverlay);
                    if (viewM925a == null) {
                        try {
                            viewM925a = this.f808b.m934b(basePointOverlay);
                        } catch (Throwable th2) {
                            th = th2;
                            viewM925a3 = viewM925a;
                            C0759jx.m2895c(th, "MapOverlayViewGroup", "getInfoWindow or getInfoContents");
                            th.printStackTrace();
                        }
                    }
                    this.f823q = viewM925a;
                    this.f824r = false;
                } else {
                    viewM925a = this.f823q;
                }
                if (viewM925a != null) {
                    viewM925a3 = viewM925a;
                } else {
                    if (!this.f808b.m933a()) {
                        return null;
                    }
                    viewM925a3 = this.f808b.m925a(basePointOverlay);
                }
                if (viewM925a3 != null && viewM925a3.getBackground() == null) {
                    viewM925a3.setBackground(this.f821o);
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } else {
            try {
                if (this.f821o == null) {
                    this.f821o = C0587dn.m1444a(this.f811e, "infowindow_bg.9.png");
                }
            } catch (Throwable th4) {
                C0759jx.m2895c(th4, "MapOverlayViewGroup", "showInfoWindow decodeDrawableFromAsset");
                th4.printStackTrace();
            }
            try {
                if (this.f824r) {
                    viewM925a2 = this.f808b.m925a(basePointOverlay);
                    if (viewM925a2 == null) {
                        try {
                            viewM925a2 = this.f808b.m934b(basePointOverlay);
                        } catch (Throwable th5) {
                            th = th5;
                            viewM925a3 = viewM925a2;
                            C0759jx.m2895c(th, "MapOverlayViewGroup", "getInfoWindow or getInfoContents");
                            th.printStackTrace();
                            return viewM925a3;
                        }
                    }
                    this.f823q = viewM925a2;
                    this.f824r = false;
                } else {
                    viewM925a2 = this.f823q;
                }
                if (viewM925a2 != null) {
                    viewM925a3 = viewM925a2;
                } else {
                    if (!this.f808b.m933a()) {
                        return null;
                    }
                    viewM925a3 = this.f808b.m925a(basePointOverlay);
                }
                if (viewM925a3.getBackground() == null) {
                    viewM925a3.setBackground(this.f821o);
                }
                return viewM925a3;
            } catch (Throwable th6) {
                th = th6;
            }
        }
        return viewM925a3;
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final void redrawInfoWindow() {
        try {
            BasePointOverlay basePointOverlay = this.f820n;
            if (basePointOverlay == null || !this.f810d.checkInBounds(basePointOverlay.getId())) {
                View view = this.f819m;
                if (view == null || view.getVisibility() != 0) {
                    return;
                }
                this.f819m.setVisibility(8);
                return;
            }
            if (this.f822p) {
                FPoint fPointObtain = FPoint.obtain();
                this.f810d.getMarkerInfoWindowOffset(this.f820n.getId(), fPointObtain);
                int i = (int) fPointObtain.x;
                int i2 = (int) (fPointObtain.y + 2.0f);
                fPointObtain.recycle();
                View viewM1666a = m1666a(this.f820n);
                if (viewM1666a == null) {
                    View view2 = this.f819m;
                    if (view2 == null || view2.getVisibility() != 0) {
                        return;
                    }
                    hideInfoWindow();
                    return;
                }
                FPoint fPointObtain2 = FPoint.obtain();
                this.f810d.getOverlayScreenPos(this.f820n.getId(), fPointObtain2);
                m1669a(viewM1666a, (int) fPointObtain2.x, (int) fPointObtain2.y, i, i2);
                View view3 = this.f819m;
                if (view3 != null) {
                    a aVar = (a) view3.getLayoutParams();
                    if (aVar != null) {
                        aVar.f833a = FPoint.obtain(fPointObtain2.x, fPointObtain2.y);
                        aVar.f835c = i;
                        aVar.f836d = i2;
                    }
                    onLayout(false, 0, 0, 0, 0);
                    if (this.f808b.m933a()) {
                        this.f808b.m932a(this.f820n.getTitle(), this.f820n.getSnippet());
                    }
                    if (this.f819m.getVisibility() == 8) {
                        this.f819m.setVisibility(0);
                    }
                }
                fPointObtain2.recycle();
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "MapOverlayViewGroup", "redrawInfoWindow");
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1669a(View view, int i, int i2, int i3, int i4) throws RemoteException {
        int i5;
        int i6;
        if (view == null) {
            return;
        }
        View view2 = this.f819m;
        if (view2 != null) {
            if (view == view2) {
                return;
            }
            view2.clearFocus();
            removeView(this.f819m);
        }
        this.f819m = view;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        this.f819m.setDrawingCacheEnabled(true);
        this.f819m.setDrawingCacheQuality(0);
        if (layoutParams != null) {
            int i7 = layoutParams.width;
            i6 = layoutParams.height;
            i5 = i7;
        } else {
            i5 = -2;
            i6 = -2;
        }
        addView(this.f819m, new a(i5, i6, i, i2, i3, i4, 81));
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final void hideInfoWindow() {
        try {
            IAMapDelegate iAMapDelegate = this.f809c;
            if (iAMapDelegate == null || iAMapDelegate.getMainHandler() == null) {
                return;
            }
            this.f809c.getMainHandler().post(new Runnable() { // from class: com.amap.api.col.3sl.ei.2
                @Override // java.lang.Runnable
                public final void run() {
                    if (C0609ei.this.f819m != null) {
                        C0609ei.this.f819m.clearFocus();
                        C0609ei c0609ei = C0609ei.this;
                        c0609ei.removeView(c0609ei.f819m);
                        C0598dy.m1539a(C0609ei.this.f819m.getBackground());
                        C0598dy.m1539a(C0609ei.this.f821o);
                        C0609ei.m1678f(C0609ei.this);
                    }
                }
            });
            BasePointOverlay basePointOverlay = this.f820n;
            if (basePointOverlay != null) {
                this.f810d.getNativeProperties(basePointOverlay.getId(), "setInfoWindowShown", new Object[]{Boolean.FALSE});
            }
            this.f820n = null;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1671a(View view, int i, int i2, int[] iArr) {
        View view2;
        if ((view instanceof ListView) && (view2 = (View) view.getParent()) != null) {
            iArr[0] = view2.getWidth();
            iArr[1] = view2.getHeight();
        }
        if (i <= 0 || i2 <= 0) {
            view.measure(0, 0);
        }
        if (i == -2) {
            iArr[0] = view.getMeasuredWidth();
        } else if (i == -1) {
            iArr[0] = getMeasuredWidth();
        } else {
            iArr[0] = i;
        }
        if (i2 == -2) {
            iArr[1] = view.getMeasuredHeight();
        } else if (i2 == -1) {
            iArr[1] = getMeasuredHeight();
        } else {
            iArr[1] = i2;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1670a(View view, int i, int i2, int i3, int i4, int i5) {
        int i6;
        int i7 = i5 & 7;
        int i8 = i5 & 112;
        if (i7 == 5) {
            i3 -= i;
        } else if (i7 == 1) {
            i3 -= i / 2;
        }
        if (i8 == 80) {
            i4 -= i2;
        } else {
            if (i8 == 17) {
                i6 = i2 / 2;
            } else if (i8 == 16) {
                i4 /= 2;
                i6 = i2 / 2;
            }
            i4 -= i6;
        }
        view.layout(i3, i4, i3 + i, i4 + i2);
        if (view instanceof IGLSurfaceView) {
            this.f809c.changeSize(i, i2);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: g */
    public final void mo1705g() {
        hideInfoWindow();
        C0598dy.m1539a(this.f821o);
        m1680l();
        removeAllViews();
        this.f823q = null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction
    public final boolean onInfoWindowTap(MotionEvent motionEvent) {
        return (this.f819m == null || this.f820n == null || !C0598dy.m1546a(new Rect(this.f819m.getLeft(), this.f819m.getTop(), this.f819m.getRight(), this.f819m.getBottom()), (int) motionEvent.getX(), (int) motionEvent.getY())) ? false : true;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1683a(Canvas canvas) {
        Bitmap drawingCache;
        View view = this.f819m;
        if (view == null || this.f820n == null || (drawingCache = view.getDrawingCache(true)) == null) {
            return;
        }
        canvas.drawBitmap(drawingCache, this.f819m.getLeft(), this.f819m.getTop(), new Paint());
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: a */
    public final void mo1684a(C0607eg.a aVar) {
        C0607eg c0607eg = this.f817k;
        if (c0607eg == null) {
            this.f807a.m1713a(this, aVar);
        } else {
            c0607eg.m1655a(aVar);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: h */
    public final void mo1707h() {
        C0606ef c0606ef = this.f814h;
        if (c0606ef == null) {
            this.f807a.m1713a(this, new Object[0]);
        } else {
            c0606ef.m1629b();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: h */
    public final void mo1708h(Boolean bool) {
        C0608eh c0608eh = this.f813g;
        if (c0608eh == null) {
            this.f807a.m1713a(this, bool);
        } else {
            c0608eh.m1665a(bool.booleanValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: i */
    public final void mo1710i(Boolean bool) {
        C0607eg c0607eg = this.f817k;
        if (c0607eg == null) {
            this.f807a.m1713a(this, bool);
        } else {
            c0607eg.m1657a(bool.booleanValue());
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0610ej
    /* JADX INFO: renamed from: i */
    public final void mo1709i() {
        Context context;
        if (!this.f825s || (context = this.f811e) == null) {
            return;
        }
        m1668a(context);
        C0611ek c0611ek = this.f807a;
        if (c0611ek != null) {
            c0611ek.m1712a();
        }
    }
}
