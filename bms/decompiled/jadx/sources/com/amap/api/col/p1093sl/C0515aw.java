package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.amap.api.maps.AMap;
import com.amap.api.maps.InfoWindowParams;
import com.amap.api.maps.model.BaseOverlay;
import com.amap.api.maps.model.BasePointOverlay;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.autonavi.base.amap.api.mapcore.BaseOverlayImp;
import com.autonavi.base.amap.api.mapcore.infowindow.IInfoWindowAction;

/* JADX INFO: renamed from: com.amap.api.col.3sl.aw */
/* JADX INFO: compiled from: InfoWindowDelegate.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0515aw {

    /* JADX INFO: renamed from: c */
    Context f305c;

    /* JADX INFO: renamed from: e */
    private View f307e;

    /* JADX INFO: renamed from: f */
    private TextView f308f;

    /* JADX INFO: renamed from: g */
    private TextView f309g;

    /* JADX INFO: renamed from: i */
    private IInfoWindowAction f311i;

    /* JADX INFO: renamed from: j */
    private IInfoWindowAction f312j;

    /* JADX INFO: renamed from: k */
    private BaseOverlay f313k;

    /* JADX INFO: renamed from: a */
    AMap.InfoWindowAdapter f303a = null;

    /* JADX INFO: renamed from: b */
    AMap.CommonInfoWindowAdapter f304b = null;

    /* JADX INFO: renamed from: d */
    private boolean f306d = true;

    /* JADX INFO: renamed from: h */
    private Drawable f310h = null;

    /* JADX INFO: renamed from: l */
    private AMap.InfoWindowAdapter f314l = new AMap.InfoWindowAdapter() { // from class: com.amap.api.col.3sl.aw.1
        @Override // com.amap.api.maps.AMap.InfoWindowAdapter
        public final View getInfoContents(Marker marker) {
            return null;
        }

        @Override // com.amap.api.maps.AMap.InfoWindowAdapter
        public final View getInfoWindow(Marker marker) {
            try {
                if (C0515aw.this.f310h == null) {
                    C0515aw c0515aw = C0515aw.this;
                    c0515aw.f310h = C0587dn.m1444a(c0515aw.f305c, "infowindow_bg.9.png");
                }
                if (C0515aw.this.f307e == null) {
                    C0515aw.this.f307e = new LinearLayout(C0515aw.this.f305c);
                    C0515aw.this.f307e.setBackground(C0515aw.this.f310h);
                    C0515aw.this.f308f = new TextView(C0515aw.this.f305c);
                    C0515aw.this.f308f.setText(marker.getTitle());
                    C0515aw.this.f308f.setTextColor(-16777216);
                    C0515aw.this.f309g = new TextView(C0515aw.this.f305c);
                    C0515aw.this.f309g.setTextColor(-16777216);
                    C0515aw.this.f309g.setText(marker.getSnippet());
                    ((LinearLayout) C0515aw.this.f307e).setOrientation(1);
                    ((LinearLayout) C0515aw.this.f307e).addView(C0515aw.this.f308f);
                    ((LinearLayout) C0515aw.this.f307e).addView(C0515aw.this.f309g);
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "InfoWindowDelegate", "showInfoWindow decodeDrawableFromAsset");
                th.printStackTrace();
            }
            return C0515aw.this.f307e;
        }
    };

    /* JADX INFO: renamed from: m */
    private AMap.CommonInfoWindowAdapter f315m = new AMap.CommonInfoWindowAdapter() { // from class: com.amap.api.col.3sl.aw.2

        /* JADX INFO: renamed from: b */
        private InfoWindowParams f318b = null;

        @Override // com.amap.api.maps.AMap.CommonInfoWindowAdapter
        public final InfoWindowParams getInfoWindowParams(BasePointOverlay basePointOverlay) {
            try {
                if (this.f318b == null) {
                    this.f318b = new InfoWindowParams();
                    if (C0515aw.this.f310h == null) {
                        C0515aw c0515aw = C0515aw.this;
                        c0515aw.f310h = C0587dn.m1444a(c0515aw.f305c, "infowindow_bg.9.png");
                    }
                    C0515aw.this.f307e = new LinearLayout(C0515aw.this.f305c);
                    C0515aw.this.f307e.setBackground(C0515aw.this.f310h);
                    C0515aw.this.f308f = new TextView(C0515aw.this.f305c);
                    C0515aw.this.f308f.setText("标题");
                    C0515aw.this.f308f.setTextColor(-16777216);
                    C0515aw.this.f309g = new TextView(C0515aw.this.f305c);
                    C0515aw.this.f309g.setTextColor(-16777216);
                    C0515aw.this.f309g.setText("内容");
                    ((LinearLayout) C0515aw.this.f307e).setOrientation(1);
                    ((LinearLayout) C0515aw.this.f307e).addView(C0515aw.this.f308f);
                    ((LinearLayout) C0515aw.this.f307e).addView(C0515aw.this.f309g);
                    this.f318b.setInfoWindowType(2);
                    this.f318b.setInfoWindow(C0515aw.this.f307e);
                }
                return this.f318b;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "InfoWindowDelegate", "showInfoWindow decodeDrawableFromAsset");
                th.printStackTrace();
                return null;
            }
        }
    };

    public C0515aw(Context context) {
        this.f305c = context;
    }

    /* JADX INFO: renamed from: a */
    public final void m931a(IInfoWindowAction iInfoWindowAction) {
        synchronized (this) {
            this.f311i = iInfoWindowAction;
            if (iInfoWindowAction != null) {
                iInfoWindowAction.setInfoWindowAdapterManager(this);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m936b(IInfoWindowAction iInfoWindowAction) {
        synchronized (this) {
            this.f312j = iInfoWindowAction;
            if (iInfoWindowAction != null) {
                iInfoWindowAction.setInfoWindowAdapterManager(this);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized boolean m933a() {
        return this.f306d;
    }

    /* JADX INFO: renamed from: a */
    public final void m932a(String str, String str2) {
        TextView textView = this.f308f;
        if (textView != null) {
            textView.requestLayout();
            this.f308f.setText(str);
        }
        TextView textView2 = this.f309g;
        if (textView2 != null) {
            textView2.requestLayout();
            this.f309g.setText(str2);
        }
        View view = this.f307e;
        if (view != null) {
            view.requestLayout();
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m928a(AMap.InfoWindowAdapter infoWindowAdapter) {
        this.f303a = infoWindowAdapter;
        this.f304b = null;
        if (m921b(infoWindowAdapter)) {
            this.f303a = this.f314l;
            this.f306d = true;
        } else {
            this.f306d = false;
        }
        IInfoWindowAction iInfoWindowAction = this.f312j;
        if (iInfoWindowAction != null) {
            iInfoWindowAction.hideInfoWindow();
        }
        IInfoWindowAction iInfoWindowAction2 = this.f311i;
        if (iInfoWindowAction2 != null) {
            iInfoWindowAction2.hideInfoWindow();
        }
    }

    /* JADX INFO: renamed from: b */
    private static boolean m921b(AMap.InfoWindowAdapter infoWindowAdapter) {
        if (infoWindowAdapter == null) {
            return true;
        }
        Marker marker = new Marker(null, new MarkerOptions(), "check");
        return infoWindowAdapter.getInfoWindow(marker) == null && infoWindowAdapter.getInfoContents(marker) == null;
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m927a(AMap.CommonInfoWindowAdapter commonInfoWindowAdapter) {
        this.f304b = commonInfoWindowAdapter;
        this.f303a = null;
        if (commonInfoWindowAdapter == null) {
            this.f304b = this.f315m;
            this.f306d = true;
        } else {
            this.f306d = false;
        }
        IInfoWindowAction iInfoWindowAction = this.f312j;
        if (iInfoWindowAction != null) {
            iInfoWindowAction.hideInfoWindow();
        }
        IInfoWindowAction iInfoWindowAction2 = this.f311i;
        if (iInfoWindowAction2 != null) {
            iInfoWindowAction2.hideInfoWindow();
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m918a(View view, BasePointOverlay basePointOverlay) {
        if (view == null || basePointOverlay == null || basePointOverlay.getPosition() == null || !C0586dm.m1437c()) {
            return;
        }
        String strM1561b = C0598dy.m1561b(view);
        if (TextUtils.isEmpty(strM1561b)) {
            return;
        }
        C0586dm.m1433a().m1441a(basePointOverlay.getPosition(), strM1561b, "");
    }

    /* JADX INFO: renamed from: a */
    public final View m925a(BasePointOverlay basePointOverlay) {
        InfoWindowParams infoWindowParams;
        AMap.InfoWindowAdapter infoWindowAdapter = this.f303a;
        if (infoWindowAdapter != null) {
            View infoWindow = infoWindowAdapter.getInfoWindow((Marker) basePointOverlay);
            m918a(infoWindow, basePointOverlay);
            return infoWindow;
        }
        AMap.CommonInfoWindowAdapter commonInfoWindowAdapter = this.f304b;
        if (commonInfoWindowAdapter != null && (infoWindowParams = commonInfoWindowAdapter.getInfoWindowParams(basePointOverlay)) != null) {
            View infoWindow2 = infoWindowParams.getInfoWindow();
            m918a(infoWindow2, basePointOverlay);
            return infoWindow2;
        }
        InfoWindowParams infoWindowParams2 = this.f315m.getInfoWindowParams(basePointOverlay);
        if (infoWindowParams2 != null) {
            return infoWindowParams2.getInfoWindow();
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    public final View m934b(BasePointOverlay basePointOverlay) {
        InfoWindowParams infoWindowParams;
        AMap.InfoWindowAdapter infoWindowAdapter = this.f303a;
        if (infoWindowAdapter != null) {
            View infoContents = infoWindowAdapter.getInfoContents((Marker) basePointOverlay);
            m918a(infoContents, basePointOverlay);
            return infoContents;
        }
        AMap.CommonInfoWindowAdapter commonInfoWindowAdapter = this.f304b;
        if (commonInfoWindowAdapter != null && (infoWindowParams = commonInfoWindowAdapter.getInfoWindowParams(basePointOverlay)) != null) {
            View infoContents2 = infoWindowParams.getInfoContents();
            m918a(infoContents2, basePointOverlay);
            return infoContents2;
        }
        InfoWindowParams infoWindowParams2 = this.f315m.getInfoWindowParams(basePointOverlay);
        if (infoWindowParams2 != null) {
            return infoWindowParams2.getInfoContents();
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    public final long m937c(BasePointOverlay basePointOverlay) {
        InfoWindowParams infoWindowParams;
        AMap.InfoWindowAdapter infoWindowAdapter = this.f303a;
        if (infoWindowAdapter != null && (infoWindowAdapter instanceof AMap.ImageInfoWindowAdapter)) {
            return ((AMap.ImageInfoWindowAdapter) infoWindowAdapter).getInfoWindowUpdateTime();
        }
        AMap.CommonInfoWindowAdapter commonInfoWindowAdapter = this.f304b;
        if (commonInfoWindowAdapter == null || (infoWindowParams = commonInfoWindowAdapter.getInfoWindowParams(basePointOverlay)) == null) {
            return 0L;
        }
        return infoWindowParams.getInfoWindowUpdateTime();
    }

    /* JADX INFO: renamed from: b */
    public final void m935b() {
        IInfoWindowAction iInfoWindowActionM924d = m924d();
        if (iInfoWindowActionM924d != null) {
            iInfoWindowActionM924d.redrawInfoWindow();
        }
    }

    /* JADX INFO: renamed from: d */
    private synchronized IInfoWindowAction m924d() {
        AMap.InfoWindowAdapter infoWindowAdapter = this.f303a;
        if (infoWindowAdapter != null) {
            if (infoWindowAdapter instanceof AMap.ImageInfoWindowAdapter) {
                return this.f312j;
            }
            if (infoWindowAdapter instanceof AMap.MultiPositionInfoWindowAdapter) {
                return this.f312j;
            }
        }
        AMap.CommonInfoWindowAdapter commonInfoWindowAdapter = this.f304b;
        if (commonInfoWindowAdapter == null || commonInfoWindowAdapter.getInfoWindowParams(null).getInfoWindowType() != 1) {
            return this.f311i;
        }
        return this.f312j;
    }

    /* JADX INFO: renamed from: a */
    public final BaseOverlay m926a(MotionEvent motionEvent) {
        IInfoWindowAction iInfoWindowActionM924d = m924d();
        if (iInfoWindowActionM924d == null || !iInfoWindowActionM924d.onInfoWindowTap(motionEvent)) {
            return null;
        }
        return this.f313k;
    }

    /* JADX INFO: renamed from: c */
    public final void m938c() {
        IInfoWindowAction iInfoWindowActionM924d = m924d();
        if (iInfoWindowActionM924d != null) {
            iInfoWindowActionM924d.hideInfoWindow();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m930a(BaseOverlayImp baseOverlayImp) throws RemoteException {
        IInfoWindowAction iInfoWindowActionM924d = m924d();
        if (iInfoWindowActionM924d != null) {
            iInfoWindowActionM924d.showInfoWindow(baseOverlayImp);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m929a(BaseOverlay baseOverlay) throws RemoteException {
        IInfoWindowAction iInfoWindowActionM924d = m924d();
        if (iInfoWindowActionM924d == null || !(baseOverlay instanceof BasePointOverlay)) {
            return;
        }
        iInfoWindowActionM924d.showInfoWindow((BasePointOverlay) baseOverlay);
        this.f313k = baseOverlay;
    }
}
