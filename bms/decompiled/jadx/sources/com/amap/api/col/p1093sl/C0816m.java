package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.location.Location;
import android.opengl.EGL14;
import android.opengl.EGLContext;
import android.opengl.GLES20;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.Pair;
import android.util.Size;
import android.view.Display;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.amap.api.col.p1093sl.C0568cv;
import com.amap.api.col.p1093sl.C0607eg;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.C0789l;
import com.amap.api.maps.AMap;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.CameraUpdate;
import com.amap.api.maps.CustomRenderer;
import com.amap.api.maps.InfoWindowAnimationManager;
import com.amap.api.maps.LocationSource;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.Projection;
import com.amap.api.maps.UiSettings;
import com.amap.api.maps.interfaces.IGlOverlayLayer;
import com.amap.api.maps.model.AMapCameraInfo;
import com.amap.api.maps.model.AMapGestureListener;
import com.amap.api.maps.model.Arc;
import com.amap.api.maps.model.ArcOptions;
import com.amap.api.maps.model.BaseOptions;
import com.amap.api.maps.model.BaseOverlay;
import com.amap.api.maps.model.BuildingOverlay;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.Circle;
import com.amap.api.maps.model.CircleOptions;
import com.amap.api.maps.model.CrossOverlay;
import com.amap.api.maps.model.CrossOverlayOptions;
import com.amap.api.maps.model.CustomMapStyleOptions;
import com.amap.api.maps.model.GL3DModel;
import com.amap.api.maps.model.GL3DModelOptions;
import com.amap.api.maps.model.GLTFOverlay;
import com.amap.api.maps.model.GLTFOverlayOptions;
import com.amap.api.maps.model.GroundOverlay;
import com.amap.api.maps.model.GroundOverlayOptions;
import com.amap.api.maps.model.HeatMapGridLayer;
import com.amap.api.maps.model.HeatMapGridLayerOptions;
import com.amap.api.maps.model.HeatMapLayer;
import com.amap.api.maps.model.HeatMapLayerOptions;
import com.amap.api.maps.model.HeatmapTileProvider;
import com.amap.api.maps.model.IndoorBuildingInfo;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.amap.api.maps.model.MVTTileOverlay;
import com.amap.api.maps.model.MVTTileOverlayOptions;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.MultiPointItem;
import com.amap.api.maps.model.MultiPointOverlay;
import com.amap.api.maps.model.MultiPointOverlayOptions;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.maps.model.MyTrafficStyle;
import com.amap.api.maps.model.NavigateArrow;
import com.amap.api.maps.model.NavigateArrowOptions;
import com.amap.api.maps.model.Poi;
import com.amap.api.maps.model.Polygon;
import com.amap.api.maps.model.PolygonOptions;
import com.amap.api.maps.model.Polyline;
import com.amap.api.maps.model.PolylineOptions;
import com.amap.api.maps.model.RouteOverlay;
import com.amap.api.maps.model.Text;
import com.amap.api.maps.model.TextOptions;
import com.amap.api.maps.model.TileOverlay;
import com.amap.api.maps.model.TileOverlayOptions;
import com.amap.api.maps.model.TileProvider;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DModelTileOverlay;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DModelTileOverlayOptions;
import com.amap.api.maps.model.particle.ParticleOverlay;
import com.amap.api.maps.model.particle.ParticleOverlayOptions;
import com.autonavi.amap.api.mapcore.IGLMapState;
import com.autonavi.amap.mapcore.AbstractCameraUpdateMessage;
import com.autonavi.amap.mapcore.DPoint;
import com.autonavi.amap.mapcore.IPoint;
import com.autonavi.amap.mapcore.VirtualEarthProjection;
import com.autonavi.base.amap.api.mapcore.BaseOverlayImp;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.api.mapcore.IGLSurfaceView;
import com.autonavi.base.amap.api.mapcore.IProjectionDelegate;
import com.autonavi.base.amap.api.mapcore.IUiSettingsDelegate;
import com.autonavi.base.amap.mapcore.AeUtil;
import com.autonavi.base.amap.mapcore.FPoint;
import com.autonavi.base.amap.mapcore.FileUtil;
import com.autonavi.base.amap.mapcore.MapConfig;
import com.autonavi.base.amap.mapcore.Rectangle;
import com.autonavi.base.amap.mapcore.interfaces.IAMapListener;
import com.autonavi.base.amap.mapcore.message.AbstractGestureMapMessage;
import com.autonavi.base.amap.mapcore.tools.GLConvertUtil;
import com.autonavi.base.p001ae.gmap.AMapAppRequestParam;
import com.autonavi.base.p001ae.gmap.GLMapEngine;
import com.autonavi.base.p001ae.gmap.GLMapRender;
import com.autonavi.base.p001ae.gmap.GLMapState;
import com.autonavi.base.p001ae.gmap.MapPoi;
import com.autonavi.base.p001ae.gmap.bean.NativeTextGenerate;
import com.autonavi.base.p001ae.gmap.gesture.EAMapPlatformGestureInfo;
import com.autonavi.base.p001ae.gmap.gloverlay.BaseMapOverlay;
import com.autonavi.base.p001ae.gmap.gloverlay.CrossVectorOverlay;
import com.autonavi.base.p001ae.gmap.gloverlay.GLOverlayBundle;
import com.autonavi.base.p001ae.gmap.gloverlay.GLTextureProperty;
import com.autonavi.base.p001ae.gmap.gloverlay.RouteOverlayInner;
import com.autonavi.base.p001ae.gmap.listener.AMapWidgetListener;
import com.autonavi.base.p001ae.gmap.style.StyleItem;
import com.autonavi.extra.C1134b;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import java.io.File;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.FutureTask;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/* JADX INFO: renamed from: com.amap.api.col.3sl.m */
/* JADX INFO: compiled from: AMapDelegateImp.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0816m implements C0568cv.a, C0789l.a, IAMapDelegate, IAMapListener {

    /* JADX INFO: renamed from: A */
    private boolean f2266A;

    /* JADX INFO: renamed from: B */
    private final IGLSurfaceView f2267B;

    /* JADX INFO: renamed from: C */
    private InterfaceC0610ej f2268C;

    /* JADX INFO: renamed from: D */
    private final IGlOverlayLayer f2269D;

    /* JADX INFO: renamed from: E */
    private boolean f2270E;

    /* JADX INFO: renamed from: F */
    private int f2271F;

    /* JADX INFO: renamed from: G */
    private AtomicBoolean f2272G;

    /* JADX INFO: renamed from: H */
    private boolean f2273H;

    /* JADX INFO: renamed from: I */
    private boolean f2274I;

    /* JADX INFO: renamed from: J */
    private boolean f2275J;

    /* JADX INFO: renamed from: K */
    private C0559cm f2276K;

    /* JADX INFO: renamed from: L */
    private LocationSource f2277L;

    /* JADX INFO: renamed from: M */
    private boolean f2278M;

    /* JADX INFO: renamed from: N */
    private boolean f2279N;

    /* JADX INFO: renamed from: O */
    private Marker f2280O;

    /* JADX INFO: renamed from: P */
    private GLTFOverlay f2281P;

    /* JADX INFO: renamed from: Q */
    private boolean f2282Q;

    /* JADX INFO: renamed from: R */
    private boolean f2283R;

    /* JADX INFO: renamed from: S */
    private boolean f2284S;

    /* JADX INFO: renamed from: T */
    private boolean f2285T;

    /* JADX INFO: renamed from: U */
    private int f2286U;

    /* JADX INFO: renamed from: V */
    private boolean f2287V;

    /* JADX INFO: renamed from: W */
    private boolean f2288W;

    /* JADX INFO: renamed from: X */
    private Rect f2289X;

    /* JADX INFO: renamed from: Y */
    private int f2290Y;

    /* JADX INFO: renamed from: Z */
    private MyTrafficStyle f2291Z;

    /* JADX INFO: renamed from: a */
    protected boolean f2292a;

    /* JADX INFO: renamed from: aA */
    private Lock f2293aA;

    /* JADX INFO: renamed from: aB */
    private int f2294aB;

    /* JADX INFO: renamed from: aC */
    private int f2295aC;

    /* JADX INFO: renamed from: aD */
    private int f2296aD;

    /* JADX INFO: renamed from: aE */
    private b f2297aE;

    /* JADX INFO: renamed from: aF */
    private C0564cr f2298aF;

    /* JADX INFO: renamed from: aG */
    private AMap.OnMultiPointClickListener f2299aG;

    /* JADX INFO: renamed from: aH */
    private C0789l f2300aH;

    /* JADX INFO: renamed from: aI */
    private long f2301aI;

    /* JADX INFO: renamed from: aJ */
    private a f2302aJ;

    /* JADX INFO: renamed from: aK */
    private a f2303aK;

    /* JADX INFO: renamed from: aL */
    private a f2304aL;

    /* JADX INFO: renamed from: aM */
    private a f2305aM;

    /* JADX INFO: renamed from: aN */
    private a f2306aN;

    /* JADX INFO: renamed from: aO */
    private a f2307aO;

    /* JADX INFO: renamed from: aP */
    private a f2308aP;

    /* JADX INFO: renamed from: aQ */
    private a f2309aQ;

    /* JADX INFO: renamed from: aR */
    private a f2310aR;

    /* JADX INFO: renamed from: aS */
    private a f2311aS;

    /* JADX INFO: renamed from: aT */
    private a f2312aT;

    /* JADX INFO: renamed from: aU */
    private a f2313aU;

    /* JADX INFO: renamed from: aV */
    private a f2314aV;

    /* JADX INFO: renamed from: aW */
    private Runnable f2315aW;

    /* JADX INFO: renamed from: aX */
    private a f2316aX;

    /* JADX INFO: renamed from: aY */
    private C1134b f2317aY;

    /* JADX INFO: renamed from: aZ */
    private String f2318aZ;

    /* JADX INFO: renamed from: aa */
    private Thread f2319aa;

    /* JADX INFO: renamed from: ab */
    private Thread f2320ab;

    /* JADX INFO: renamed from: ac */
    private C0882w f2321ac;

    /* JADX INFO: renamed from: ad */
    private boolean f2322ad;

    /* JADX INFO: renamed from: ae */
    private boolean f2323ae;

    /* JADX INFO: renamed from: af */
    private int f2324af;

    /* JADX INFO: renamed from: ag */
    private CustomRenderer f2325ag;

    /* JADX INFO: renamed from: ah */
    private int f2326ah;

    /* JADX INFO: renamed from: ai */
    private int f2327ai;

    /* JADX INFO: renamed from: aj */
    private List<C0496ad> f2328aj;

    /* JADX INFO: renamed from: ak */
    private C0566ct f2329ak;

    /* JADX INFO: renamed from: al */
    private C0568cv f2330al;

    /* JADX INFO: renamed from: am */
    private long f2331am;

    /* JADX INFO: renamed from: an */
    private GLMapRender f2332an;

    /* JADX INFO: renamed from: ao */
    private C0493aa f2333ao;

    /* JADX INFO: renamed from: ap */
    private boolean f2334ap;

    /* JADX INFO: renamed from: aq */
    private float f2335aq;

    /* JADX INFO: renamed from: ar */
    private float f2336ar;

    /* JADX INFO: renamed from: as */
    private float f2337as;

    /* JADX INFO: renamed from: at */
    private boolean f2338at;

    /* JADX INFO: renamed from: au */
    private boolean f2339au;

    /* JADX INFO: renamed from: av */
    private boolean f2340av;

    /* JADX INFO: renamed from: aw */
    private volatile boolean f2341aw;

    /* JADX INFO: renamed from: ax */
    private volatile boolean f2342ax;

    /* JADX INFO: renamed from: ay */
    private boolean f2343ay;

    /* JADX INFO: renamed from: az */
    private boolean f2344az;

    /* JADX INFO: renamed from: b */
    protected MapConfig f2345b;

    /* JADX INFO: renamed from: ba */
    private String f2346ba;

    /* JADX INFO: renamed from: bb */
    private boolean f2347bb;

    /* JADX INFO: renamed from: bc */
    private boolean f2348bc;

    /* JADX INFO: renamed from: bd */
    private int f2349bd;

    /* JADX INFO: renamed from: be */
    private EAMapPlatformGestureInfo f2350be;

    /* JADX INFO: renamed from: bf */
    private long f2351bf;

    /* JADX INFO: renamed from: bg */
    private C0514av f2352bg;

    /* JADX INFO: renamed from: bh */
    private IPoint[] f2353bh;

    /* JADX INFO: renamed from: c */
    protected C0514av f2354c;

    /* JADX INFO: renamed from: d */
    C0589dp f2355d;

    /* JADX INFO: renamed from: e */
    protected Context f2356e;

    /* JADX INFO: renamed from: f */
    protected GLMapEngine f2357f;

    /* JADX INFO: renamed from: g */
    public int f2358g;

    /* JADX INFO: renamed from: h */
    public int f2359h;

    /* JADX INFO: renamed from: i */
    boolean f2360i;

    /* JADX INFO: renamed from: j */
    protected final Handler f2361j;

    /* JADX INFO: renamed from: k */
    Point f2362k;

    /* JADX INFO: renamed from: l */
    protected String f2363l;

    /* JADX INFO: renamed from: m */
    float[] f2364m;

    /* JADX INFO: renamed from: n */
    float[] f2365n;

    /* JADX INFO: renamed from: o */
    float[] f2366o;

    /* JADX INFO: renamed from: p */
    float[] f2367p;

    /* JADX INFO: renamed from: q */
    String f2368q;

    /* JADX INFO: renamed from: r */
    String f2369r;

    /* JADX INFO: renamed from: s */
    int f2370s;

    /* JADX INFO: renamed from: t */
    private C0876q f2371t;

    /* JADX INFO: renamed from: u */
    private C0877r f2372u;

    /* JADX INFO: renamed from: v */
    private AMapGestureListener f2373v;

    /* JADX INFO: renamed from: w */
    private C0515aw f2374w;

    /* JADX INFO: renamed from: x */
    private UiSettings f2375x;

    /* JADX INFO: renamed from: y */
    private IProjectionDelegate f2376y;

    /* JADX INFO: renamed from: z */
    private final C0500ah f2377z;

    /* JADX INFO: renamed from: b */
    private void m3248b(boolean z) {
        this.f2338at = z;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final C1134b getAMapExtraInterfaceManager() {
        return this.f2317aY;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final AMapCameraInfo getCamerInfo() {
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final Context getContext() {
        return this.f2356e;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final C0789l getCustomStyleManager() {
        return this.f2300aH;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final GLMapEngine getGLMapEngine() {
        return this.f2357f;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final IGlOverlayLayer getGlOverlayLayer() {
        return this.f2269D;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final InfoWindowAnimationManager getInfoWindowAnimationManager() {
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final C0515aw getInfoWindowDelegate() {
        return this.f2374w;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Handler getMainHandler() {
        return this.f2361j;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final MapConfig getMapConfig() {
        return this.f2345b;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getMapHeight() {
        return this.f2359h;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getMapTextZIndex() throws RemoteException {
        return this.f2324af;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getMapType() throws RemoteException {
        return this.f2290Y;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getMapWidth() {
        return this.f2358g;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getMapZoomScale() {
        return this.f2336ar;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final int getMaskLayerType() {
        return this.f2326ah;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getNativeEngineID() {
        return this.f2271F;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final IProjectionDelegate getProjection() throws RemoteException {
        return this.f2376y;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final Rect getRect() {
        return this.f2289X;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final IUiSettingsDelegate getUiSettings() {
        return this.f2377z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final String getWorldVectorMapLanguage() {
        return this.f2318aZ;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final String getWorldVectorMapStyle() {
        return this.f2346ba;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean isLockMapCameraDegree(int i) {
        return false;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean isMaploaded() {
        return this.f2275J;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean isMyLocationEnabled() throws RemoteException {
        return this.f2270E;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean isUseAnchor() {
        return this.f2274I;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void reloadMap() {
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setCustomRenderer(CustomRenderer customRenderer) throws RemoteException {
        this.f2325ag = customRenderer;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setGestureStatus(int i, int i2) {
        if (this.f2294aB == 0 || i2 != 5) {
            this.f2294aB = i2;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMapTextZIndex(int i) throws RemoteException {
        this.f2324af = i;
        this.f2360i = false;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMaskLayerParams(int i, int i2, int i3, int i4, int i5, long j) {
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMultiPointClickListener(AMap.OnMultiPointClickListener onMultiPointClickListener) {
        this.f2299aG = onMultiPointClickListener;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setZOrderOnTop(boolean z) throws RemoteException {
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setZoomScaleParam(float f) {
        this.f2336ar = f;
    }

    /* JADX INFO: renamed from: f */
    static /* synthetic */ boolean m3265f(C0816m c0816m) {
        c0816m.f2340av = false;
        return false;
    }

    /* JADX INFO: renamed from: i */
    static /* synthetic */ boolean m3275i(C0816m c0816m) {
        c0816m.f2285T = false;
        return false;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setMapWidgetListener(AMapWidgetListener aMapWidgetListener) {
        try {
            C0877r c0877r = this.f2372u;
            if (c0877r != null) {
                c0877r.m3646a(AMapWidgetListener.class.hashCode(), aMapWidgetListener);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m3247b(CameraPosition cameraPosition) {
        if (!this.f2345b.getMapLanguage().equals("en")) {
            if (this.f2288W) {
                return;
            }
            this.f2288W = true;
            m3300b(this.f2271F, true);
            return;
        }
        boolean zM3253c = m3253c(cameraPosition);
        if (zM3253c != this.f2288W) {
            this.f2288W = zM3253c;
            m3300b(this.f2271F, zM3253c);
        }
    }

    /* JADX INFO: renamed from: c */
    private boolean m3253c(CameraPosition cameraPosition) {
        if (cameraPosition.zoom < 6.0f) {
            return false;
        }
        if (cameraPosition.isAbroad) {
            return true;
        }
        if (this.f2345b == null) {
            return false;
        }
        try {
            return !C0591dr.m1475a(r4.getGeoRectangle().getClipRect());
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
            return false;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setVisibilityEx(int i) {
        IGLSurfaceView iGLSurfaceView = this.f2267B;
        if (iGLSurfaceView != null) {
            try {
                iGLSurfaceView.setVisibility(i);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void onActivityPause() {
        this.f2273H = true;
        m3251c(this.f2271F);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void onActivityResume() {
        this.f2273H = false;
        m3255d(this.f2271F);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void queueEvent(Runnable runnable) {
        long id;
        try {
            try {
                id = Thread.currentThread().getId();
            } catch (Throwable th) {
                C0598dy.m1540a(th);
                C0759jx.m2895c(th, "AMapdelegateImp", "queueEvent");
                id = -1;
            }
            if (id != -1 && id == this.f2331am) {
                runnable.run();
            } else if (this.f2357f != null) {
                this.f2267B.queueEvent(runnable);
            }
        } catch (Throwable th2) {
            C0598dy.m1540a(th2);
            C0759jx.m2895c(th2, "AMapdelegateImp", "queueEvent");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.m$a */
    /* JADX INFO: compiled from: AMapDelegateImp.java */
    private static abstract class a implements Runnable {

        /* JADX INFO: renamed from: b */
        boolean f2459b;

        /* JADX INFO: renamed from: c */
        boolean f2460c;

        /* JADX INFO: renamed from: d */
        int f2461d;

        /* JADX INFO: renamed from: e */
        int f2462e;

        /* JADX INFO: renamed from: f */
        int f2463f;

        /* JADX INFO: renamed from: g */
        int f2464g;

        /* JADX INFO: renamed from: h */
        int f2465h;

        /* JADX INFO: renamed from: i */
        byte[] f2466i;

        /* JADX INFO: renamed from: j */
        MyTrafficStyle f2467j;

        @Override // java.lang.Runnable
        public void run() {
            this.f2459b = false;
        }

        private a() {
            this.f2459b = false;
            this.f2460c = false;
            this.f2464g = 0;
            this.f2465h = 0;
        }

        /* synthetic */ a(byte b) {
            this();
        }
    }

    public C0816m(IGLSurfaceView iGLSurfaceView, Context context) {
        this(iGLSurfaceView, context, false);
    }

    public C0816m(IGLSurfaceView iGLSurfaceView, Context context, boolean z) {
        this.f2371t = null;
        this.f2372u = new C0877r();
        byte b2 = 0;
        this.f2292a = false;
        this.f2266A = false;
        this.f2270E = false;
        this.f2272G = new AtomicBoolean(false);
        this.f2273H = false;
        this.f2345b = new MapConfig(true);
        this.f2274I = false;
        this.f2275J = false;
        this.f2278M = false;
        this.f2279N = false;
        this.f2280O = null;
        this.f2281P = null;
        this.f2282Q = false;
        this.f2283R = false;
        this.f2284S = false;
        this.f2285T = false;
        this.f2286U = 0;
        this.f2287V = true;
        this.f2288W = true;
        this.f2289X = new Rect();
        this.f2290Y = 1;
        this.f2291Z = null;
        this.f2322ad = false;
        this.f2323ae = false;
        this.f2324af = 0;
        this.f2326ah = -1;
        this.f2327ai = -1;
        this.f2328aj = new ArrayList();
        this.f2355d = null;
        this.f2331am = -1L;
        this.f2334ap = false;
        this.f2335aq = 0.0f;
        this.f2336ar = 1.0f;
        this.f2337as = 1.0f;
        this.f2338at = true;
        this.f2339au = false;
        this.f2340av = false;
        this.f2341aw = false;
        this.f2342ax = false;
        this.f2343ay = false;
        this.f2344az = false;
        this.f2293aA = new ReentrantLock();
        this.f2294aB = 0;
        this.f2360i = true;
        this.f2361j = new Handler(Looper.getMainLooper()) { // from class: com.amap.api.col.3sl.m.1
            @Override // android.os.Handler
            public final void handleMessage(Message message) {
                int i;
                C0613em c0613emMo1703f;
                if (message == null || C0816m.this.f2272G.get()) {
                    return;
                }
                try {
                    i = message.what;
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "AMapDelegateImp", "handleMessage");
                    th.printStackTrace();
                    return;
                }
                if (i == 2) {
                    StringBuilder sb = new StringBuilder("Key验证失败：[");
                    if (message.obj != null) {
                        sb.append(message.obj);
                    } else {
                        sb.append(C0717ii.f1477b);
                    }
                    sb.append(Operators.ARRAY_END_STR);
                    Log.w("amapsdk", sb.toString());
                    return;
                }
                if (i != 30) {
                    int i2 = 0;
                    switch (i) {
                        case 10:
                            CameraPosition cameraPosition = (CameraPosition) message.obj;
                            try {
                                List listM3644a = C0816m.this.f2372u.m3644a(AMap.OnCameraChangeListener.class.hashCode());
                                if (cameraPosition != null && listM3644a != null && listM3644a.size() > 0) {
                                    synchronized (listM3644a) {
                                        Iterator it = listM3644a.iterator();
                                        while (it.hasNext()) {
                                            ((AMap.OnCameraChangeListener) it.next()).onCameraChange(cameraPosition);
                                        }
                                    }
                                }
                                break;
                            } catch (Throwable th2) {
                                C0598dy.m1540a(th2);
                            }
                            C0816m.this.f2345b.addChangedCounter();
                            return;
                        case 11:
                            try {
                                CameraPosition cameraPosition2 = C0816m.this.getCameraPosition();
                                if (cameraPosition2 != null && C0816m.this.f2268C != null) {
                                    C0816m.this.f2268C.mo1685a(cameraPosition2);
                                }
                                C0816m.this.m3247b(cameraPosition2);
                                if (C0816m.this.f2340av) {
                                    C0816m.m3265f(C0816m.this);
                                    if (C0816m.this.f2269D != null) {
                                        C0816m.this.f2269D.setFlingState(false);
                                    }
                                    C0816m.this.m3299b();
                                }
                                if (C0816m.this.f2285T) {
                                    C0816m.this.redrawInfoWindow();
                                    C0816m.m3275i(C0816m.this);
                                }
                                C0816m.this.m3298a(cameraPosition2);
                                return;
                            } catch (Throwable th3) {
                                C0759jx.m2895c(th3, "AMapDelegateImp", "CameraUpdateFinish");
                                C0598dy.m1540a(th3);
                                return;
                            }
                        case 12:
                            if (C0816m.this.f2268C != null) {
                                C0816m.this.f2268C.mo1687a(Float.valueOf(C0816m.this.getZoomLevel()));
                                return;
                            }
                            return;
                        case 13:
                            if (C0816m.this.f2268C != null) {
                                C0816m.this.f2268C.mo1707h();
                                return;
                            }
                            return;
                        case 14:
                            try {
                                List listM3644a2 = C0816m.this.f2372u.m3644a(AMap.OnMapTouchListener.class.hashCode());
                                if (listM3644a2 == null || listM3644a2.size() <= 0) {
                                    return;
                                }
                                synchronized (listM3644a2) {
                                    Iterator it2 = listM3644a2.iterator();
                                    while (it2.hasNext()) {
                                        ((AMap.OnMapTouchListener) it2.next()).onTouch((MotionEvent) message.obj);
                                    }
                                    break;
                                }
                                return;
                            } catch (Throwable th4) {
                                C0759jx.m2895c(th4, "AMapDelegateImp", "onTouchHandler");
                                th4.printStackTrace();
                                return;
                            }
                        case 15:
                            Bitmap bitmap = (Bitmap) message.obj;
                            int i3 = message.arg1;
                            if (bitmap == null || C0816m.this.f2268C == null) {
                                try {
                                    List listM3644a3 = C0816m.this.f2372u.m3644a(AMap.onMapPrintScreenListener.class.hashCode());
                                    ArrayList arrayList = listM3644a3 != null ? new ArrayList(listM3644a3) : null;
                                    List listM3644a4 = C0816m.this.f2372u.m3644a(AMap.OnMapScreenShotListener.class.hashCode());
                                    ArrayList arrayList2 = listM3644a4 != null ? new ArrayList(listM3644a4) : null;
                                    C0816m.this.f2372u.m3647a(Integer.valueOf(AMap.onMapPrintScreenListener.class.hashCode()));
                                    C0816m.this.f2372u.m3647a(Integer.valueOf(AMap.OnMapScreenShotListener.class.hashCode()));
                                    if (arrayList != null && arrayList.size() > 0) {
                                        synchronized (arrayList) {
                                            for (int i4 = 0; i4 < arrayList.size(); i4++) {
                                                ((AMap.onMapPrintScreenListener) arrayList.get(i4)).onMapPrint(null);
                                                break;
                                            }
                                            break;
                                        }
                                    }
                                    if (arrayList2 == null || arrayList2.size() <= 0) {
                                        return;
                                    }
                                    synchronized (arrayList2) {
                                        while (i2 < arrayList2.size()) {
                                            ((AMap.OnMapScreenShotListener) arrayList2.get(i2)).onMapScreenShot(null);
                                            ((AMap.OnMapScreenShotListener) arrayList2.get(i2)).onMapScreenShot(null, i3);
                                            i2++;
                                            break;
                                        }
                                        break;
                                    }
                                    return;
                                } catch (Throwable th5) {
                                    th5.printStackTrace();
                                    return;
                                }
                            }
                            Canvas canvas = new Canvas(bitmap);
                            if (C0816m.this.f2287V && (c0613emMo1703f = C0816m.this.f2268C.mo1703f()) != null) {
                                c0613emMo1703f.onDraw(canvas);
                            }
                            C0816m.this.f2268C.mo1683a(canvas);
                            try {
                                List listM3644a5 = C0816m.this.f2372u.m3644a(AMap.onMapPrintScreenListener.class.hashCode());
                                ArrayList arrayList3 = listM3644a5 != null ? new ArrayList(listM3644a5) : null;
                                List listM3644a6 = C0816m.this.f2372u.m3644a(AMap.OnMapScreenShotListener.class.hashCode());
                                ArrayList arrayList4 = listM3644a6 != null ? new ArrayList(listM3644a6) : null;
                                C0816m.this.f2372u.m3647a(Integer.valueOf(AMap.onMapPrintScreenListener.class.hashCode()));
                                C0816m.this.f2372u.m3647a(Integer.valueOf(AMap.OnMapScreenShotListener.class.hashCode()));
                                if (arrayList3 != null && arrayList3.size() > 0) {
                                    synchronized (arrayList3) {
                                        for (int i5 = 0; i5 < arrayList3.size(); i5++) {
                                            ((AMap.onMapPrintScreenListener) arrayList3.get(i5)).onMapPrint(new BitmapDrawable(C0816m.this.f2356e.getResources(), bitmap));
                                        }
                                        break;
                                    }
                                }
                                if (arrayList4 == null || arrayList4.size() <= 0) {
                                    return;
                                }
                                synchronized (arrayList4) {
                                    while (i2 < arrayList4.size()) {
                                        ((AMap.OnMapScreenShotListener) arrayList4.get(i2)).onMapScreenShot(bitmap);
                                        ((AMap.OnMapScreenShotListener) arrayList4.get(i2)).onMapScreenShot(bitmap, i3);
                                        i2++;
                                    }
                                    break;
                                }
                                return;
                            } catch (Throwable th6) {
                                th6.printStackTrace();
                                return;
                            }
                        case 16:
                            try {
                                List listM3644a7 = C0816m.this.f2372u.m3644a(AMap.OnMapLoadedListener.class.hashCode());
                                if (listM3644a7 != null) {
                                    synchronized (listM3644a7) {
                                        while (i2 < listM3644a7.size()) {
                                            ((AMap.OnMapLoadedListener) listM3644a7.get(i2)).onMapLoaded();
                                            i2++;
                                        }
                                    }
                                }
                                break;
                            } catch (Throwable th7) {
                                C0759jx.m2895c(th7, "AMapDelegateImp", "onMapLoaded");
                                th7.printStackTrace();
                                C0598dy.m1540a(th7);
                            }
                            if (C0816m.this.f2268C != null) {
                                C0816m.this.f2268C.mo1709i();
                                return;
                            }
                            return;
                        case 17:
                            if (!C0816m.this.f2357f.isInMapAnimation(C0816m.this.f2271F) || C0816m.this.f2269D == null) {
                                return;
                            }
                            C0816m.this.f2269D.setFlingState(false);
                            return;
                        case 18:
                            if (C0816m.this.f2374w != null) {
                                C0816m.this.f2374w.m935b();
                                return;
                            }
                            return;
                        case 19:
                            List listM3644a8 = C0816m.this.f2372u.m3644a(AMap.OnMapClickListener.class.hashCode());
                            if (listM3644a8 != null) {
                                DPoint dPointObtain = DPoint.obtain();
                                C0816m.this.getPixel2LatLng(message.arg1, message.arg2, dPointObtain);
                                try {
                                    synchronized (listM3644a8) {
                                        Iterator it3 = listM3644a8.iterator();
                                        while (it3.hasNext()) {
                                            ((AMap.OnMapClickListener) it3.next()).onMapClick(new LatLng(dPointObtain.f3975y, dPointObtain.f3974x));
                                        }
                                        break;
                                    }
                                    dPointObtain.recycle();
                                    return;
                                } catch (Throwable th8) {
                                    C0759jx.m2895c(th8, "AMapDelegateImp", "OnMapClickListener.onMapClick");
                                    th8.printStackTrace();
                                    return;
                                }
                            }
                            return;
                        case 20:
                            try {
                                List listM3644a9 = C0816m.this.f2372u.m3644a(AMap.OnPOIClickListener.class.hashCode());
                                if (listM3644a9 == null || listM3644a9.size() <= 0) {
                                    return;
                                }
                                synchronized (listM3644a9) {
                                    while (i2 < listM3644a9.size()) {
                                        ((AMap.OnPOIClickListener) listM3644a9.get(i2)).onPOIClick((Poi) message.obj);
                                        i2++;
                                    }
                                    break;
                                }
                                return;
                            } catch (Throwable th9) {
                                C0759jx.m2895c(th9, "AMapDelegateImp", "OnPOIClickListener.onPOIClick");
                                th9.printStackTrace();
                                return;
                            }
                        default:
                            return;
                    }
                    C0759jx.m2895c(th, "AMapDelegateImp", "handleMessage");
                    th.printStackTrace();
                    return;
                }
                if (C0816m.this.f2357f != null) {
                    C0816m.this.f2357f.triggerMainThread();
                }
            }
        };
        this.f2302aJ = new a() { // from class: com.amap.api.col.3sl.m.11
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setTrafficEnabled(this.f2460c);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2303aK = new a() { // from class: com.amap.api.col.3sl.m.21
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m c0816m = C0816m.this;
                    c0816m.setCenterToPixel(c0816m.f2295aC, C0816m.this.f2296aD);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2304aL = new a() { // from class: com.amap.api.col.3sl.m.32
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                C0816m.this.m3296a(this.f2463f, this.f2461d, this.f2462e);
            }
        };
        this.f2305aM = new a() { // from class: com.amap.api.col.3sl.m.41
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                C0816m.this.setMapCustomEnable(this.f2460c);
            }
        };
        this.f2306aN = new a() { // from class: com.amap.api.col.3sl.m.42
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                C0816m.this.m3297a(this.f2463f, this.f2460c);
            }
        };
        this.f2307aO = new a() { // from class: com.amap.api.col.3sl.m.43
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setMapTextEnable(this.f2460c);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2308aP = new a() { // from class: com.amap.api.col.3sl.m.44
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setRoadArrowEnable(this.f2460c);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2309aQ = new a() { // from class: com.amap.api.col.3sl.m.45
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setNaviLabelEnable(this.f2460c, this.f2464g, this.f2465h);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2310aR = new a() { // from class: com.amap.api.col.3sl.m.2
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setConstructingRoadEnable(this.f2460c);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2311aS = new a() { // from class: com.amap.api.col.3sl.m.3
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setTrafficStyleWithTextureData(this.f2466i);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2312aT = new a() { // from class: com.amap.api.col.3sl.m.4
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setTrafficStyleWithTexture(this.f2466i, this.f2467j);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        };
        this.f2313aU = new a() { // from class: com.amap.api.col.3sl.m.5
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                C0816m.this.m3300b(this.f2463f, this.f2460c);
            }
        };
        this.f2314aV = new a() { // from class: com.amap.api.col.3sl.m.6
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                try {
                    C0816m.this.setIndoorEnabled(this.f2460c);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        };
        this.f2315aW = new Runnable() { // from class: com.amap.api.col.3sl.m.7
            @Override // java.lang.Runnable
            public final void run() {
                C0613em c0613emMo1703f;
                if (C0816m.this.f2268C == null || (c0613emMo1703f = C0816m.this.f2268C.mo1703f()) == null) {
                    return;
                }
                c0613emMo1703f.m1738c();
            }
        };
        this.f2316aX = new a() { // from class: com.amap.api.col.3sl.m.8
            @Override // com.amap.api.col.p1093sl.C0816m.a, java.lang.Runnable
            public final void run() {
                super.run();
                C0816m.this.m3302c(this.f2463f, this.f2460c);
            }
        };
        this.f2318aZ = "";
        this.f2346ba = "";
        this.f2347bb = false;
        this.f2348bc = false;
        this.f2349bd = 0;
        this.f2350be = new EAMapPlatformGestureInfo();
        this.f2362k = new Point();
        this.f2351bf = 0L;
        this.f2363l = null;
        this.f2352bg = null;
        this.f2364m = new float[16];
        this.f2365n = new float[16];
        this.f2366o = new float[16];
        this.f2353bh = null;
        this.f2367p = new float[12];
        this.f2368q = "precision highp float;\nattribute vec3 aVertex;//顶点数组,三维坐标\nuniform mat4 aMVPMatrix;//mvp矩阵\nvoid main(){\n  gl_Position = aMVPMatrix * vec4(aVertex, 1.0);\n}";
        this.f2369r = "//有颜色 没有纹理\nprecision highp float;\nvoid main(){\n  gl_FragColor = vec4(1.0,0,0,1.0);\n}";
        this.f2370s = -1;
        this.f2356e = context;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0598dy.m1529a());
        if (c0726irM2596a.f1681a == C0725iq.c.SuccessCode) {
            C0601ea.m1608a(context);
            C0601ea.m1609a(C0599dz.f717c, "init map delegate");
        }
        C1134b c1134b = new C1134b();
        this.f2317aY = c1134b;
        c1134b.m4766a();
        this.f2317aY.m4767b();
        C0759jx.m2886a(this.f2356e);
        C0586dm.m1433a().m1440a(this.f2356e);
        C0883x.f2755b = C0716ih.m2411c(context);
        C0577dd.m1413a(this.f2356e);
        this.f2333ao = new C0493aa(this);
        GLMapRender gLMapRender = new GLMapRender(this);
        this.f2332an = gLMapRender;
        this.f2267B = iGLSurfaceView;
        iGLSurfaceView.setRenderer(gLMapRender);
        C0494ab c0494ab = new C0494ab(this, this.f2356e);
        this.f2269D = c0494ab;
        this.f2357f = new GLMapEngine(this.f2356e, this);
        this.f2268C = new C0609ei(this.f2356e, this, c0494ab);
        this.f2377z = new C0500ah(this);
        this.f2268C.mo1684a(new c(this, b2));
        this.f2297aE = new b();
        iGLSurfaceView.setRenderMode(0);
        this.f2332an.setRenderFps(15.0f);
        this.f2357f.setMapListener(this);
        this.f2376y = new C0497ae(this);
        this.f2371t = new C0876q(this);
        C0515aw c0515aw = new C0515aw(this.f2356e);
        this.f2374w = c0515aw;
        c0515aw.m931a(this.f2268C);
        this.f2374w.m936b(new C0561co(c0494ab, context));
        this.f2319aa = new C0880u(this.f2356e, this);
        this.f2277L = new C0516ax(this.f2356e);
        this.f2329ak = new C0566ct(this.f2356e, this);
        C0568cv c0568cv = new C0568cv(this.f2356e);
        this.f2330al = c0568cv;
        c0568cv.m1290a(this);
        m3238a(z);
        MapConfig mapConfig = this.f2345b;
        C0789l c0789l = new C0789l(this, this.f2356e, mapConfig != null ? mapConfig.isAbroadEnable() : false);
        this.f2300aH = c0789l;
        c0789l.m3150a(this);
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            this.f2345b.setMapEnable(false);
        }
        this.f2271F = this.f2357f.getEngineIDWithType(1);
    }

    /* JADX INFO: renamed from: a */
    private void m3238a(boolean z) {
        C1134b c1134b = this.f2317aY;
        if (c1134b != null) {
            Object objM4775j = c1134b.m4775j();
            if (objM4775j != null && (objM4775j instanceof Boolean)) {
                MapConfig mapConfig = this.f2345b;
                if (mapConfig != null) {
                    mapConfig.setAbroadEnable(z && ((Boolean) objM4775j).booleanValue());
                }
                if (z && ((Boolean) objM4775j).booleanValue()) {
                    MapsInitializer.setSupportRecycleView(false);
                }
            }
            Object objM4775j2 = this.f2317aY.m4775j();
            if (objM4775j2 != null && (objM4775j2 instanceof Boolean)) {
                this.f2268C.mo1691a(((Boolean) objM4775j2).booleanValue());
            }
            Object objM4775j3 = this.f2317aY.m4775j();
            if (objM4775j2 == null || !(objM4775j2 instanceof Integer)) {
                return;
            }
            this.f2324af = ((Integer) objM4775j3).intValue();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setMapEnable(boolean z) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            mapConfig.setMapEnable(z);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getPreciseLevel(int i) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            return mapConfig.getSZ();
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: c */
    private float m3249c() {
        if (this.f2345b != null) {
            return getMapConfig().getSZ();
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: a */
    private boolean m3241a(int i, int i2) {
        AbstractCameraUpdateMessage abstractCameraUpdateMessageM843a;
        if (!this.f2341aw || ((int) m3249c()) >= this.f2345b.getMaxZoomLevel()) {
            return false;
        }
        try {
            if (!this.f2274I && !this.f2377z.isZoomInByScreenCenter()) {
                this.f2362k.x = i;
                this.f2362k.y = i2;
                abstractCameraUpdateMessageM843a = C0505am.m843a(1.0f, this.f2362k);
            } else {
                abstractCameraUpdateMessageM843a = C0505am.m843a(1.0f, (Point) null);
            }
            animateCamera(abstractCameraUpdateMessageM843a);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "onDoubleTap");
            th.printStackTrace();
        }
        resetRenderTime();
        return true;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void zoomOut(int i) {
        if (this.f2341aw && ((int) m3249c()) > this.f2345b.getMinZoomLevel()) {
            try {
                animateCamera(C0505am.m851b());
            } catch (Throwable th) {
                C0759jx.m2895c(th, "AMapDelegateImp", "onDoubleTap");
                th.printStackTrace();
            }
            resetRenderTime();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean isLockMapAngle(int i) {
        return m3268g(i);
    }

    /* JADX INFO: renamed from: d */
    private void m3254d() {
        if (this.f2341aw) {
            this.f2333ao.m795a();
            this.f2334ap = true;
            this.f2339au = true;
            try {
                stopAnimation();
            } catch (RemoteException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: e */
    private void m3258e() {
        this.f2334ap = true;
        this.f2339au = false;
        if (this.f2283R) {
            this.f2283R = false;
        }
        if (this.f2282Q) {
            this.f2282Q = false;
        }
        if (this.f2284S) {
            this.f2284S = false;
        }
        try {
            if (this.f2278M) {
                List listM3644a = this.f2372u.m3644a(AMap.OnMarkerDragListener.class.hashCode());
                if (listM3644a != null && listM3644a.size() > 0 && this.f2280O != null) {
                    synchronized (listM3644a) {
                        for (int i = 0; i < listM3644a.size(); i++) {
                            ((AMap.OnMarkerDragListener) listM3644a.get(i)).onMarkerDragEnd(this.f2280O);
                        }
                    }
                    this.f2280O = null;
                }
                this.f2278M = false;
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "OnMarkerDragListener.onMarkerDragEnd");
            th.printStackTrace();
        }
        if (this.f2279N) {
            if (this.f2281P != null) {
                this.f2281P = null;
            }
            this.f2279N = false;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3234a(MotionEvent motionEvent) throws RemoteException {
        if (!this.f2278M || this.f2280O == null) {
            return;
        }
        int x = (int) motionEvent.getX();
        int y = (int) (motionEvent.getY() - 60.0f);
        if (this.f2280O.getPosition() != null) {
            DPoint dPointObtain = DPoint.obtain();
            getPixel2LatLng(x, y, dPointObtain);
            LatLng latLng = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x);
            dPointObtain.recycle();
            this.f2280O.setPosition(latLng);
            try {
                List listM3644a = this.f2372u.m3644a(AMap.OnMarkerDragListener.class.hashCode());
                if (listM3644a == null || listM3644a.size() <= 0) {
                    return;
                }
                synchronized (listM3644a) {
                    for (int i = 0; i < listM3644a.size(); i++) {
                        ((AMap.OnMarkerDragListener) listM3644a.get(i)).onMarkerDrag(this.f2280O);
                    }
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m3246b(MotionEvent motionEvent) {
        if (!this.f2279N || this.f2281P == null) {
            return;
        }
        int x = (int) motionEvent.getX();
        int y = (int) (motionEvent.getY() - 60.0f);
        if (this.f2281P.getLatlng() != null) {
            DPoint dPointObtain = DPoint.obtain();
            getPixel2LatLng(x, y, dPointObtain);
            LatLng latLng = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x);
            dPointObtain.recycle();
            this.f2281P.setLatLng(latLng);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void clearTileCache() {
        this.f2269D.clearTileCache();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final GLMapState getMapProjection() {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            return gLMapEngine.getMapState(this.f2271F);
        }
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showMyLocationOverlay(Location location) throws RemoteException {
        if (location == null) {
            return;
        }
        try {
            if (this.f2270E && this.f2277L != null) {
                if (this.f2276K == null) {
                    this.f2276K = new C0559cm(this, this.f2356e);
                }
                if (location.getLongitude() != 0.0d && location.getLatitude() != 0.0d) {
                    this.f2276K.m1249a(location);
                }
                List listM3644a = this.f2372u.m3644a(AMap.OnMyLocationChangeListener.class.hashCode());
                if (listM3644a != null && listM3644a.size() > 0) {
                    synchronized (listM3644a) {
                        for (int i = 0; i < listM3644a.size(); i++) {
                            ((AMap.OnMyLocationChangeListener) listM3644a.get(i)).onMyLocationChange(location);
                        }
                    }
                }
                resetRenderTime();
                return;
            }
            C0559cm c0559cm = this.f2276K;
            if (c0559cm != null) {
                c0559cm.m1252c();
            }
            this.f2276K = null;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "showMyLocationOverlay");
            th.printStackTrace();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean removeGLOverlay(String str) throws RemoteException {
        resetRenderTime();
        return this.f2269D.removeOverlay(str);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean removeGLModel(String str) {
        try {
            this.f2269D.removeOverlay(str);
            return false;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "removeGLModel");
            th.printStackTrace();
            return false;
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void changeGLOverlayIndex() {
        this.f2269D.changeOverlayIndex();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float checkZoomLevel(float f) throws RemoteException {
        return C0598dy.m1518a(this.f2345b, f);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void latlon2Geo(double d2, double d3, IPoint iPoint) {
        Point pointLatLongToPixels = VirtualEarthProjection.latLongToPixels(d2, d3, 20);
        iPoint.x = pointLatLongToPixels.x;
        iPoint.y = pointLatLongToPixels.y;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void geo2Map(int i, int i2, FPoint fPoint) {
        double sx = this.f2345b.getSX();
        Double.isNaN(i);
        fPoint.x = (int) (r0 - sx);
        double sy = this.f2345b.getSY();
        Double.isNaN(i2);
        fPoint.y = (int) (r5 - sy);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void geo2Latlng(int i, int i2, DPoint dPoint) {
        DPoint dPointPixelsToLatLong = VirtualEarthProjection.pixelsToLatLong(i, i2, 20);
        dPoint.f3974x = dPointPixelsToLatLong.f3974x;
        dPoint.f3975y = dPointPixelsToLatLong.f3975y;
        dPointPixelsToLatLong.recycle();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getZoomLevel() {
        return m3249c();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final AMap.OnCameraChangeListener getOnCameraChangeListener() throws RemoteException {
        try {
            List listM3644a = this.f2372u.m3644a(AMap.OnCameraChangeListener.class.hashCode());
            if (listM3644a == null && listM3644a.size() != 0) {
                return (AMap.OnCameraChangeListener) listM3644a.get(0);
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showInfoWindow(BaseOverlayImp baseOverlayImp) throws RemoteException {
        C0515aw c0515aw;
        if (baseOverlayImp == null || (c0515aw = this.f2374w) == null) {
            return;
        }
        try {
            c0515aw.m930a(baseOverlayImp);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showInfoWindow(BaseOverlay baseOverlay) throws RemoteException {
        C0515aw c0515aw;
        if (baseOverlay == null || (c0515aw = this.f2374w) == null) {
            return;
        }
        try {
            c0515aw.m929a(baseOverlay);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void hideInfoWindow() {
        C0515aw c0515aw = this.f2374w;
        if (c0515aw != null) {
            c0515aw.m938c();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void getLatLng2Map(double d2, double d3, FPoint fPoint) {
        IPoint iPointObtain = IPoint.obtain();
        latlon2Geo(d2, d3, iPointObtain);
        geo2Map(iPointObtain.x, iPointObtain.y, fPoint);
        iPointObtain.recycle();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void getPixel2LatLng(int i, int i2, DPoint dPoint) {
        GLMapEngine gLMapEngine;
        GLMapState mapState;
        if (this.f2272G.get() || !this.f2341aw || (gLMapEngine = this.f2357f) == null || (mapState = gLMapEngine.getMapState(this.f2271F)) == null) {
            return;
        }
        IPoint iPointObtain = IPoint.obtain();
        mapState.screenToP20Point(i, i2, iPointObtain);
        DPoint dPointPixelsToLatLong = VirtualEarthProjection.pixelsToLatLong(iPointObtain.x, iPointObtain.y, 20);
        dPoint.f3974x = dPointPixelsToLatLong.f3974x;
        dPoint.f3975y = dPointPixelsToLatLong.f3975y;
        iPointObtain.recycle();
        dPointPixelsToLatLong.recycle();
    }

    /* JADX INFO: renamed from: a */
    private void m3237a(GLMapState gLMapState, int i, int i2, DPoint dPoint) {
        if (!this.f2341aw || this.f2357f == null) {
            return;
        }
        gLMapState.screenToP20Point(i, i2, new Point());
        DPoint dPointPixelsToLatLong = VirtualEarthProjection.pixelsToLatLong(r0.x, r0.y, 20);
        dPoint.f3974x = dPointPixelsToLatLong.f3974x;
        dPoint.f3975y = dPointPixelsToLatLong.f3975y;
        dPointPixelsToLatLong.recycle();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void getLatLng2Pixel(double d2, double d3, IPoint iPoint) {
        if (this.f2272G.get() || !this.f2341aw || this.f2357f == null) {
            return;
        }
        try {
            Point pointLatLongToPixels = VirtualEarthProjection.latLongToPixels(d2, d3, 20);
            FPoint fPointObtain = FPoint.obtain();
            m3233a(pointLatLongToPixels.x, pointLatLongToPixels.y, fPointObtain);
            if (fPointObtain.x == -10000.0f && fPointObtain.y == -10000.0f) {
                GLMapState gLMapState = (GLMapState) this.f2357f.getNewMapState(this.f2271F);
                gLMapState.setCameraDegree(0.0f);
                gLMapState.recalculate();
                gLMapState.p20ToScreenPoint(pointLatLongToPixels.x, pointLatLongToPixels.y, fPointObtain);
                gLMapState.recycle();
            }
            iPoint.x = (int) fPointObtain.x;
            iPoint.y = (int) fPointObtain.y;
            fPointObtain.recycle();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void getPixel2Geo(int i, int i2, IPoint iPoint) {
        GLMapEngine gLMapEngine;
        GLMapState mapState;
        if (this.f2272G.get() || !this.f2341aw || (gLMapEngine = this.f2357f) == null || (mapState = gLMapEngine.getMapState(this.f2271F)) == null) {
            return;
        }
        mapState.screenToP20Point(i, i2, iPoint);
    }

    /* JADX INFO: renamed from: a */
    private void m3233a(int i, int i2, FPoint fPoint) {
        GLMapEngine gLMapEngine;
        GLMapState mapState;
        if (this.f2272G.get() || !this.f2341aw || (gLMapEngine = this.f2357f) == null || (mapState = gLMapEngine.getMapState(this.f2271F)) == null) {
            return;
        }
        mapState.p20ToScreenPoint(i, i2, fPoint);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void redrawInfoWindow() {
        if (!this.f2272G.get() && this.f2341aw) {
            this.f2361j.sendEmptyMessage(18);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showZoomControlsEnabled(boolean z) {
        InterfaceC0610ej interfaceC0610ej;
        if (this.f2272G.get() || (interfaceC0610ej = this.f2268C) == null) {
            return;
        }
        interfaceC0610ej.mo1692b(Boolean.valueOf(z));
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showIndoorSwitchControlsEnabled(boolean z) {
        InterfaceC0610ej interfaceC0610ej;
        if (this.f2272G.get() || (interfaceC0610ej = this.f2268C) == null) {
            return;
        }
        interfaceC0610ej.mo1686a(Boolean.valueOf(z));
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showMyLocationButtonEnabled(boolean z) {
        InterfaceC0610ej interfaceC0610ej;
        if (this.f2272G.get() || (interfaceC0610ej = this.f2268C) == null) {
            return;
        }
        interfaceC0610ej.mo1696c(Boolean.valueOf(z));
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showCompassEnabled(boolean z) {
        InterfaceC0610ej interfaceC0610ej;
        if (this.f2272G.get() || (interfaceC0610ej = this.f2268C) == null) {
            return;
        }
        interfaceC0610ej.mo1699d(Boolean.valueOf(z));
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showScaleEnabled(boolean z) {
        InterfaceC0610ej interfaceC0610ej;
        if (this.f2272G.get() || (interfaceC0610ej = this.f2268C) == null) {
            return;
        }
        interfaceC0610ej.mo1702e(Boolean.valueOf(z));
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setZoomPosition(int i) {
        InterfaceC0610ej interfaceC0610ej;
        if (this.f2272G.get() || (interfaceC0610ej = this.f2268C) == null) {
            return;
        }
        interfaceC0610ej.mo1688a(Integer.valueOf(i));
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final LatLngBounds getMapBounds(LatLng latLng, float f, float f2, float f3) {
        int mapWidth = getMapWidth();
        int mapHeight = getMapHeight();
        if (mapWidth <= 0 || mapHeight <= 0 || this.f2272G.get()) {
            return null;
        }
        float fM1518a = C0598dy.m1518a(this.f2345b, f);
        GLMapState gLMapState = new GLMapState(this.f2271F, this.f2357f.getNativeInstance());
        if (latLng != null) {
            IPoint iPointObtain = IPoint.obtain();
            latlon2Geo(latLng.latitude, latLng.longitude, iPointObtain);
            gLMapState.setCameraDegree(f3);
            gLMapState.setMapAngle(f2);
            gLMapState.setMapGeoCenter(iPointObtain.x, iPointObtain.y);
            gLMapState.setMapZoomer(fM1518a);
            gLMapState.recalculate();
            iPointObtain.recycle();
        }
        DPoint dPointObtain = DPoint.obtain();
        m3237a(gLMapState, 0, 0, dPointObtain);
        LatLng latLng2 = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x, false);
        m3237a(gLMapState, mapWidth, mapHeight, dPointObtain);
        LatLng latLng3 = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x, false);
        dPointObtain.recycle();
        gLMapState.recycle();
        return LatLngBounds.builder().include(latLng3).include(latLng2).build();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void onResume() {
        try {
            this.f2332an.setRenderFps(15.0f);
            this.f2267B.setRenderMode(0);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            if (iGlOverlayLayer != null) {
                iGlOverlayLayer.setFlingState(true);
            }
            C0559cm c0559cm = this.f2276K;
            if (c0559cm != null) {
                c0559cm.m1251b();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void onPause() {
        m3262f();
        IGlOverlayLayer iGlOverlayLayer = this.f2269D;
        if (iGlOverlayLayer != null) {
            iGlOverlayLayer.setFlingState(false);
        }
    }

    /* JADX INFO: renamed from: f */
    private void m3262f() {
        GLMapState gLMapState;
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine == null || (gLMapState = (GLMapState) gLMapEngine.getNewMapState(this.f2271F)) == null) {
            return;
        }
        IPoint iPointObtain = IPoint.obtain();
        gLMapState.recalculate();
        gLMapState.getMapGeoCenter(iPointObtain);
        this.f2345b.setSX(iPointObtain.x);
        this.f2345b.setSY(iPointObtain.y);
        this.f2345b.setSZ(gLMapState.getMapZoomer());
        this.f2345b.setSC(gLMapState.getCameraDegree());
        this.f2345b.setSR(gLMapState.getMapAngle());
        gLMapState.recycle();
        iPointObtain.recycle();
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:45:0x00ae -> B:58:0x00b1). Please report as a decompilation issue!!! */
    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.f2273H || !this.f2341aw || !this.f2338at) {
            return false;
        }
        this.f2350be.mGestureState = 3;
        this.f2350be.mGestureType = 8;
        this.f2350be.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
        getEngineIDWithGestureInfo(this.f2350be);
        m3281l();
        int action = motionEvent.getAction() & 255;
        if (action == 0) {
            m3283m();
            m3254d();
        } else if (action == 1) {
            m3258e();
        }
        if (motionEvent.getAction() == 2 && this.f2278M) {
            try {
                m3234a(motionEvent);
            } catch (Throwable th) {
                C0759jx.m2895c(th, "AMapDelegateImp", "onDragMarker");
                th.printStackTrace();
            }
            return true;
        }
        if (motionEvent.getAction() == 2 && this.f2279N) {
            try {
                m3246b(motionEvent);
            } catch (Throwable th2) {
                C0759jx.m2895c(th2, "AMapDelegateImp", "onDragGLTF");
                th2.printStackTrace();
            }
            return true;
        }
        if (this.f2334ap) {
            try {
                List listM3644a = this.f2372u.m3644a(AMap.SignleClickInterceptorListener.class.hashCode());
                if (listM3644a == null || listM3644a.size() <= 0 || !((AMap.SignleClickInterceptorListener) listM3644a.get(0)).isInterceptorSignleClick(motionEvent)) {
                    this.f2333ao.m798a(motionEvent);
                }
            } catch (Throwable th3) {
                th3.printStackTrace();
            }
        }
        try {
            List listM3644a2 = this.f2372u.m3644a(AMap.OnMapTouchListener.class.hashCode());
            if (listM3644a2 != null && listM3644a2.size() > 0) {
                this.f2361j.removeMessages(14);
                Message messageObtainMessage = this.f2361j.obtainMessage();
                messageObtainMessage.what = 14;
                messageObtainMessage.obj = MotionEvent.obtain(motionEvent);
                messageObtainMessage.sendToTarget();
            }
        } catch (Throwable unused) {
        }
        return true;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void pixel2Map(int i, int i2, PointF pointF) {
        if (!this.f2341aw || this.f2273H || this.f2357f == null) {
            return;
        }
        IPoint iPointObtain = IPoint.obtain();
        getPixel2Geo(i, i2, iPointObtain);
        pointF.x = iPointObtain.x - ((float) this.f2345b.getSX());
        pointF.y = iPointObtain.y - ((float) this.f2345b.getSY());
        iPointObtain.recycle();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void map2Geo(float f, float f2, IPoint iPoint) {
        double d2 = f;
        double sx = this.f2345b.getSX();
        Double.isNaN(d2);
        iPoint.x = (int) (d2 + sx);
        double d3 = f2;
        double sy = this.f2345b.getSY();
        Double.isNaN(d3);
        iPoint.y = (int) (d3 + sy);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float toMapLenWithWin(int i) {
        GLMapEngine gLMapEngine;
        if (!this.f2341aw || this.f2273H || (gLMapEngine = this.f2357f) == null) {
            return 0.0f;
        }
        return gLMapEngine.getMapState(this.f2271F).getGLUnitWithWin(i);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final CameraPosition getCameraPositionPrj(boolean z) {
        LatLng latLngM3267g;
        try {
            if (this.f2345b == null) {
                return null;
            }
            if (this.f2341aw && !this.f2273H && this.f2357f != null) {
                if (z) {
                    DPoint dPointObtain = DPoint.obtain();
                    getPixel2LatLng(this.f2345b.getAnchorX(), this.f2345b.getAnchorY(), dPointObtain);
                    latLngM3267g = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x, false);
                    dPointObtain.recycle();
                } else {
                    latLngM3267g = m3267g();
                }
                return CameraPosition.builder().target(latLngM3267g).bearing(this.f2345b.getSR()).tilt(this.f2345b.getSC()).zoom(this.f2345b.getSZ()).build();
            }
            DPoint dPointObtain2 = DPoint.obtain();
            geo2Latlng((int) this.f2345b.getSX(), (int) this.f2345b.getSY(), dPointObtain2);
            LatLng latLng = new LatLng(dPointObtain2.f3975y, dPointObtain2.f3974x);
            dPointObtain2.recycle();
            return CameraPosition.builder().target(latLng).bearing(this.f2345b.getSR()).tilt(this.f2345b.getSC()).zoom(this.f2345b.getSZ()).build();
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: g */
    private LatLng m3267g() {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig == null) {
            return null;
        }
        DPoint dPointPixelsToLatLong = VirtualEarthProjection.pixelsToLatLong(mapConfig.getSX(), this.f2345b.getSY(), 20);
        LatLng latLng = new LatLng(dPointPixelsToLatLong.f3975y, dPointPixelsToLatLong.f3974x, false);
        dPointPixelsToLatLong.recycle();
        return latLng;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final Point getWaterMarkerPositon() {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            return interfaceC0610ej.mo1682a();
        }
        return new Point();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final View getGLMapView() {
        Object obj = this.f2267B;
        if (obj instanceof View) {
            return (View) obj;
        }
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean canShowIndoorSwitch() {
        C0514av c0514av;
        if (getZoomLevel() < 17.0f || (c0514av = this.f2354c) == null || c0514av.f301g == null) {
            return false;
        }
        FPoint fPointObtain = FPoint.obtain();
        m3233a(this.f2354c.f301g.x, this.f2354c.f301g.y, fPointObtain);
        return this.f2289X.contains((int) fPointObtain.x, (int) fPointObtain.y);
    }

    /* JADX INFO: renamed from: h */
    private synchronized void m3270h() {
        synchronized (this.f2328aj) {
            int size = this.f2328aj.size();
            for (int i = 0; i < size; i++) {
                this.f2328aj.get(i).m819a().recycle();
            }
            this.f2328aj.clear();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final int getLogoPosition() {
        try {
            return this.f2377z.getLogoPosition();
        } catch (RemoteException e) {
            C0759jx.m2895c(e, "AMapDelegateImp", "getLogoPosition");
            e.printStackTrace();
            return 0;
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setLogoPosition(int i) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            interfaceC0610ej.mo1693b(Integer.valueOf(i));
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setLogoBottomMargin(int i) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            interfaceC0610ej.mo1697c(Integer.valueOf(i));
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setLogoLeftMargin(int i) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            interfaceC0610ej.mo1700d(Integer.valueOf(i));
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getLogoMarginRate(int i) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            return interfaceC0610ej.mo1681a(i);
        }
        return 0.0f;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setLogoMarginRate(int i, float f) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            interfaceC0610ej.mo1689a(Integer.valueOf(i), Float.valueOf(f));
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void post(Runnable runnable) {
        IGLSurfaceView iGLSurfaceView = this.f2267B;
        if (iGLSurfaceView != null) {
            iGLSurfaceView.post(runnable);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void onLongPress(int i, MotionEvent motionEvent) {
        int i2 = 0;
        try {
            this.f2282Q = false;
            m3245b(i);
            BaseOverlay hitBaseOverlay = this.f2269D.getHitBaseOverlay(motionEvent, 1);
            if (hitBaseOverlay instanceof Marker) {
                this.f2280O = (Marker) hitBaseOverlay;
            }
            BaseOverlay hitBaseOverlay2 = this.f2269D.getHitBaseOverlay(motionEvent, 3);
            if (hitBaseOverlay2 instanceof GLTFOverlay) {
                this.f2281P = (GLTFOverlay) hitBaseOverlay2;
            }
            Marker marker = this.f2280O;
            if (marker != null && marker.isDraggable()) {
                LatLng position = this.f2280O.getPosition();
                if (position != null) {
                    IPoint iPointObtain = IPoint.obtain();
                    getLatLng2Pixel(position.latitude, position.longitude, iPointObtain);
                    iPointObtain.y -= 60;
                    DPoint dPointObtain = DPoint.obtain();
                    getPixel2LatLng(iPointObtain.x, iPointObtain.y, dPointObtain);
                    this.f2280O.setPosition(new LatLng(dPointObtain.f3975y, dPointObtain.f3974x));
                    this.f2269D.set2Top(this.f2280O.getId());
                    try {
                        List listM3644a = this.f2372u.m3644a(AMap.OnMarkerDragListener.class.hashCode());
                        if (listM3644a != null && listM3644a.size() > 0) {
                            synchronized (listM3644a) {
                                while (i2 < listM3644a.size()) {
                                    ((AMap.OnMarkerDragListener) listM3644a.get(i2)).onMarkerDragStart(this.f2280O);
                                    i2++;
                                }
                            }
                        }
                    } catch (Throwable th) {
                        C0759jx.m2895c(th, "AMapDelegateImp", "onMarkerDragStart");
                        th.printStackTrace();
                    }
                    this.f2278M = true;
                    iPointObtain.recycle();
                    dPointObtain.recycle();
                }
            } else {
                GLTFOverlay gLTFOverlay = this.f2281P;
                if (gLTFOverlay != null && gLTFOverlay.isDraggable()) {
                    LatLng latlng = this.f2281P.getLatlng();
                    if (latlng != null) {
                        IPoint iPointObtain2 = IPoint.obtain();
                        getLatLng2Pixel(latlng.latitude, latlng.longitude, iPointObtain2);
                        iPointObtain2.y -= 60;
                        DPoint dPointObtain2 = DPoint.obtain();
                        getPixel2LatLng(iPointObtain2.x, iPointObtain2.y, dPointObtain2);
                        this.f2281P.setLatLng(new LatLng(dPointObtain2.f3975y, dPointObtain2.f3974x));
                        this.f2269D.set2Top(this.f2281P.getId());
                        this.f2279N = true;
                        iPointObtain2.recycle();
                        dPointObtain2.recycle();
                    }
                } else {
                    List listM3644a2 = this.f2372u.m3644a(AMap.OnMapLongClickListener.class.hashCode());
                    if (listM3644a2 != null && listM3644a2.size() > 0) {
                        DPoint dPointObtain3 = DPoint.obtain();
                        getPixel2LatLng((int) motionEvent.getX(), (int) motionEvent.getY(), dPointObtain3);
                        synchronized (listM3644a2) {
                            while (i2 < listM3644a2.size()) {
                                ((AMap.OnMapLongClickListener) listM3644a2.get(i2)).onMapLongClick(new LatLng(dPointObtain3.f3975y, dPointObtain3.f3974x));
                                i2++;
                            }
                        }
                        this.f2283R = true;
                        dPointObtain3.recycle();
                    }
                }
            }
            this.f2332an.resetTickCount(30);
        } catch (Throwable th2) {
            C0759jx.m2895c(th2, "AMapDelegateImp", "onLongPress");
            th2.printStackTrace();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean onDoubleTap(int i, MotionEvent motionEvent) {
        if (!this.f2341aw) {
            return false;
        }
        m3241a((int) motionEvent.getX(), (int) motionEvent.getY());
        return false;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final boolean onSingleTapConfirmed(int i, MotionEvent motionEvent) {
        if (!this.f2341aw) {
            return false;
        }
        try {
            m3245b(i);
            if (m3272h(motionEvent) || m3260e(motionEvent) || m3269g(motionEvent)) {
                return true;
            }
            m3256d(motionEvent);
            if (m3264f(motionEvent)) {
                return true;
            }
            m3252c(motionEvent);
            return true;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "onSingleTapUp");
            th.printStackTrace();
            return true;
        }
    }

    /* JADX INFO: renamed from: c */
    private void m3252c(final MotionEvent motionEvent) {
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.9
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    C0816m.this.f2357f.addGestureSingleTapMessage(motionEvent.getX(), motionEvent.getY());
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: renamed from: a */
    private void m3229a(final double d2, final double d3) {
        this.f2361j.post(new Runnable() { // from class: com.amap.api.col.3sl.m.10
            @Override // java.lang.Runnable
            public final void run() {
                Message messageObtain = Message.obtain();
                messageObtain.what = 19;
                messageObtain.arg1 = (int) d2;
                messageObtain.arg2 = (int) d3;
                C0816m.this.f2361j.sendMessage(messageObtain);
            }
        });
    }

    /* JADX INFO: renamed from: d */
    private boolean m3256d(MotionEvent motionEvent) {
        try {
            List listM3644a = this.f2372u.m3644a(AMap.OnPolylineClickListener.class.hashCode());
            if (listM3644a != null && listM3644a.size() > 0) {
                DPoint dPointObtain = DPoint.obtain();
                getPixel2LatLng((int) motionEvent.getX(), (int) motionEvent.getY(), dPointObtain);
                LatLng latLng = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x);
                dPointObtain.recycle();
                Polyline hitOverlay = this.f2269D.getHitOverlay(latLng, 2);
                if (hitOverlay != null) {
                    synchronized (listM3644a) {
                        Iterator it = listM3644a.iterator();
                        while (it.hasNext()) {
                            ((AMap.OnPolylineClickListener) it.next()).onPolylineClick(hitOverlay);
                        }
                    }
                    return false;
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    /* JADX INFO: renamed from: e */
    private boolean m3260e(MotionEvent motionEvent) throws RemoteException {
        LatLng position;
        DPoint dPointObtain = DPoint.obtain();
        getPixel2LatLng((int) motionEvent.getX(), (int) motionEvent.getY(), dPointObtain);
        LatLng latLng = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x);
        dPointObtain.recycle();
        boolean z = true;
        BaseOverlay hitBaseOverlay = this.f2269D.getHitBaseOverlay(latLng, 1);
        if ((hitBaseOverlay instanceof Marker) && ((Marker) hitBaseOverlay).getId().contains("MARKER")) {
            try {
                Marker marker = (Marker) hitBaseOverlay;
                this.f2269D.set2Top(marker.getId());
                List listM3644a = this.f2372u.m3644a(AMap.OnMarkerClickListener.class.hashCode());
                if (listM3644a != null && listM3644a.size() > 0) {
                    synchronized (listM3644a) {
                        if (listM3644a.size() == 1) {
                            boolean zOnMarkerClick = ((AMap.OnMarkerClickListener) listM3644a.get(0)).onMarkerClick(marker);
                            if (zOnMarkerClick) {
                                return true;
                            }
                            z = zOnMarkerClick;
                        } else {
                            Iterator it = listM3644a.iterator();
                            boolean zOnMarkerClick2 = false;
                            while (it.hasNext()) {
                                zOnMarkerClick2 |= ((AMap.OnMarkerClickListener) it.next()).onMarkerClick(marker);
                            }
                            if (zOnMarkerClick2) {
                                return true;
                            }
                            z = zOnMarkerClick2;
                        }
                    }
                }
                this.f2269D.showInfoWindow(marker.getId());
                if (!marker.isViewMode() && (position = marker.getPosition()) != null) {
                    IPoint iPointObtain = IPoint.obtain();
                    latlon2Geo(position.latitude, position.longitude, iPointObtain);
                    moveCamera(C0505am.m844a(iPointObtain));
                }
                return z;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "AMapDelegateImp", "onMarkerTap");
                th.printStackTrace();
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: f */
    private boolean m3264f(MotionEvent motionEvent) {
        DPoint dPointObtain = DPoint.obtain();
        getPixel2LatLng((int) motionEvent.getX(), (int) motionEvent.getY(), dPointObtain);
        LatLng latLng = new LatLng(dPointObtain.f3975y, dPointObtain.f3974x);
        dPointObtain.recycle();
        BaseOverlay hitBaseOverlay = this.f2269D.getHitBaseOverlay(latLng, 3);
        if (!(hitBaseOverlay instanceof GLTFOverlay)) {
            return false;
        }
        GLTFOverlay gLTFOverlay = (GLTFOverlay) hitBaseOverlay;
        if (!gLTFOverlay.isClickable()) {
            return false;
        }
        try {
            this.f2269D.set2Top(gLTFOverlay.getId());
            gLTFOverlay.tapClick();
            return true;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "onGLTFTap");
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: g */
    private boolean m3269g(MotionEvent motionEvent) {
        if (this.f2269D != null && this.f2299aG != null) {
            DPoint dPointObtain = DPoint.obtain();
            if (this.f2357f != null) {
                getPixel2LatLng((int) motionEvent.getX(), (int) motionEvent.getY(), dPointObtain);
                MultiPointItem multiPointItem = this.f2269D.getMultiPointItem(new LatLng(dPointObtain.f3975y, dPointObtain.f3974x));
                if (multiPointItem == null) {
                    return false;
                }
                boolean zOnPointClick = this.f2299aG.onPointClick(multiPointItem);
                dPointObtain.recycle();
                return zOnPointClick;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: h */
    private boolean m3272h(MotionEvent motionEvent) throws RemoteException {
        try {
            List listM3644a = this.f2372u.m3644a(AMap.OnInfoWindowClickListener.class.hashCode());
            BaseOverlay baseOverlayM926a = this.f2374w.m926a(motionEvent);
            if (baseOverlayM926a != null && (baseOverlayM926a instanceof Marker)) {
                synchronized (listM3644a) {
                    for (int i = 0; i < listM3644a.size(); i++) {
                        ((AMap.OnInfoWindowClickListener) listM3644a.get(i)).onInfoWindowClick((Marker) baseOverlayM926a);
                    }
                }
                return true;
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void drawFrame(GL10 gl10) {
        if (this.f2272G.get() || this.f2357f == null || EGL14.eglGetCurrentContext() == EGL14.EGL_NO_CONTEXT) {
            return;
        }
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null && !mapConfig.isMapEnable()) {
            GLES20.glClear(16640);
            return;
        }
        m3230a(this.f2271F);
        this.f2357f.renderAMap();
        this.f2357f.pushRendererState();
        this.f2361j.sendEmptyMessage(30);
        C0789l c0789l = this.f2300aH;
        if (c0789l != null) {
            c0789l.m3149a();
        }
        m3274i();
        m3279k();
        if (!this.f2343ay) {
            this.f2343ay = true;
        }
        this.f2357f.popRendererState();
        if (C0589dp.m1456a()) {
            try {
                if (this.f2267B instanceof C0875p) {
                    if (this.f2355d == null) {
                        this.f2355d = new C0589dp();
                    }
                    this.f2355d.m1464e();
                    if (!this.f2355d.m1465f() || this.f2355d.m1463d()) {
                        return;
                    }
                    if (this.f2355d.m1462a(((C0875p) this.f2267B).getBitmap())) {
                        if (C0589dp.m1458b()) {
                            removecache();
                        }
                        if (C0589dp.m1460c()) {
                            C0589dp.m1461g();
                        }
                        C0601ea.m1616b(C0599dz.f721g, "pure screen: found pure check");
                    }
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "AMapDelegateImp", "PureScreenCheckTool.checkBlackScreen");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3230a(int i) {
        int i2 = this.f2327ai;
        if (i2 != -1) {
            this.f2332an.setRenderFps(i2);
            resetRenderTime();
        } else if (this.f2357f.isInMapAction(i) || this.f2339au) {
            this.f2332an.setRenderFps(40.0f);
        } else if (this.f2357f.isInMapAnimation(i) || this.f2269D.isGLTFAnimated()) {
            this.f2332an.setRenderFps(30.0f);
            this.f2332an.resetTickCount(15);
        } else {
            this.f2332an.setRenderFps(15.0f);
        }
        if (this.f2345b.isWorldMapEnable() != MapsInitializer.isLoadWorldGridMap()) {
            m3299b();
            this.f2345b.setWorldMapEnable(MapsInitializer.isLoadWorldGridMap());
        }
    }

    /* JADX INFO: renamed from: i */
    private void m3274i() {
        if (this.f2286U > 0) {
            boolean zCanStopMapRender = this.f2357f.canStopMapRender(this.f2271F);
            if (!zCanStopMapRender) {
                int i = this.f2286U - 1;
                this.f2286U = i;
                if (i > 0) {
                    this.f2357f.renderAMap();
                    return;
                }
            }
            this.f2286U = 0;
            Message messageObtainMessage = this.f2361j.obtainMessage(15, this.f2357f.getScreenShot(this.f2271F, 0, 0, getMapWidth(), getMapHeight()));
            messageObtainMessage.arg1 = zCanStopMapRender ? 1 : 0;
            messageObtainMessage.sendToTarget();
        }
    }

    /* JADX INFO: renamed from: j */
    private void m3277j() {
        GLMapState mapState;
        List listM3644a;
        List listM3644a2;
        List listM3644a3;
        if (this.f2272G.get() || (mapState = this.f2357f.getMapState(this.f2271F)) == null) {
            return;
        }
        mapState.getViewMatrix(this.f2345b.getViewMatrix());
        mapState.getProjectionMatrix(this.f2345b.getProjectionMatrix());
        this.f2345b.updateFinalMatrix();
        DPoint mapGeoCenter = mapState.getMapGeoCenter();
        this.f2345b.setSX(mapGeoCenter.f3974x);
        this.f2345b.setSY(mapGeoCenter.f3975y);
        this.f2345b.setSZ(mapState.getMapZoomer());
        this.f2345b.setSC(mapState.getCameraDegree());
        this.f2345b.setSR(mapState.getMapAngle());
        this.f2345b.setSkyHeight(mapState.getSkyHeight());
        if (this.f2345b.isMapStateChange()) {
            DPoint dPointPixelsToLatLong = VirtualEarthProjection.pixelsToLatLong(mapGeoCenter.f3974x, mapGeoCenter.f3975y, 20);
            CameraPosition cameraPosition = new CameraPosition(new LatLng(dPointPixelsToLatLong.f3975y, dPointPixelsToLatLong.f3974x, false), this.f2345b.getSZ(), this.f2345b.getSC(), this.f2345b.getSR());
            dPointPixelsToLatLong.recycle();
            Message messageObtainMessage = this.f2361j.obtainMessage();
            messageObtainMessage.what = 10;
            messageObtainMessage.obj = cameraPosition;
            this.f2361j.sendMessage(messageObtainMessage);
            this.f2340av = true;
            redrawInfoWindow();
            try {
                if (this.f2377z.isZoomControlsEnabled() && this.f2345b.isNeedUpdateZoomControllerState() && (listM3644a3 = this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) != null && listM3644a3.size() > 0) {
                    synchronized (listM3644a3) {
                        for (int i = 0; i < listM3644a3.size(); i++) {
                            ((AMapWidgetListener) listM3644a3.get(i)).invalidateZoomController(this.f2345b.getSZ());
                        }
                    }
                }
                if (this.f2345b.getChangeGridRatio() != 1.0d) {
                    m3299b();
                }
                if (this.f2377z.isCompassEnabled() && ((this.f2345b.isTiltChanged() || this.f2345b.isBearingChanged()) && (listM3644a2 = this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) != null && listM3644a2.size() > 0)) {
                    synchronized (listM3644a2) {
                        for (int i2 = 0; i2 < listM3644a2.size(); i2++) {
                            ((AMapWidgetListener) listM3644a2.get(i2)).invalidateCompassView();
                        }
                    }
                }
                if (!this.f2377z.isScaleControlsEnabled() || (listM3644a = this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) == null || listM3644a.size() <= 0) {
                    return;
                }
                synchronized (listM3644a) {
                    for (int i3 = 0; i3 < listM3644a.size(); i3++) {
                        ((AMapWidgetListener) listM3644a.get(i3)).invalidateScaleView();
                    }
                }
                return;
            } catch (Throwable th) {
                th.printStackTrace();
                return;
            }
        }
        if (!this.f2339au && this.f2357f.getAnimateionsCount() == 0 && this.f2357f.getStateMessageCount() == 0) {
            onChangeFinish();
        }
    }

    /* JADX INFO: renamed from: k */
    private void m3279k() {
        if (!this.f2275J) {
            this.f2361j.sendEmptyMessage(16);
            this.f2275J = true;
            m3299b();
        }
        long j = this.f2351bf;
        if (j < 2) {
            this.f2351bf = j + 1;
            return;
        }
        final C0605ee c0605eeMo1698d = this.f2268C.mo1698d();
        if (c0605eeMo1698d == null || c0605eeMo1698d.getVisibility() == 8) {
            return;
        }
        C0595dv.m1490a(this.f2356e, System.currentTimeMillis() - this.f2301aI);
        this.f2361j.post(new Runnable() { // from class: com.amap.api.col.3sl.m.12
            @Override // java.lang.Runnable
            public final void run() {
                if (C0816m.this.f2273H) {
                    return;
                }
                try {
                    if (C0816m.this.f2354c != null) {
                        C0816m c0816m = C0816m.this;
                        c0816m.setIndoorBuildingInfo(c0816m.f2354c);
                    }
                } catch (Throwable th) {
                    th.printStackTrace();
                }
                c0605eeMo1698d.m1625a();
            }
        });
        this.f2357f.setStyleChangeGradualEnable(this.f2271F, true);
    }

    /* JADX INFO: renamed from: b */
    final void m3299b() {
        this.f2361j.obtainMessage(17, 1, 0).sendToTarget();
    }

    /* JADX INFO: renamed from: b */
    private void m3245b(final int i) {
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.13
            @Override // java.lang.Runnable
            public final void run() {
                if (!C0816m.this.f2341aw || C0816m.this.f2357f == null) {
                    return;
                }
                C0816m.this.f2357f.setHighlightSubwayEnable(i, false);
            }
        });
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getMapAngle(int i) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            return mapConfig.getSR();
        }
        return 0.0f;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void getGeoCenter(int i, IPoint iPoint) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            iPoint.x = (int) mapConfig.getSX();
            iPoint.y = (int) this.f2345b.getSY();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getCameraDegree(int i) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            return mapConfig.getSC();
        }
        return 0.0f;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void addGestureMapMessage(int i, AbstractGestureMapMessage abstractGestureMapMessage) {
        if (!this.f2341aw || this.f2357f == null) {
            return;
        }
        try {
            abstractGestureMapMessage.isUseAnchor = this.f2274I;
            abstractGestureMapMessage.anchorX = this.f2345b.getAnchorX();
            abstractGestureMapMessage.anchorY = this.f2345b.getAnchorY();
            this.f2357f.addGestureMessage(i, abstractGestureMapMessage, this.f2377z.isGestureScaleByMapCenter(), this.f2345b.getAnchorX(), this.f2345b.getAnchorY());
        } catch (RemoteException unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    private void m3251c(int i) {
        if (this.f2339au) {
            this.f2339au = false;
        }
        GLMapRender gLMapRender = this.f2332an;
        if (gLMapRender != null) {
            gLMapRender.renderPause();
        }
        m3263f(i);
    }

    /* JADX INFO: renamed from: d */
    private void m3255d(int i) {
        m3263f(i);
        GLMapRender gLMapRender = this.f2332an;
        if (gLMapRender != null) {
            gLMapRender.renderResume();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void resetRenderTimeLongLong() {
        GLMapRender gLMapRender = this.f2332an;
        if (gLMapRender != null) {
            gLMapRender.resetTickCount(30);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void resetRenderTime() {
        GLMapRender gLMapRender = this.f2332an;
        if (gLMapRender != null) {
            gLMapRender.resetTickCount(2);
        }
    }

    /* JADX INFO: renamed from: l */
    private void m3281l() {
        GLMapRender gLMapRender = this.f2332an;
        if (gLMapRender != null) {
            gLMapRender.resetTickCount(2);
        }
    }

    /* JADX INFO: renamed from: m */
    private void m3283m() {
        GLMapRender gLMapRender;
        if (!this.f2341aw || (gLMapRender = this.f2332an) == null || gLMapRender.isRenderPause()) {
            return;
        }
        requestRender();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void requestRender() {
        GLMapRender gLMapRender = this.f2332an;
        if (gLMapRender == null || gLMapRender.isRenderPause()) {
            return;
        }
        this.f2267B.requestRender();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void changeMapLogo(int i, boolean z) {
        if (this.f2272G.get()) {
            return;
        }
        try {
            List listM3644a = this.f2372u.m3644a(AMapWidgetListener.class.hashCode());
            if (listM3644a == null || listM3644a.size() <= 0) {
                return;
            }
            this.f2268C.mo1706g(Boolean.valueOf(!z));
        } catch (Throwable unused) {
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getRenderMode() {
        return this.f2267B.getRenderMode();
    }

    /* JADX INFO: renamed from: n */
    private void m3284n() {
        if (this.f2322ad) {
            return;
        }
        try {
            this.f2319aa.setName("AuthThread");
            this.f2319aa.start();
            this.f2322ad = true;
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: o */
    private void m3286o() {
        if (this.f2323ae) {
            return;
        }
        try {
            if (this.f2320ab == null) {
                this.f2320ab = new C0878s(this.f2356e, this);
            }
            this.f2320ab.setName("AuthProThread");
            this.f2320ab.start();
            this.f2323ae = true;
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m3296a(int i, int i2, int i3) {
        m3232a(i, i2, i3, false, null);
    }

    /* JADX INFO: renamed from: a */
    private synchronized void m3232a(final int i, final int i2, final int i3, final boolean z, final StyleItem[] styleItemArr) {
        if (this.f2342ax && this.f2341aw && this.f2292a) {
            m3259e(i3);
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.14
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        C0816m.this.f2357f.setMapModeAndStyle(i, i2, i3, z, styleItemArr);
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            });
        } else {
            this.f2304aL.f2463f = i;
            this.f2304aL.f2461d = i2;
            this.f2304aL.f2462e = i3;
            this.f2304aL.f2459b = true;
        }
    }

    /* JADX INFO: renamed from: e */
    private void m3259e(int i) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            if (i == 0) {
                if (interfaceC0610ej.mo1694b()) {
                    this.f2268C.mo1706g(Boolean.FALSE);
                    this.f2268C.mo1695c();
                    return;
                }
                return;
            }
            if (interfaceC0610ej.mo1694b()) {
                return;
            }
            this.f2268C.mo1706g(Boolean.TRUE);
            this.f2268C.mo1695c();
        }
    }

    /* JADX INFO: renamed from: f */
    private void m3263f(final int i) {
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.15
            @Override // java.lang.Runnable
            public final void run() {
                try {
                    C0816m.this.f2357f.clearAllMessages(i);
                    C0816m.this.f2357f.clearAnimations(i, true);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: renamed from: a */
    public final void m3297a(final int i, final boolean z) {
        if (this.f2341aw && this.f2342ax) {
            resetRenderTime();
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.16
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        C0816m.this.f2357f.setBuildingEnable(i, z);
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            });
        } else {
            this.f2306aN.f2460c = z;
            this.f2306aN.f2459b = true;
            this.f2306aN.f2463f = i;
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m3300b(final int i, final boolean z) {
        if (this.f2341aw && this.f2342ax) {
            resetRenderTime();
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.17
                @Override // java.lang.Runnable
                public final void run() {
                    if (C0816m.this.f2357f != null) {
                        if (z) {
                            C0816m.this.f2357f.setAllContentEnable(i, true);
                        } else {
                            C0816m.this.f2357f.setAllContentEnable(i, false);
                        }
                        C0816m.this.f2357f.setSimple3DEnable(i, false);
                    }
                }
            });
        } else {
            this.f2313aU.f2460c = z;
            this.f2313aU.f2459b = true;
            this.f2313aU.f2463f = i;
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m3302c(final int i, final boolean z) {
        if (this.f2341aw && this.f2342ax) {
            resetRenderTime();
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.18
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        if (z) {
                            C0816m.this.f2357f.setBuildingTextureEnable(i, true);
                        } else {
                            C0816m.this.f2357f.setBuildingTextureEnable(i, false);
                        }
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            });
        } else {
            this.f2316aX.f2460c = z;
            this.f2316aX.f2459b = true;
            this.f2316aX.f2463f = i;
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final synchronized void createSurface(int i, GL10 gl10, EGLConfig eGLConfig) {
        C0601ea.m1609a(C0599dz.f717c, "createSurface");
        this.f2301aI = System.currentTimeMillis();
        int i2 = this.f2290Y;
        if (i2 == 3 || i2 == 6) {
            this.f2268C.mo1698d().m1626a(C0605ee.f760b);
        } else {
            this.f2268C.mo1698d().m1626a(C0605ee.f759a);
        }
        this.f2342ax = false;
        this.f2358g = this.f2267B.getWidth();
        this.f2359h = this.f2267B.getHeight();
        this.f2344az = false;
        try {
            AeUtil.loadLib(this.f2356e);
            C0601ea.m1609a(C0599dz.f717c, "load lib complete");
            AeUtil.initCrashHandle(this.f2356e);
            GLMapEngine.InitParam initParamInitResource = AeUtil.initResource(this.f2356e);
            C0601ea.m1609a(C0599dz.f717c, "load res complete");
            this.f2357f.createAMapInstance(initParamInitResource);
            C0601ea.m1609a(C0599dz.f717c, "create engine complete");
            this.f2298aF = new C0564cr();
            C0601ea.m1609a(C0599dz.f717c, "init shader complete");
            C1134b c1134b = this.f2317aY;
            if (c1134b != null) {
                c1134b.m4774i();
            }
            this.f2341aw = true;
            this.f2363l = gl10.glGetString(7937);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            C0759jx.m2895c(th, "AMapDElegateImp", "createSurface");
            C0601ea.m1616b(C0599dz.f717c, "createSurface failed " + th.getMessage());
            C0595dv.m1495b(this.f2356e, "init failed:" + th.getMessage());
        }
        if (C0725iq.m2596a(this.f2356e, C0598dy.m1529a()).f1681a == C0725iq.c.SuccessCode) {
            m3284n();
        }
        if (MapsInitializer.isTerrainEnable() && this.f2321ac == null) {
            C0882w c0882w = new C0882w(this.f2356e, this);
            this.f2321ac = c0882w;
            c0882w.m3692a(0L);
        }
        CustomRenderer customRenderer = this.f2325ag;
        if (customRenderer != null) {
            customRenderer.onSurfaceCreated(gl10, eGLConfig);
        }
        C1134b c1134b2 = this.f2317aY;
        if (c1134b2 != null) {
            c1134b2.m4768c();
        }
        this.f2269D.onCreateAMapInstance();
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void changeSurface(int i, GL10 gl10, int i2, int i3) {
        WindowManager windowManager;
        C0601ea.m1609a(C0599dz.f717c, "changeSurface " + i2 + Operators.SPACE_STR + i3);
        this.f2344az = false;
        if (!this.f2341aw) {
            createSurface(i, gl10, null);
        }
        C0493aa c0493aa = this.f2333ao;
        if (c0493aa != null && this.f2356e != null && ((this.f2358g != c0493aa.m799b() || this.f2359h != this.f2333ao.m800c()) && (windowManager = (WindowManager) this.f2356e.getSystemService("window")) != null)) {
            Display defaultDisplay = windowManager.getDefaultDisplay();
            DisplayMetrics displayMetrics = new DisplayMetrics();
            if (defaultDisplay != null) {
                defaultDisplay.getRealMetrics(displayMetrics);
                this.f2333ao.m796a(displayMetrics.widthPixels, displayMetrics.heightPixels);
            }
        }
        this.f2358g = i2;
        this.f2359h = i3;
        this.f2289X = new Rect(0, 0, i2, i3);
        this.f2271F = m3227a(i, new Rect(0, 0, this.f2358g, this.f2359h), this.f2358g, this.f2359h);
        C0601ea.m1609a(C0599dz.f717c, "create engine with frame complete");
        if (!this.f2342ax) {
            MapConfig mapConfig = this.f2345b;
            if (mapConfig != null) {
                mapConfig.setMapZoomScale(this.f2336ar);
                this.f2345b.setMapWidth(i2);
                this.f2345b.setMapHeight(i3);
            }
            this.f2357f.setIndoorEnable(this.f2271F, false);
            this.f2357f.setSimple3DEnable(this.f2271F, false);
            this.f2357f.setStyleChangeGradualEnable(this.f2271F, false);
            this.f2357f.initMapOpenLayer("{\"bounds\" : [{\"x2\" : 235405312,\"x1\" : 188874751,\"y2\" : 85065727,\"y1\" : 122421247}],\"sublyr\" : [{\"type\" : 4,\"sid\" : 9000006,\"zlevel\" : 2}],\"id\" : 9006,\"minzoom\" : 6,\"update_period\" : 90,\"maxzoom\" : 20,\"cachemode\" : 2,\"url\" : \"http://mpsapi.amap.com/ws/mps/lyrdata/ugc/\"}");
            GLMapEngine.InitParam initParam = new GLMapEngine.InitParam();
            AeUtil.initIntersectionRes(this.f2356e, initParam);
            this.f2357f.setVectorOverlayPath(initParam.mIntersectionResPath);
        }
        synchronized (this) {
            this.f2342ax = true;
        }
        if (!this.f2274I) {
            this.f2345b.setAnchorX(i2 >> 1);
            this.f2345b.setAnchorY(i3 >> 1);
        } else {
            this.f2345b.setAnchorX(Math.max(1, Math.min(this.f2295aC, i2 - 1)));
            this.f2345b.setAnchorY(Math.max(1, Math.min(this.f2296aD, i3 - 1)));
        }
        this.f2357f.setProjectionCenter(this.f2271F, this.f2345b.getAnchorX(), this.f2345b.getAnchorY());
        this.f2292a = true;
        if (this.f2313aU.f2459b) {
            this.f2313aU.run();
        }
        if (this.f2304aL.f2459b) {
            this.f2304aL.run();
        }
        if (this.f2305aM.f2459b) {
            this.f2305aM.run();
        }
        if (this.f2302aJ.f2459b) {
            this.f2302aJ.run();
        }
        if (this.f2306aN.f2459b) {
            this.f2306aN.run();
        }
        if (this.f2316aX.f2459b) {
            this.f2316aX.run();
        }
        if (this.f2307aO.f2459b) {
            this.f2307aO.run();
        }
        if (this.f2308aP.f2459b) {
            this.f2308aP.run();
        }
        if (this.f2309aQ.f2459b) {
            this.f2309aQ.run();
        }
        if (this.f2314aV.f2459b) {
            this.f2314aV.run();
        }
        if (this.f2303aK.f2459b) {
            this.f2303aK.run();
        }
        if (this.f2310aR.f2459b) {
            this.f2310aR.run();
        }
        a aVar = this.f2311aS;
        if (aVar != null) {
            aVar.run();
        }
        a aVar2 = this.f2312aT;
        if (aVar2 != null) {
            aVar2.run();
        }
        CustomRenderer customRenderer = this.f2325ag;
        if (customRenderer != null) {
            customRenderer.onSurfaceChanged(gl10, i2, i3);
        }
        C1134b c1134b = this.f2317aY;
        if (c1134b != null) {
            c1134b.m4769d();
        }
        Handler handler = this.f2361j;
        if (handler != null) {
            handler.post(this.f2315aW);
        }
        redrawInfoWindow();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void destroySurface(int i) {
        this.f2293aA.lock();
        try {
            if (this.f2341aw) {
                EGL14.eglGetCurrentContext();
                EGLContext eGLContext = EGL14.EGL_NO_CONTEXT;
                m3293r();
                GLMapEngine gLMapEngine = this.f2357f;
                if (gLMapEngine != null) {
                    if (gLMapEngine.getOverlayBundle(this.f2271F) != null) {
                        this.f2357f.getOverlayBundle(this.f2271F).removeAll(true);
                    }
                    this.f2357f.destroyAMapEngine();
                    this.f2357f = null;
                    int i2 = this.f2349bd;
                    if (i2 > 0) {
                        C0595dv.m1487a(this.f2356e, i2);
                    }
                    C0601ea.m1609a(C0599dz.f717c, "destroy engine complete");
                }
                C1134b c1134b = this.f2317aY;
                if (c1134b != null) {
                    c1134b.m4771f();
                }
            }
            this.f2341aw = false;
            this.f2342ax = false;
            this.f2344az = false;
        } finally {
            try {
            } finally {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private int m3227a(int i, Rect rect, int i2, int i3) {
        int engineIDWithType;
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine == null || i < 0) {
            engineIDWithType = 0;
        } else {
            engineIDWithType = gLMapEngine.getEngineIDWithType(i);
            if (!this.f2357f.isEngineCreated(engineIDWithType)) {
                int i4 = this.f2356e.getResources().getDisplayMetrics().densityDpi;
                float f = this.f2356e.getResources().getDisplayMetrics().density;
                NativeTextGenerate.getInstance().setDensity(f);
                GLMapEngine.MapViewInitParam mapViewInitParam = new GLMapEngine.MapViewInitParam();
                mapViewInitParam.engineId = engineIDWithType;
                mapViewInitParam.f4411x = rect.left;
                mapViewInitParam.f4412y = rect.top;
                mapViewInitParam.width = rect.width();
                mapViewInitParam.height = rect.height();
                mapViewInitParam.screenWidth = i2;
                mapViewInitParam.screenHeight = i3;
                mapViewInitParam.screenScale = f;
                mapViewInitParam.textScale = this.f2337as * f;
                mapViewInitParam.mapZoomScale = this.f2336ar;
                mapViewInitParam.taskThreadCount = 3;
                this.f2357f.createAMapEngineWithFrame(mapViewInitParam);
                GLMapState mapState = this.f2357f.getMapState(engineIDWithType);
                mapState.setMapZoomer(this.f2345b.getSZ());
                mapState.setCameraDegree(this.f2345b.getSC());
                mapState.setMapAngle(this.f2345b.getSR());
                mapState.setMapGeoCenter(this.f2345b.getSX(), this.f2345b.getSY());
                this.f2357f.setMapState(engineIDWithType, mapState);
                this.f2336ar = mapState.calMapZoomScalefactor(i2, i3, i4);
                this.f2357f.setOvelayBundle(engineIDWithType, new GLOverlayBundle<>(engineIDWithType, this));
            } else {
                m3231a(engineIDWithType, rect.left, rect.top, rect.width(), rect.height(), i2, i3);
            }
        }
        this.f2272G.set(false);
        return engineIDWithType;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final int getEngineIDWithGestureInfo(EAMapPlatformGestureInfo eAMapPlatformGestureInfo) {
        GLMapEngine gLMapEngine = this.f2357f;
        return gLMapEngine != null ? gLMapEngine.getEngineIDWithGestureInfo(eAMapPlatformGestureInfo) : this.f2271F;
    }

    /* JADX INFO: renamed from: a */
    private void m3231a(int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            gLMapEngine.setServiceViewRect(i, i2, i3, i4, i5, i6, i7);
        }
    }

    /* JADX INFO: renamed from: g */
    private boolean m3268g(int i) {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            return gLMapEngine.getSrvViewStateBoolValue(i, 7);
        }
        return false;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final CameraPosition getCameraPosition() throws RemoteException {
        return getCameraPositionPrj(this.f2274I);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float getMaxZoomLevel() {
        try {
            MapConfig mapConfig = this.f2345b;
            if (mapConfig != null) {
                return mapConfig.getMaxZoomLevel();
            }
            return 20.0f;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return 20.0f;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float getMinZoomLevel() {
        try {
            MapConfig mapConfig = this.f2345b;
            if (mapConfig != null) {
                return mapConfig.getMinZoomLevel();
            }
            return 3.0f;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return 3.0f;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void moveCamera(CameraUpdate cameraUpdate) throws RemoteException {
        if (cameraUpdate == null) {
            return;
        }
        try {
            moveCamera(cameraUpdate.getCameraUpdateFactoryDelegate());
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void moveCamera(AbstractCameraUpdateMessage abstractCameraUpdateMessage) throws RemoteException {
        if (this.f2357f == null || this.f2272G.get()) {
            return;
        }
        try {
            if (this.f2273H && this.f2357f.getStateMessageCount() > 0) {
                AbstractCameraUpdateMessage abstractCameraUpdateMessageM854c = C0505am.m854c();
                abstractCameraUpdateMessageM854c.nowType = AbstractCameraUpdateMessage.Type.changeGeoCenterZoomTiltBearing;
                abstractCameraUpdateMessageM854c.geoPoint = new DPoint(this.f2345b.getSX(), this.f2345b.getSY());
                abstractCameraUpdateMessageM854c.zoom = this.f2345b.getSZ();
                abstractCameraUpdateMessageM854c.bearing = this.f2345b.getSR();
                abstractCameraUpdateMessageM854c.tilt = this.f2345b.getSC();
                this.f2357f.addMessage(abstractCameraUpdateMessage, false);
                while (this.f2357f.getStateMessageCount() > 0) {
                    AbstractCameraUpdateMessage stateMessage = this.f2357f.getStateMessage();
                    if (stateMessage != null) {
                        stateMessage.mergeCameraUpdateDelegate(abstractCameraUpdateMessageM854c);
                    }
                }
                abstractCameraUpdateMessage = abstractCameraUpdateMessageM854c;
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
        resetRenderTime();
        this.f2357f.clearAnimations(this.f2271F, false);
        abstractCameraUpdateMessage.isChangeFinished = true;
        m3236a(abstractCameraUpdateMessage);
        this.f2357f.addMessage(abstractCameraUpdateMessage, false);
    }

    /* JADX INFO: renamed from: a */
    private void m3236a(AbstractCameraUpdateMessage abstractCameraUpdateMessage) {
        abstractCameraUpdateMessage.isUseAnchor = this.f2274I;
        if (this.f2274I) {
            abstractCameraUpdateMessage.anchorX = this.f2345b.getAnchorX();
            abstractCameraUpdateMessage.anchorY = this.f2345b.getAnchorY();
        }
        if (abstractCameraUpdateMessage.width == 0) {
            abstractCameraUpdateMessage.width = getMapWidth();
        }
        if (abstractCameraUpdateMessage.height == 0) {
            abstractCameraUpdateMessage.height = getMapHeight();
        }
        abstractCameraUpdateMessage.mapConfig = this.f2345b;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void animateCamera(CameraUpdate cameraUpdate) throws RemoteException {
        if (cameraUpdate == null) {
            return;
        }
        animateCamera(cameraUpdate.getCameraUpdateFactoryDelegate());
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void animateCamera(AbstractCameraUpdateMessage abstractCameraUpdateMessage) throws RemoteException {
        animateCameraWithDurationAndCallback(abstractCameraUpdateMessage, 250L, (AMap.CancelableCallback) null);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void animateCameraWithCallback(CameraUpdate cameraUpdate, AMap.CancelableCallback cancelableCallback) throws RemoteException {
        if (cameraUpdate == null) {
            return;
        }
        animateCameraWithDurationAndCallback(cameraUpdate, 250L, cancelableCallback);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void animateCameraWithDurationAndCallback(CameraUpdate cameraUpdate, long j, AMap.CancelableCallback cancelableCallback) {
        if (cameraUpdate == null) {
            return;
        }
        animateCameraWithDurationAndCallback(cameraUpdate.getCameraUpdateFactoryDelegate(), j, cancelableCallback);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void animateCameraWithDurationAndCallback(AbstractCameraUpdateMessage abstractCameraUpdateMessage, long j, AMap.CancelableCallback cancelableCallback) {
        if (abstractCameraUpdateMessage == null || this.f2272G.get() || this.f2357f == null) {
            return;
        }
        abstractCameraUpdateMessage.mCallback = cancelableCallback;
        abstractCameraUpdateMessage.mDuration = j;
        if (this.f2273H || getMapHeight() == 0 || getMapWidth() == 0) {
            try {
                moveCamera(abstractCameraUpdateMessage);
                if (abstractCameraUpdateMessage.mCallback != null) {
                    abstractCameraUpdateMessage.mCallback.onFinish();
                    return;
                }
                return;
            } catch (Throwable th) {
                th.printStackTrace();
                C0598dy.m1540a(th);
                return;
            }
        }
        try {
            this.f2357f.interruptAnimation();
            resetRenderTime();
            m3236a(abstractCameraUpdateMessage);
            this.f2357f.addMessage(abstractCameraUpdateMessage, true);
        } catch (Throwable th2) {
            C0598dy.m1540a(th2);
            th2.printStackTrace();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void stopAnimation() throws RemoteException {
        try {
            GLMapEngine gLMapEngine = this.f2357f;
            if (gLMapEngine != null) {
                gLMapEngine.interruptAnimation();
            }
            resetRenderTime();
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Polyline addPolyline(PolylineOptions polylineOptions) throws RemoteException {
        if (polylineOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            String strCreateId = this.f2269D.createId("POLYLINE");
            Polyline polyline = (Polyline) this.f2269D.addOverlayObject(strCreateId, new Polyline(this.f2269D, polylineOptions, strCreateId), polylineOptions);
            C0601ea.m1617c(C0599dz.f718d, "addPolyline ".concat(String.valueOf(strCreateId)));
            return polyline;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            C0601ea.m1612a(C0599dz.f718d, "addPolyline failed " + th.getMessage(), polylineOptions);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final BuildingOverlay addBuildingOverlay() {
        try {
            C0595dv.m1504h(this.f2356e);
            String strCreateId = this.f2269D.createId("BUILDINGOVERLAY");
            BuildingOverlay buildingOverlay = new BuildingOverlay(this.f2269D, strCreateId);
            Field declaredField = buildingOverlay.getClass().getDeclaredField("buildingOverlayTotalOptions");
            if (declaredField == null) {
                return null;
            }
            resetRenderTime();
            declaredField.setAccessible(true);
            Object obj = declaredField.get(buildingOverlay);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return (iGlOverlayLayer == null || !(obj instanceof BaseOptions)) ? buildingOverlay : (BuildingOverlay) iGlOverlayLayer.addOverlayObject(strCreateId, buildingOverlay, (BaseOptions) obj);
        } catch (Exception e) {
            e.printStackTrace();
            C0598dy.m1540a(e);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final GL3DModel addGLModel(GL3DModelOptions gL3DModelOptions) {
        resetRenderTime();
        String strCreateId = this.f2269D.createId("GL3DMODEL");
        GL3DModel gL3DModel = new GL3DModel(this.f2269D, gL3DModelOptions, strCreateId);
        this.f2269D.addOverlayObject(strCreateId, gL3DModel, gL3DModelOptions);
        return gL3DModel;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final ParticleOverlay addParticleOverlay(ParticleOverlayOptions particleOverlayOptions) {
        if (particleOverlayOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            C0595dv.m1497c(this.f2356e);
            String strCreateId = this.f2269D.createId("PARTICLEOVERLAY");
            return (ParticleOverlay) this.f2269D.addOverlayObject(strCreateId, new ParticleOverlay(this.f2269D, particleOverlayOptions, strCreateId), particleOverlayOptions);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            th.printStackTrace();
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final NavigateArrow addNavigateArrow(NavigateArrowOptions navigateArrowOptions) throws RemoteException {
        if (navigateArrowOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            NavigateArrowOptions navigateArrowOptionsM7787clone = navigateArrowOptions.m7787clone();
            String strCreateId = this.f2269D.createId("NAVIGATEARROW");
            NavigateArrow navigateArrow = new NavigateArrow(this.f2269D, navigateArrowOptionsM7787clone, strCreateId);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return iGlOverlayLayer != null ? (NavigateArrow) iGlOverlayLayer.addOverlayObject(strCreateId, navigateArrow, navigateArrowOptionsM7787clone) : navigateArrow;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Polygon addPolygon(PolygonOptions polygonOptions) throws RemoteException {
        if (polygonOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            PolygonOptions polygonOptionsM7788clone = polygonOptions.m7788clone();
            String strCreateId = this.f2269D.createId("POLYGON");
            Polygon polygon = new Polygon(this.f2269D, polygonOptionsM7788clone, strCreateId);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return iGlOverlayLayer != null ? (Polygon) iGlOverlayLayer.addOverlayObject(strCreateId, polygon, polygonOptionsM7788clone) : polygon;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            C0601ea.m1611a(C0599dz.f718d, "addPolygon failed " + th.getMessage(), polygonOptions);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Circle addCircle(CircleOptions circleOptions) throws RemoteException {
        if (circleOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            CircleOptions circleOptionsM7781clone = circleOptions.m7781clone();
            String strCreateId = this.f2269D.createId("CIRCLE");
            Circle circle = new Circle(this.f2269D, circleOptionsM7781clone, strCreateId);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return iGlOverlayLayer != null ? (Circle) iGlOverlayLayer.addOverlayObject(strCreateId, circle, circleOptionsM7781clone) : circle;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Arc addArc(ArcOptions arcOptions) throws RemoteException {
        if (arcOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            ArcOptions arcOptionsM7779clone = arcOptions.m7779clone();
            String strCreateId = this.f2269D.createId("ARC");
            Arc arc = new Arc(this.f2269D, arcOptionsM7779clone, strCreateId);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return iGlOverlayLayer != null ? (Arc) iGlOverlayLayer.addOverlayObject(strCreateId, arc, arcOptionsM7779clone) : arc;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final GroundOverlay addGroundOverlay(GroundOverlayOptions groundOverlayOptions) throws RemoteException {
        if (groundOverlayOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            GroundOverlayOptions groundOverlayOptionsM7783clone = groundOverlayOptions.m7783clone();
            String strCreateId = this.f2269D.createId("GROUNDOVERLAY");
            GroundOverlay groundOverlay = new GroundOverlay(this.f2269D, groundOverlayOptionsM7783clone, strCreateId);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return iGlOverlayLayer != null ? (GroundOverlay) iGlOverlayLayer.addOverlayObject(strCreateId, groundOverlay, groundOverlayOptionsM7783clone) : groundOverlay;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final MultiPointOverlay addMultiPointOverlay(MultiPointOverlayOptions multiPointOverlayOptions) throws RemoteException {
        if (multiPointOverlayOptions == null) {
            return null;
        }
        try {
            resetRenderTime();
            MultiPointOverlayOptions multiPointOverlayOptionsM7786clone = multiPointOverlayOptions.m7786clone();
            String strCreateId = this.f2269D.createId("MULTIOVERLAY");
            MultiPointOverlay multiPointOverlay = new MultiPointOverlay(this.f2269D, multiPointOverlayOptionsM7786clone, strCreateId);
            IGlOverlayLayer iGlOverlayLayer = this.f2269D;
            return iGlOverlayLayer != null ? (MultiPointOverlay) iGlOverlayLayer.addOverlayObject(strCreateId, multiPointOverlay, multiPointOverlayOptionsM7786clone) : multiPointOverlay;
        } catch (Throwable unused) {
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Marker addMarker(MarkerOptions markerOptions) throws RemoteException {
        try {
            resetRenderTime();
            MarkerOptions markerOptionsM7785clone = markerOptions.m7785clone();
            String strCreateId = this.f2269D.createId("MARKER");
            Marker marker = new Marker(this.f2269D, markerOptionsM7785clone, strCreateId);
            this.f2269D.addOverlayObject(strCreateId, marker, markerOptionsM7785clone);
            return marker;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            C0601ea.m1610a(C0599dz.f718d, "addMarker failed " + th.getMessage(), markerOptions);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Text addText(TextOptions textOptions) throws RemoteException {
        try {
            resetRenderTime();
            String strCreateId = this.f2269D.createId("TEXT");
            TextOptions textOptionsM7789clone = textOptions.m7789clone();
            MarkerOptions markerOptionsM1263a = C0562cp.m1263a(textOptionsM7789clone);
            Marker marker = new Marker(this.f2269D, markerOptionsM1263a, strCreateId);
            marker.setObject(textOptionsM7789clone.getObject());
            this.f2269D.addOverlayObject(strCreateId, marker, markerOptionsM1263a);
            return new Text(marker, textOptionsM7789clone);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final ArrayList<Marker> addMarkers(ArrayList<MarkerOptions> arrayList, boolean z) throws RemoteException {
        try {
            resetRenderTime();
            ArrayList<Marker> arrayList2 = new ArrayList<>();
            final LatLngBounds.Builder builder = LatLngBounds.builder();
            for (int i = 0; i < arrayList.size(); i++) {
                MarkerOptions markerOptions = arrayList.get(i);
                if (arrayList.get(i) != null) {
                    arrayList2.add(addMarker(markerOptions));
                    if (markerOptions.getPosition() != null) {
                        builder.include(markerOptions.getPosition());
                    }
                }
            }
            if (z && arrayList2.size() > 0) {
                getMainHandler().postDelayed(new Runnable() { // from class: com.amap.api.col.3sl.m.19
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.moveCamera(C0505am.m848a(builder.build(), 50));
                        } catch (Throwable unused) {
                        }
                    }
                }, 50L);
            }
            return arrayList2;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            C0601ea.m1613a(C0599dz.f718d, "addMarkers failed " + th.getMessage(), arrayList);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final TileOverlay addTileOverlay(TileOverlayOptions tileOverlayOptions) throws RemoteException {
        try {
            TileProvider tileProvider = tileOverlayOptions.getTileProvider();
            if (tileProvider != null && (tileProvider instanceof HeatmapTileProvider)) {
                C0595dv.m1486a(this.f2356e);
            }
            String strCreateId = this.f2269D.createId("TILEOVERLAY");
            TileOverlay tileOverlay = new TileOverlay(this.f2269D, tileOverlayOptions, strCreateId);
            this.f2269D.addOverlayObject(strCreateId, tileOverlay, tileOverlayOptions);
            return tileOverlay;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final MVTTileOverlay addMVTTileOverlay(MVTTileOverlayOptions mVTTileOverlayOptions) throws RemoteException {
        try {
            if (C0884y.m3695a().m3699b() && !C0884y.m3695a().m3698a("feature_mvt")) {
                C0598dy.m1540a(new AMapException(AMapException.FEATURE_MVT_NOT_SUPPORT));
                return null;
            }
            String strCreateId = this.f2269D.createId("MVTTILEOVERLAY");
            MVTTileOverlay mVTTileOverlay = new MVTTileOverlay(this.f2269D, mVTTileOverlayOptions, strCreateId);
            this.f2269D.addOverlayObject(strCreateId, mVTTileOverlay, mVTTileOverlayOptions);
            return mVTTileOverlay;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final HeatMapLayer addHeatMapLayer(HeatMapLayerOptions heatMapLayerOptions) throws RemoteException {
        try {
            resetRenderTime();
            if (heatMapLayerOptions == null) {
                return null;
            }
            String strCreateId = this.f2269D.createId("HEATMAPLAYER");
            return (HeatMapLayer) this.f2269D.addOverlayObject(strCreateId, new HeatMapLayer(this.f2269D, heatMapLayerOptions, strCreateId), heatMapLayerOptions);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final HeatMapGridLayer addHeatMapGridLayer(HeatMapGridLayerOptions heatMapGridLayerOptions) throws RemoteException {
        try {
            resetRenderTime();
            if (heatMapGridLayerOptions == null) {
                return null;
            }
            String strCreateId = this.f2269D.createId("HEATMAPGRIDLAYER");
            return (HeatMapGridLayer) this.f2269D.addOverlayObject(strCreateId, new HeatMapGridLayer(this.f2269D, heatMapGridLayerOptions, strCreateId), heatMapGridLayerOptions);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final GLTFOverlay addGLTFOverlay(GLTFOverlayOptions gLTFOverlayOptions) throws RemoteException {
        try {
            if (C0884y.m3695a().m3699b() && !C0884y.m3695a().m3698a("feature_gltf")) {
                C0598dy.m1540a(new AMapException(AMapException.FEATURE_GLTF_NOT_SUPPORT));
                return null;
            }
            resetRenderTime();
            GLTFOverlayOptions gLTFOverlayOptionsM7782clone = gLTFOverlayOptions.m7782clone();
            String strCreateId = this.f2269D.createId("GLTFOVERLAY");
            GLTFOverlay gLTFOverlay = new GLTFOverlay(this.f2269D, gLTFOverlayOptionsM7782clone, strCreateId);
            this.f2269D.addOverlayObject(strCreateId, gLTFOverlay, gLTFOverlayOptionsM7782clone);
            return gLTFOverlay;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final AMap3DModelTileOverlay add3DModelTileOverlay(AMap3DModelTileOverlayOptions aMap3DModelTileOverlayOptions) throws RemoteException {
        try {
            resetRenderTime();
            String strCreateId = this.f2269D.createId("AMAP3DMODELTILE");
            AMap3DModelTileOverlay aMap3DModelTileOverlay = new AMap3DModelTileOverlay(this.f2269D, aMap3DModelTileOverlayOptions, strCreateId);
            this.f2269D.addOverlayObject(strCreateId, aMap3DModelTileOverlay, aMap3DModelTileOverlayOptions);
            return aMap3DModelTileOverlay;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final C0617eq addContourLineOverlay(C0616ep c0616ep) {
        try {
            String strCreateId = this.f2269D.createId("CONTOURLINE");
            C0617eq c0617eq = new C0617eq(this.f2269D, c0616ep, strCreateId);
            this.f2269D.addOverlayObject(strCreateId, c0617eq, c0616ep);
            return c0617eq;
        } catch (Exception e) {
            C0598dy.m1540a(e);
            return null;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void clear() throws RemoteException {
        try {
            clear(false);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "clear");
            C0598dy.m1540a(th);
            th.printStackTrace();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void clear(boolean z) throws RemoteException {
        String strM1253d;
        try {
            hideInfoWindow();
            String strM1254e = "";
            C0559cm c0559cm = this.f2276K;
            if (c0559cm == null) {
                strM1253d = null;
            } else if (z) {
                strM1253d = c0559cm.m1253d();
                strM1254e = this.f2276K.m1254e();
            } else {
                c0559cm.m1255f();
                strM1253d = null;
            }
            this.f2269D.clear(strM1253d, strM1254e);
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.20
                @Override // java.lang.Runnable
                public final void run() {
                    if (C0816m.this.f2357f == null || C0816m.this.f2272G.get()) {
                        return;
                    }
                    C0816m.this.f2357f.removeNativeAllOverlay(C0816m.this.f2271F);
                }
            });
            resetRenderTime();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "clear");
            C0598dy.m1540a(th);
            th.printStackTrace();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMapType(int i) throws RemoteException {
        MapConfig mapConfig;
        if (i != this.f2290Y || ((mapConfig = this.f2345b) != null && mapConfig.isCustomStyleEnable())) {
            this.f2290Y = i;
            m3271h(i);
        }
    }

    /* JADX INFO: renamed from: h */
    private void m3271h(int i) {
        int i2;
        int i3;
        this.f2290Y = i;
        if (i == 1) {
            i3 = 0;
            i2 = 0;
        } else {
            i2 = 2;
            if (i == 2) {
                i3 = 0;
                i2 = 1;
            } else if (i == 3) {
                i3 = 1;
                i2 = 0;
            } else if (i == 4) {
                i3 = 0;
            } else if (i == 6) {
                i3 = 1;
            } else if (i == 5) {
                i3 = 0;
                i2 = 3;
            } else {
                try {
                    this.f2290Y = 1;
                    i3 = 0;
                    i2 = 0;
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "AMapDelegateImp", "setMaptype");
                    th.printStackTrace();
                    C0598dy.m1540a(th);
                    return;
                }
            }
        }
        this.f2345b.setMapStyleMode(i2);
        this.f2345b.setMapStyleTime(i3);
        if (this.f2345b.isCustomStyleEnable()) {
            C0789l c0789l = this.f2300aH;
            if (c0789l != null && c0789l.m3155d()) {
                this.f2300aH.m3156e();
            } else {
                m3296a(this.f2271F, i2, i3);
                this.f2345b.setCustomStyleEnable(false);
            }
            this.f2377z.setLogoEnable(true);
        } else {
            if (this.f2345b.getMapLanguage().equals("en")) {
                setMapLanguage("zh_cn");
            }
            m3296a(this.f2271F, i2, i3);
        }
        resetRenderTime();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean isTrafficEnabled() throws RemoteException {
        return this.f2345b.isTrafficEnabled();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setTrafficEnabled(final boolean z) throws RemoteException {
        try {
            if (this.f2341aw && !this.f2272G.get()) {
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.22
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (C0816m.this.f2345b.isTrafficEnabled() != z) {
                                C0816m.this.f2345b.setTrafficEnabled(z);
                                C0816m.this.f2332an.setTrafficMode(z);
                                C0816m.this.f2357f.setTrafficEnable(C0816m.this.f2271F, z);
                                C0816m.this.resetRenderTime();
                            }
                        } catch (Throwable th) {
                            th.printStackTrace();
                            C0598dy.m1540a(th);
                        }
                    }
                });
                return;
            }
            this.f2302aJ.f2460c = z;
            this.f2302aJ.f2459b = true;
            this.f2302aJ.f2463f = this.f2271F;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean isIndoorEnabled() throws RemoteException {
        return this.f2345b.isIndoorEnable();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setIndoorEnabled(final boolean z) throws RemoteException {
        List listM3644a;
        try {
            if (this.f2341aw && !this.f2272G.get()) {
                this.f2345b.setIndoorEnable(z);
                resetRenderTime();
                if (z) {
                    GLMapEngine gLMapEngine = this.f2357f;
                    if (gLMapEngine != null) {
                        gLMapEngine.setIndoorEnable(this.f2271F, true);
                    }
                } else {
                    GLMapEngine gLMapEngine2 = this.f2357f;
                    if (gLMapEngine2 != null) {
                        gLMapEngine2.setIndoorEnable(this.f2271F, false);
                    }
                    MapConfig mapConfig = this.f2345b;
                    mapConfig.maxZoomLevel = mapConfig.isSetLimitZoomLevel() ? this.f2345b.getMaxZoomLevel() : 20.0f;
                    try {
                        if (this.f2377z.isZoomControlsEnabled() && (listM3644a = this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) != null && listM3644a.size() > 0) {
                            synchronized (listM3644a) {
                                for (int i = 0; i < listM3644a.size(); i++) {
                                    ((AMapWidgetListener) listM3644a.get(i)).invalidateZoomController(this.f2345b.getSZ());
                                }
                            }
                        }
                    } catch (Throwable unused) {
                    }
                }
                C0595dv.m1499c(this.f2356e, z);
                if (this.f2377z.isIndoorSwitchEnabled()) {
                    this.f2361j.post(new Runnable() { // from class: com.amap.api.col.3sl.m.23
                        @Override // java.lang.Runnable
                        public final void run() {
                            if (!z) {
                                if (C0816m.this.f2268C != null) {
                                    C0816m.this.f2268C.mo1710i(Boolean.FALSE);
                                    return;
                                }
                                return;
                            }
                            C0816m.this.showIndoorSwitchControlsEnabled(true);
                        }
                    });
                    return;
                }
                return;
            }
            this.f2314aV.f2460c = z;
            this.f2314aV.f2459b = true;
            this.f2314aV.f2463f = this.f2271F;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void set3DBuildingEnabled(boolean z) throws RemoteException {
        try {
            m3251c(this.f2271F);
            m3297a(this.f2271F, z);
            m3255d(this.f2271F);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMyLocationEnabled(boolean z) throws RemoteException {
        if (this.f2272G.get()) {
            return;
        }
        try {
            InterfaceC0610ej interfaceC0610ej = this.f2268C;
            if (interfaceC0610ej != null) {
                LocationSource locationSource = this.f2277L;
                if (locationSource == null) {
                    interfaceC0610ej.mo1708h(Boolean.FALSE);
                } else if (z) {
                    locationSource.activate(this.f2371t);
                    this.f2268C.mo1708h(Boolean.TRUE);
                    if (this.f2276K == null) {
                        this.f2276K = new C0559cm(this, this.f2356e);
                    }
                } else {
                    C0559cm c0559cm = this.f2276K;
                    if (c0559cm != null) {
                        c0559cm.m1252c();
                        this.f2276K = null;
                    }
                    this.f2277L.deactivate();
                }
            }
            if (!z) {
                this.f2377z.setMyLocationButtonEnabled(z);
            }
            this.f2270E = z;
            resetRenderTime();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "setMyLocationEnabled");
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setLoadOfflineData(final boolean z) throws RemoteException {
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.24
            @Override // java.lang.Runnable
            public final void run() {
                if (C0816m.this.f2357f != null) {
                    C0816m.this.f2357f.setOfflineDataEnable(C0816m.this.f2271F, z);
                }
            }
        });
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMyLocationStyle(MyLocationStyle myLocationStyle) throws RemoteException {
        if (this.f2272G.get()) {
            return;
        }
        try {
            if (this.f2276K == null) {
                this.f2276K = new C0559cm(this, this.f2356e);
            }
            if (this.f2276K != null) {
                if (myLocationStyle.getInterval() < 1000) {
                    myLocationStyle.interval(1000L);
                }
                LocationSource locationSource = this.f2277L;
                if (locationSource != null && (locationSource instanceof C0516ax)) {
                    ((C0516ax) locationSource).m965a(myLocationStyle.getInterval());
                    ((C0516ax) this.f2277L).m964a(myLocationStyle.getMyLocationType());
                }
                this.f2276K.m1250a(myLocationStyle);
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMyLocationType(int i) throws RemoteException {
        try {
            C0559cm c0559cm = this.f2276K;
            if (c0559cm == null || c0559cm.m1247a() == null) {
                return;
            }
            this.f2276K.m1247a().myLocationType(i);
            setMyLocationStyle(this.f2276K.m1247a());
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final List<Marker> getMapScreenMarkers() throws RemoteException {
        if (!C0598dy.m1545a(getMapWidth(), getMapHeight())) {
            return new ArrayList();
        }
        if (this.f2272G.get()) {
            return new ArrayList();
        }
        return this.f2269D.getMapScreenMarkers();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMapTextEnable(final boolean z) throws RemoteException {
        try {
            if (this.f2341aw && this.f2342ax) {
                resetRenderTime();
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.25
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.f2357f.setLabelEnable(C0816m.this.f2271F, z);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            } else {
                this.f2307aO.f2460c = z;
                this.f2307aO.f2459b = true;
                this.f2307aO.f2463f = this.f2271F;
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setRoadArrowEnable(final boolean z) throws RemoteException {
        try {
            if (this.f2341aw && this.f2342ax) {
                resetRenderTime();
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.26
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.f2357f.setRoadArrowEnable(C0816m.this.f2271F, z);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            } else {
                this.f2308aP.f2460c = z;
                this.f2308aP.f2459b = true;
                this.f2308aP.f2463f = this.f2271F;
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setNaviLabelEnable(final boolean z, final int i, final int i2) throws RemoteException {
        try {
            if (this.f2341aw && this.f2342ax) {
                resetRenderTime();
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.27
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.f2357f.setNaviLabelEnable(C0816m.this.f2271F, z, i, i2);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
                return;
            }
            this.f2309aQ.f2460c = z;
            this.f2309aQ.f2464g = i;
            this.f2309aQ.f2465h = i2;
            this.f2309aQ.f2459b = true;
            this.f2309aQ.f2463f = this.f2271F;
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setConstructingRoadEnable(final boolean z) {
        try {
            if (this.f2341aw && this.f2342ax) {
                resetRenderTime();
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.28
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.f2357f.setMapOpenLayerEnable(z);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            } else {
                this.f2310aR.f2460c = z;
                this.f2310aR.f2459b = true;
                this.f2310aR.f2463f = this.f2271F;
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setTrafficStyleWithTexture(final byte[] bArr, final MyTrafficStyle myTrafficStyle) {
        if (this.f2272G.get()) {
            return;
        }
        try {
            if (this.f2341aw && this.f2342ax && bArr != null && myTrafficStyle != null) {
                resetRenderTime();
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.29
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.f2357f.setTrafficStyleWithTexture(C0816m.this.f2271F, bArr, myTrafficStyle);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
                return;
            }
            this.f2312aT.f2466i = bArr;
            this.f2312aT.f2467j = myTrafficStyle;
            this.f2312aT.f2459b = true;
            this.f2312aT.f2463f = this.f2271F;
        } catch (Exception e) {
            C0598dy.m1540a(e);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setTrafficStyleWithTextureData(final byte[] bArr) {
        if (this.f2272G.get()) {
            return;
        }
        try {
            if (this.f2341aw && this.f2342ax && bArr != null) {
                resetRenderTime();
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.30
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            C0816m.this.f2357f.setTrafficStyleWithTextureData(C0816m.this.f2271F, bArr);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            } else {
                this.f2311aS.f2466i = bArr;
                this.f2311aS.f2459b = true;
                this.f2311aS.f2463f = this.f2271F;
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Location getMyLocation() throws RemoteException {
        if (this.f2277L != null) {
            return this.f2371t.f2687a;
        }
        return null;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setLocationSource(LocationSource locationSource) throws RemoteException {
        try {
            if (this.f2272G.get()) {
                return;
            }
            LocationSource locationSource2 = this.f2277L;
            if (locationSource2 != null && (locationSource2 instanceof C0516ax)) {
                locationSource2.deactivate();
            }
            this.f2277L = locationSource;
            if (locationSource != null) {
                this.f2268C.mo1708h(Boolean.TRUE);
            } else {
                this.f2268C.mo1708h(Boolean.FALSE);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "setLocationSource");
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMyLocationRotateAngle(float f) throws RemoteException {
        try {
            C0559cm c0559cm = this.f2276K;
            if (c0559cm != null) {
                c0559cm.m1248a(f);
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final UiSettings getAMapUiSettings() throws RemoteException {
        if (this.f2375x == null) {
            this.f2375x = new UiSettings(this.f2377z);
        }
        return this.f2375x;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Projection getAMapProjection() throws RemoteException {
        return new Projection(this.f2376y);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMapClickListener(AMap.OnMapClickListener onMapClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMapClickListener.class.hashCode(), onMapClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMapTouchListener(AMap.OnMapTouchListener onMapTouchListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMapTouchListener.class.hashCode(), onMapTouchListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnPOIClickListener(AMap.OnPOIClickListener onPOIClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnPOIClickListener.class.hashCode(), onPOIClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMapLongClickListener(AMap.OnMapLongClickListener onMapLongClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMapLongClickListener.class.hashCode(), onMapLongClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMarkerClickListener(AMap.OnMarkerClickListener onMarkerClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMarkerClickListener.class.hashCode(), onMarkerClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnPolylineClickListener(AMap.OnPolylineClickListener onPolylineClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnPolylineClickListener.class.hashCode(), onPolylineClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMarkerDragListener(AMap.OnMarkerDragListener onMarkerDragListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMarkerDragListener.class.hashCode(), onMarkerDragListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMaploadedListener(AMap.OnMapLoadedListener onMapLoadedListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMapLoadedListener.class.hashCode(), onMapLoadedListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnCameraChangeListener(AMap.OnCameraChangeListener onCameraChangeListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnCameraChangeListener.class.hashCode(), onCameraChangeListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnInfoWindowClickListener(AMap.OnInfoWindowClickListener onInfoWindowClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnInfoWindowClickListener.class.hashCode(), onInfoWindowClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnIndoorBuildingActiveListener(AMap.OnIndoorBuildingActiveListener onIndoorBuildingActiveListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnIndoorBuildingActiveListener.class.hashCode(), onIndoorBuildingActiveListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setOnMyLocationChangeListener(AMap.OnMyLocationChangeListener onMyLocationChangeListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3646a(AMap.OnMyLocationChangeListener.class.hashCode(), onMyLocationChangeListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setInfoWindowAdapter(AMap.InfoWindowAdapter infoWindowAdapter) throws RemoteException {
        C0515aw c0515aw;
        if (this.f2272G.get() || (c0515aw = this.f2374w) == null) {
            return;
        }
        c0515aw.m928a(infoWindowAdapter);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setInfoWindowAdapter(AMap.CommonInfoWindowAdapter commonInfoWindowAdapter) throws RemoteException {
        C0515aw c0515aw;
        if (this.f2272G.get() || (c0515aw = this.f2374w) == null) {
            return;
        }
        c0515aw.m927a(commonInfoWindowAdapter);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final String getMapContentApprovalNumber() {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig == null || mapConfig.isCustomStyleEnable()) {
            return null;
        }
        C0595dv.m1500d(this.f2356e);
        String strM1452a = C0588do.m1452a(this.f2356e, "approval_number", "mc", "");
        return !TextUtils.isEmpty(strM1452a) ? strM1452a : "GS (2023)551号 | GS (2023)2175号";
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final String getSatelliteImageApprovalNumber() {
        C0595dv.m1501e(this.f2356e);
        String strM1452a = C0588do.m1452a(this.f2356e, "approval_number", "si", "");
        return !TextUtils.isEmpty(strM1452a) ? strM1452a : "GS (2023)4047号";
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final String getTerrainApprovalNumber() {
        C0595dv.m1502f(this.f2356e);
        String strM1452a = C0588do.m1452a(this.f2356e, "approval_number", "te", "");
        return !TextUtils.isEmpty(strM1452a) ? strM1452a : "GS(2021)6352号";
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMapLanguage(String str) {
        MapConfig mapConfig;
        if (TextUtils.isEmpty(str) || (mapConfig = this.f2345b) == null || mapConfig.isCustomStyleEnable() || this.f2345b.getMapLanguage().equals(str)) {
            return;
        }
        if (!str.equals("en")) {
            this.f2345b.setMapLanguage("zh_cn");
            this.f2324af = 0;
        } else {
            if (this.f2290Y != 1) {
                try {
                    setMapType(1);
                } catch (Throwable th) {
                    C0598dy.m1540a(th);
                    th.printStackTrace();
                }
            }
            this.f2345b.setMapLanguage("en");
            this.f2324af = -10000;
        }
        try {
            m3247b(getCameraPosition());
        } catch (Throwable th2) {
            C0598dy.m1540a(th2);
            th2.printStackTrace();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setWorldVectorMapStyle(String str) {
        if (m3243a(false, true) || TextUtils.isEmpty(str) || this.f2345b == null || this.f2346ba.equals(str)) {
            return;
        }
        this.f2346ba = str;
        C1134b c1134b = this.f2317aY;
        if (c1134b != null) {
            c1134b.m4774i();
        }
        resetRenderTime();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final String getCurrentWorldVectorMapStyle() {
        try {
            C1134b c1134b = this.f2317aY;
            if (c1134b == null) {
                return "";
            }
            Object objM4775j = c1134b.m4775j();
            return objM4775j instanceof String ? (String) objM4775j : "";
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return "";
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void accelerateNetworkInChinese(boolean z) {
        C1134b c1134b = this.f2317aY;
        if (c1134b != null) {
            Boolean.valueOf(z);
            c1134b.m4774i();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void getMapPrintScreen(AMap.onMapPrintScreenListener onmapprintscreenlistener) {
        try {
            this.f2372u.m3648a(Integer.valueOf(AMap.onMapPrintScreenListener.class.hashCode()), onmapprintscreenlistener);
            this.f2286U = 20;
            this.f2287V = true;
            resetRenderTime();
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void getMapScreenShot(AMap.OnMapScreenShotListener onMapScreenShotListener, boolean z) {
        try {
            this.f2372u.m3648a(Integer.valueOf(AMap.OnMapScreenShotListener.class.hashCode()), onMapScreenShotListener);
            this.f2286U = 20;
            this.f2287V = z;
            resetRenderTime();
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float getScalePerPixel() throws RemoteException {
        try {
            return ((float) ((((Math.cos((getCameraPosition().target.latitude * 3.141592653589793d) / 180.0d) * 2.0d) * 3.141592653589793d) * 6378137.0d) / (Math.pow(2.0d, getZoomLevel()) * 256.0d))) * getMapZoomScale();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "getScalePerPixel");
            C0598dy.m1540a(th);
            th.printStackTrace();
            return 0.0f;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setRunLowFrame(boolean z) {
        if (z) {
            return;
        }
        try {
            if (this.f2327ai == -1) {
                m3283m();
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removecache() throws RemoteException {
        removecache(null);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removecache(AMap.OnCacheRemoveListener onCacheRemoveListener) throws RemoteException {
        if (this.f2361j == null || this.f2357f == null) {
            return;
        }
        try {
            d dVar = new d(this.f2356e, onCacheRemoveListener);
            this.f2361j.removeCallbacks(dVar);
            this.f2361j.post(dVar);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", "removecache");
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.m$d */
    /* JADX INFO: compiled from: AMapDelegateImp.java */
    private class d implements Runnable {

        /* JADX INFO: renamed from: b */
        private Context f2475b;

        /* JADX INFO: renamed from: c */
        private AMap.OnCacheRemoveListener f2476c;

        public d(Context context, AMap.OnCacheRemoveListener onCacheRemoveListener) {
            this.f2475b = context;
            this.f2476c = onCacheRemoveListener;
        }

        /* JADX WARN: Removed duplicated region for block: B:14:0x0033  */
        /* JADX WARN: Removed duplicated region for block: B:19:0x003d  */
        @Override // java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final void run() {
            AMap.OnCacheRemoveListener onCacheRemoveListener;
            AMap.OnCacheRemoveListener onCacheRemoveListener2;
            try {
                Context applicationContext = this.f2475b.getApplicationContext();
                String strM1568c = C0598dy.m1568c(applicationContext);
                String strM1532a = C0598dy.m1532a(applicationContext);
                File file = new File(strM1568c);
                boolean zDeleteFile = file.exists() ? FileUtil.deleteFile(file) : true;
                if (zDeleteFile) {
                    try {
                        zDeleteFile = FileUtil.deleteFile(new File(strM1532a));
                    } catch (Throwable th) {
                        th = th;
                        z = zDeleteFile;
                        try {
                            C0598dy.m1540a(th);
                            C0759jx.m2895c(th, "AMapDelegateImp", "RemoveCacheRunnable");
                            try {
                                if (C0816m.this.f2357f == null || (onCacheRemoveListener2 = this.f2476c) == null) {
                                    return;
                                }
                                onCacheRemoveListener2.onRemoveCacheFinish(false);
                                return;
                            } catch (Throwable th2) {
                                th2.printStackTrace();
                                return;
                            }
                        } finally {
                            try {
                                if (C0816m.this.f2357f != null && (onCacheRemoveListener = this.f2476c) != null) {
                                    onCacheRemoveListener.onRemoveCacheFinish(z);
                                }
                            } catch (Throwable th3) {
                                th3.printStackTrace();
                            }
                        }
                    }
                }
                if (zDeleteFile) {
                    z = C0598dy.m1571e(applicationContext);
                }
                if (C0816m.this.f2269D != null) {
                    C0816m.this.f2269D.clearTileCache();
                }
            } catch (Throwable th4) {
                th = th4;
            }
        }

        public final boolean equals(Object obj) {
            return obj instanceof d;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setCenterToPixel(int i, int i2) throws RemoteException {
        this.f2274I = true;
        this.f2295aC = i;
        this.f2296aD = i2;
        if (this.f2342ax && this.f2341aw) {
            if (this.f2345b.getAnchorX() == this.f2295aC && this.f2345b.getAnchorY() == this.f2296aD) {
                return;
            }
            this.f2345b.setAnchorX(this.f2295aC);
            this.f2345b.setAnchorY(this.f2296aD);
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.31
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        C0816m.this.f2345b.setAnchorX(Math.max(0, Math.min(C0816m.this.f2295aC, C0816m.this.f2358g)));
                        C0816m.this.f2345b.setAnchorY(Math.max(0, Math.min(C0816m.this.f2296aD, C0816m.this.f2359h)));
                        C0816m.this.f2357f.setProjectionCenter(C0816m.this.f2271F, C0816m.this.f2345b.getAnchorX(), C0816m.this.f2345b.getAnchorY());
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            });
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setRenderFps(int i) {
        try {
            if (i == -1) {
                this.f2327ai = i;
            } else {
                this.f2327ai = Math.max(10, Math.min(i, 40));
            }
            C0595dv.m1503g(this.f2356e);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            th.printStackTrace();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setIndoorBuildingInfo(IndoorBuildingInfo indoorBuildingInfo) throws RemoteException {
        if (this.f2272G.get() || indoorBuildingInfo == null || indoorBuildingInfo.activeFloorName == null || indoorBuildingInfo.poiid == null) {
            return;
        }
        this.f2354c = (C0514av) indoorBuildingInfo;
        resetRenderTime();
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.33
            @Override // java.lang.Runnable
            public final void run() {
                if (C0816m.this.f2357f != null) {
                    C0816m.this.f2357f.setIndoorBuildingToBeActive(C0816m.this.f2271F, C0816m.this.f2354c.activeFloorName, C0816m.this.f2354c.activeFloorIndex, C0816m.this.f2354c.poiid);
                }
            }
        });
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setAMapGestureListener(AMapGestureListener aMapGestureListener) {
        C0493aa c0493aa = this.f2333ao;
        if (c0493aa != null) {
            this.f2373v = aMapGestureListener;
            c0493aa.m797a(aMapGestureListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float getZoomToSpanLevel(LatLng latLng, LatLng latLng2) {
        try {
            MapConfig mapConfig = getMapConfig();
            if (latLng != null && latLng2 != null && this.f2341aw && !this.f2272G.get()) {
                Pair<Float, IPoint> pairM1528a = C0598dy.m1528a(mapConfig, 0, 0, 0, 0, new LatLngBounds.Builder().include(latLng).include(latLng2).build(), getMapWidth(), getMapHeight());
                if (pairM1528a != null) {
                    return ((Float) pairM1528a.first).floatValue();
                }
                GLMapState gLMapState = new GLMapState(this.f2271F, this.f2357f.getNativeInstance());
                float mapZoomer = gLMapState.getMapZoomer();
                gLMapState.recycle();
                return mapZoomer;
            }
            return mapConfig.getSZ();
        } catch (Throwable th) {
            C0598dy.m1540a(th);
            return 0.0f;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final Pair<Float, LatLng> calculateZoomToSpanLevel(int i, int i2, int i3, int i4, LatLng latLng, LatLng latLng2) {
        if (latLng != null && latLng2 != null && i == i2 && i2 == i3 && i3 == i4 && latLng.latitude == latLng2.latitude && latLng.longitude == latLng2.longitude) {
            return new Pair<>(Float.valueOf(getMaxZoomLevel()), latLng);
        }
        MapConfig mapConfig = getMapConfig();
        if (latLng != null && latLng2 != null && this.f2341aw && !this.f2272G.get()) {
            LatLngBounds.Builder builder = new LatLngBounds.Builder();
            builder.include(latLng);
            builder.include(latLng2);
            GLMapState gLMapState = new GLMapState(this.f2271F, this.f2357f.getNativeInstance());
            Pair<Float, IPoint> pairM1528a = C0598dy.m1528a(mapConfig, i, i2, i3, i4, builder.build(), getMapWidth(), getMapHeight());
            gLMapState.recycle();
            if (pairM1528a == null) {
                return null;
            }
            DPoint dPointObtain = DPoint.obtain();
            GLMapState.geo2LonLat(((IPoint) pairM1528a.second).x, ((IPoint) pairM1528a.second).y, dPointObtain);
            Pair<Float, LatLng> pair = new Pair<>(pairM1528a.first, new LatLng(dPointObtain.f3975y, dPointObtain.f3974x));
            dPointObtain.recycle();
            return pair;
        }
        DPoint dPointObtain2 = DPoint.obtain();
        GLMapState.geo2LonLat((int) mapConfig.getSX(), (int) mapConfig.getSY(), dPointObtain2);
        Pair<Float, LatLng> pair2 = new Pair<>(Float.valueOf(mapConfig.getSZ()), new LatLng(dPointObtain2.f3975y, dPointObtain2.f3974x));
        dPointObtain2.recycle();
        return pair2;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMaxZoomLevel(float f) {
        this.f2345b.setMaxZoomLevel(f);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMinZoomLevel(float f) {
        this.f2345b.setMinZoomLevel(f);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void resetMinMaxZoomPreference() {
        List listM3644a;
        this.f2345b.resetMinMaxZoomPreference();
        try {
            if (!this.f2377z.isZoomControlsEnabled() || !this.f2345b.isNeedUpdateZoomControllerState() || (listM3644a = this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) == null || listM3644a.size() <= 0) {
                return;
            }
            synchronized (listM3644a) {
                for (int i = 0; i < listM3644a.size(); i++) {
                    ((AMapWidgetListener) listM3644a.get(i)).invalidateZoomController(this.f2345b.getSZ());
                }
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMapStatusLimits(LatLngBounds latLngBounds) {
        try {
            this.f2345b.setLimitLatLngBounds(latLngBounds);
            m3289p();
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m3242a(LatLngBounds latLngBounds) {
        return (latLngBounds == null || latLngBounds.northeast == null || latLngBounds.southwest == null) ? false : true;
    }

    /* JADX INFO: renamed from: p */
    private void m3289p() {
        try {
            LatLngBounds limitLatLngBounds = this.f2345b.getLimitLatLngBounds();
            if (this.f2357f != null && m3242a(limitLatLngBounds)) {
                GLMapState gLMapState = new GLMapState(this.f2271F, this.f2357f.getNativeInstance());
                IPoint iPointObtain = IPoint.obtain();
                GLMapState.lonlat2Geo(limitLatLngBounds.northeast.longitude, limitLatLngBounds.northeast.latitude, iPointObtain);
                IPoint iPointObtain2 = IPoint.obtain();
                GLMapState.lonlat2Geo(limitLatLngBounds.southwest.longitude, limitLatLngBounds.southwest.latitude, iPointObtain2);
                this.f2345b.setLimitIPoints(new IPoint[]{iPointObtain, iPointObtain2});
                gLMapState.recycle();
                return;
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.f2345b.setLimitIPoints(null);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void onChangeFinish() {
        Message messageObtainMessage = this.f2361j.obtainMessage();
        messageObtainMessage.what = 11;
        this.f2361j.sendMessage(messageObtainMessage);
    }

    /* JADX INFO: renamed from: a */
    protected final void m3298a(CameraPosition cameraPosition) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig == null || mapConfig.getChangedCounter() == 0) {
            return;
        }
        try {
            if (!this.f2339au && this.f2357f.getAnimateionsCount() == 0 && this.f2357f.getStateMessageCount() == 0) {
                AMapGestureListener aMapGestureListener = this.f2373v;
                if (aMapGestureListener != null) {
                    aMapGestureListener.onMapStable();
                }
                if (this.f2267B.isEnabled()) {
                    try {
                        List listM3644a = this.f2372u.m3644a(AMap.OnCameraChangeListener.class.hashCode());
                        if (listM3644a != null && listM3644a.size() != 0) {
                            if (cameraPosition == null) {
                                try {
                                    cameraPosition = getCameraPosition();
                                } catch (Throwable th) {
                                    C0759jx.m2895c(th, "AMapDelegateImp", "cameraChangeFinish");
                                    th.printStackTrace();
                                }
                            }
                            synchronized (listM3644a) {
                                Iterator it = listM3644a.iterator();
                                while (it.hasNext()) {
                                    ((AMap.OnCameraChangeListener) it.next()).onCameraChangeFinish(cameraPosition);
                                }
                            }
                        }
                    } catch (Throwable unused) {
                    }
                    this.f2345b.resetChangedCounter();
                }
            }
        } catch (Throwable th2) {
            th2.printStackTrace();
            C0598dy.m1540a(th2);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void onFling() {
        IGlOverlayLayer iGlOverlayLayer = this.f2269D;
        if (iGlOverlayLayer != null) {
            iGlOverlayLayer.setFlingState(true);
        }
        this.f2285T = true;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float getCameraAngle() {
        return getCameraDegree(this.f2271F);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float getSkyHeight() {
        return this.f2345b.getSkyHeight();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final View getView() throws RemoteException {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            return interfaceC0610ej.mo1711j();
        }
        return null;
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x00c1  */
    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final void onIndoorBuildingActivity(int i, byte[] bArr) {
        C0514av c0514av;
        if (bArr != null) {
            try {
                if (bArr.length > 0) {
                    c0514av = new C0514av();
                    byte b2 = bArr[0];
                    c0514av.f295a = new String(bArr, 1, b2, "utf-8");
                    int i2 = b2 + 1;
                    int i3 = b2 + 2;
                    byte b3 = bArr[i2];
                    c0514av.f296b = new String(bArr, i3, b3, "utf-8");
                    int i4 = i3 + b3;
                    int i5 = i4 + 1;
                    byte b4 = bArr[i4];
                    c0514av.activeFloorName = new String(bArr, i5, b4, "utf-8");
                    int i6 = i5 + b4;
                    c0514av.activeFloorIndex = GLConvertUtil.getInt(bArr, i6);
                    int i7 = i6 + 4;
                    int i8 = i6 + 5;
                    byte b5 = bArr[i7];
                    c0514av.poiid = new String(bArr, i8, b5, "utf-8");
                    int i9 = i8 + b5;
                    int i10 = i9 + 1;
                    byte b6 = bArr[i9];
                    c0514av.f302h = new String(bArr, i10, b6, "utf-8");
                    int i11 = i10 + b6;
                    c0514av.f297c = GLConvertUtil.getInt(bArr, i11);
                    int i12 = i11 + 4;
                    c0514av.floor_indexs = new int[c0514av.f297c];
                    c0514av.floor_names = new String[c0514av.f297c];
                    c0514av.f298d = new String[c0514av.f297c];
                    for (int i13 = 0; i13 < c0514av.f297c; i13++) {
                        c0514av.floor_indexs[i13] = GLConvertUtil.getInt(bArr, i12);
                        int i14 = i12 + 4;
                        int i15 = i12 + 5;
                        byte b7 = bArr[i14];
                        if (b7 > 0) {
                            c0514av.floor_names[i13] = new String(bArr, i15, b7, "utf-8");
                            i15 += b7;
                        }
                        int i16 = i15 + 1;
                        byte b8 = bArr[i15];
                        if (b8 > 0) {
                            c0514av.f298d[i13] = new String(bArr, i16, b8, "utf-8");
                            i16 += b8;
                        }
                        i12 = i16;
                    }
                    c0514av.f299e = GLConvertUtil.getInt(bArr, i12);
                    int i17 = i12 + 4;
                    if (c0514av.f299e > 0) {
                        c0514av.f300f = new int[c0514av.f299e];
                        for (int i18 = 0; i18 < c0514av.f299e; i18++) {
                            c0514av.f300f[i18] = GLConvertUtil.getInt(bArr, i17);
                            i17 += 4;
                        }
                    }
                } else {
                    c0514av = null;
                }
            } catch (Throwable th) {
                C0598dy.m1540a(th);
                th.printStackTrace();
                return;
            }
        }
        this.f2352bg = c0514av;
        post(new Runnable() { // from class: com.amap.api.col.3sl.m.34
            @Override // java.lang.Runnable
            public final void run() {
                if (C0816m.this.f2297aE != null) {
                    C0816m.this.f2297aE.m3304a(C0816m.this.f2352bg);
                }
            }
        });
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void destroy() {
        this.f2272G.set(true);
        C0601ea.m1609a(C0599dz.f717c, "destroy map");
        try {
            LocationSource locationSource = this.f2277L;
            if (locationSource != null) {
                locationSource.deactivate();
            }
            this.f2277L = null;
            this.f2297aE = null;
            GLMapRender gLMapRender = this.f2332an;
            if (gLMapRender != null) {
                gLMapRender.renderPause();
            }
            m3270h();
            Thread thread = this.f2319aa;
            if (thread != null) {
                thread.interrupt();
                this.f2319aa = null;
            }
            Thread thread2 = this.f2320ab;
            if (thread2 != null) {
                thread2.interrupt();
                this.f2320ab = null;
            }
            C0882w c0882w = this.f2321ac;
            if (c0882w != null) {
                c0882w.m3691a();
                this.f2321ac = null;
            }
            C0566ct c0566ct = this.f2329ak;
            if (c0566ct != null) {
                c0566ct.m1280a();
                this.f2329ak = null;
            }
            C0568cv c0568cv = this.f2330al;
            if (c0568cv != null) {
                c0568cv.m1290a((C0568cv.a) null);
                this.f2330al.m1289a();
                this.f2330al = null;
            }
            C0586dm.m1436b();
            GLMapEngine gLMapEngine = this.f2357f;
            if (gLMapEngine != null) {
                gLMapEngine.setMapListener(null);
                queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.35
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (C0816m.this.f2269D != null) {
                                C0816m.this.f2269D.destroy();
                            }
                            C0816m c0816m = C0816m.this;
                            c0816m.destroySurface(c0816m.f2271F);
                        } catch (Throwable th) {
                            th.printStackTrace();
                            C0598dy.m1540a(th);
                        }
                    }
                });
                int i = 0;
                while (this.f2357f != null) {
                    int i2 = i + 1;
                    if (i >= 50) {
                        break;
                    }
                    try {
                        Thread.sleep(20L);
                    } catch (InterruptedException e) {
                        C0598dy.m1540a(e);
                    }
                    i = i2;
                }
            }
            IGLSurfaceView iGLSurfaceView = this.f2267B;
            if (iGLSurfaceView != null) {
                try {
                    iGLSurfaceView.onDetachedGLThread();
                } catch (Exception e2) {
                    e2.printStackTrace();
                    C0598dy.m1540a(e2);
                }
            }
            InterfaceC0610ej interfaceC0610ej = this.f2268C;
            if (interfaceC0610ej != null) {
                interfaceC0610ej.mo1705g();
                this.f2268C = null;
            }
            C0559cm c0559cm = this.f2276K;
            if (c0559cm != null) {
                c0559cm.m1252c();
                this.f2276K = null;
            }
            this.f2277L = null;
            this.f2371t = null;
            m3291q();
            this.f2291Z = null;
            C0601ea.m1605a();
            C0759jx.m2891b();
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapDelegateImp", Constants.Event.SLOT_LIFECYCLE.DESTORY);
            C0598dy.m1540a(th);
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: q */
    private void m3291q() {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3645a();
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.m$c */
    /* JADX INFO: compiled from: AMapDelegateImp.java */
    private class c implements C0607eg.a {
        private c() {
        }

        /* synthetic */ c(C0816m c0816m, byte b) {
            this();
        }

        @Override // com.amap.api.col.p1093sl.C0607eg.a
        /* JADX INFO: renamed from: a */
        public final void mo1663a(int i) {
            if (C0816m.this.f2354c != null) {
                C0816m.this.f2354c.activeFloorIndex = C0816m.this.f2354c.floor_indexs[i];
                C0816m.this.f2354c.activeFloorName = C0816m.this.f2354c.floor_names[i];
                try {
                    C0816m c0816m = C0816m.this;
                    c0816m.setIndoorBuildingInfo(c0816m.f2354c);
                } catch (RemoteException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.m$b */
    /* JADX INFO: compiled from: AMapDelegateImp.java */
    class b {
        b() {
        }

        /* JADX INFO: renamed from: a */
        public final void m3304a(C0514av c0514av) {
            List listM3644a;
            List listM3644a2;
            if (C0816m.this.f2345b == null || !C0816m.this.f2345b.isIndoorEnable()) {
                return;
            }
            final C0607eg c0607egMo1701e = C0816m.this.f2268C.mo1701e();
            if (c0514av == null) {
                try {
                    List listM3644a3 = C0816m.this.f2372u.m3644a(AMap.OnIndoorBuildingActiveListener.class.hashCode());
                    if (listM3644a3 != null && listM3644a3.size() > 0) {
                        synchronized (listM3644a3) {
                            for (int i = 0; i < listM3644a3.size(); i++) {
                                ((AMap.OnIndoorBuildingActiveListener) listM3644a3.get(i)).OnIndoorBuilding(c0514av);
                            }
                        }
                    }
                } catch (Throwable th) {
                    th.printStackTrace();
                }
                if (C0816m.this.f2354c != null) {
                    C0816m.this.f2354c.f301g = null;
                }
                if (c0607egMo1701e.m1659b()) {
                    C0816m.this.f2361j.post(new Runnable() { // from class: com.amap.api.col.3sl.m.b.1
                        @Override // java.lang.Runnable
                        public final void run() {
                            c0607egMo1701e.m1657a(false);
                        }
                    });
                }
                C0816m.this.f2345b.maxZoomLevel = C0816m.this.f2345b.isSetLimitZoomLevel() ? C0816m.this.f2345b.getMaxZoomLevel() : 20.0f;
                try {
                    if (!C0816m.this.f2377z.isZoomControlsEnabled() || (listM3644a = C0816m.this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) == null || listM3644a.size() <= 0) {
                        return;
                    }
                    synchronized (listM3644a) {
                        for (int i2 = 0; i2 < listM3644a.size(); i2++) {
                            ((AMapWidgetListener) listM3644a.get(i2)).invalidateZoomController(C0816m.this.f2345b.getSZ());
                        }
                    }
                    return;
                } catch (Throwable th2) {
                    th2.printStackTrace();
                }
            }
            if (c0514av != null && c0514av.floor_indexs != null && c0514av.floor_names != null && c0514av.floor_indexs.length == c0514av.floor_names.length) {
                int i3 = 0;
                while (true) {
                    if (i3 >= c0514av.floor_indexs.length) {
                        break;
                    }
                    if (c0514av.activeFloorIndex == c0514av.floor_indexs[i3]) {
                        c0514av.activeFloorName = c0514av.floor_names[i3];
                        break;
                    }
                    i3++;
                }
            }
            if (c0514av == null || C0816m.this.f2354c == null || C0816m.this.f2354c.activeFloorIndex == c0514av.activeFloorIndex || !c0607egMo1701e.m1659b()) {
                if (c0514av != null && (C0816m.this.f2354c == null || !C0816m.this.f2354c.poiid.equals(c0514av.poiid) || C0816m.this.f2354c.f301g == null)) {
                    C0816m.this.f2354c = c0514av;
                    if (C0816m.this.f2345b != null) {
                        if (C0816m.this.f2354c.f301g == null) {
                            C0816m.this.f2354c.f301g = new Point();
                        }
                        DPoint mapGeoCenter = C0816m.this.f2345b.getMapGeoCenter();
                        if (mapGeoCenter != null) {
                            C0816m.this.f2354c.f301g.x = (int) mapGeoCenter.f3974x;
                            C0816m.this.f2354c.f301g.y = (int) mapGeoCenter.f3975y;
                        }
                    }
                }
                try {
                    List listM3644a4 = C0816m.this.f2372u.m3644a(AMap.OnIndoorBuildingActiveListener.class.hashCode());
                    if (listM3644a4 != null && listM3644a4.size() > 0) {
                        synchronized (listM3644a4) {
                            for (int i4 = 0; i4 < listM3644a4.size(); i4++) {
                                ((AMap.OnIndoorBuildingActiveListener) listM3644a4.get(i4)).OnIndoorBuilding(c0514av);
                            }
                        }
                    }
                    C0816m.this.f2345b.maxZoomLevel = C0816m.this.f2345b.isSetLimitZoomLevel() ? C0816m.this.f2345b.getMaxZoomLevel() : 20.0f;
                    if (C0816m.this.f2377z.isZoomControlsEnabled() && (listM3644a2 = C0816m.this.f2372u.m3644a(AMapWidgetListener.class.hashCode())) != null && listM3644a2.size() > 0) {
                        synchronized (listM3644a2) {
                            for (int i5 = 0; i5 < listM3644a2.size(); i5++) {
                                ((AMapWidgetListener) listM3644a2.get(i5)).invalidateZoomController(C0816m.this.f2345b.getSZ());
                            }
                        }
                    }
                    if (!C0816m.this.f2377z.isIndoorSwitchEnabled()) {
                        if (C0816m.this.f2377z.isIndoorSwitchEnabled() || !c0607egMo1701e.m1659b()) {
                            return;
                        }
                        C0816m.this.f2377z.setIndoorSwitchEnabled(false);
                        return;
                    }
                    if (!c0607egMo1701e.m1659b()) {
                        C0816m.this.f2377z.setIndoorSwitchEnabled(true);
                    }
                    C0816m.this.f2361j.post(new Runnable() { // from class: com.amap.api.col.3sl.m.b.2
                        @Override // java.lang.Runnable
                        public final void run() {
                            try {
                                c0607egMo1701e.m1658a(C0816m.this.f2354c.floor_names);
                                c0607egMo1701e.m1656a(C0816m.this.f2354c.activeFloorName);
                                if (c0607egMo1701e.m1659b()) {
                                    return;
                                }
                                c0607egMo1701e.m1657a(true);
                            } catch (Throwable th3) {
                                th3.printStackTrace();
                            }
                        }
                    });
                } catch (Throwable th3) {
                    th3.printStackTrace();
                }
            }
        }
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void beforeDrawLabel(int i, GLMapState gLMapState) {
        m3277j();
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            gLMapEngine.pushRendererState();
        }
        this.f2349bd = this.f2269D.draw(0, this.f2324af, this.f2360i) ? this.f2349bd : this.f2349bd + 1;
        GLMapEngine gLMapEngine2 = this.f2357f;
        if (gLMapEngine2 != null) {
            gLMapEngine2.popRendererState();
        }
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void afterDrawLabel(int i, GLMapState gLMapState) {
        m3277j();
        C1134b c1134b = this.f2317aY;
        if (c1134b != null) {
            c1134b.m4770e();
        }
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            gLMapEngine.pushRendererState();
        }
        this.f2349bd = this.f2269D.draw(1, this.f2324af, this.f2360i) ? this.f2349bd : this.f2349bd + 1;
        GLMapEngine gLMapEngine2 = this.f2357f;
        if (gLMapEngine2 != null) {
            gLMapEngine2.popRendererState();
        }
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void afterRendererOver(int i, GLMapState gLMapState) {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            gLMapEngine.pushRendererState();
        }
        this.f2269D.draw(2, this.f2324af, this.f2360i);
        GLMapEngine gLMapEngine2 = this.f2357f;
        if (gLMapEngine2 != null) {
            gLMapEngine2.popRendererState();
        }
        CustomRenderer customRenderer = this.f2325ag;
        if (customRenderer != null) {
            customRenderer.onDrawFrame(null);
        }
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void afterDrawFrame(int i, GLMapState gLMapState) {
        float mapZoomer = gLMapState.getMapZoomer();
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine == null || (!gLMapEngine.isInMapAction(i) && !this.f2357f.isInMapAnimation(i))) {
            int i2 = this.f2327ai;
            if (i2 != -1) {
                this.f2332an.setRenderFps(i2);
            } else {
                this.f2332an.setRenderFps(15.0f);
            }
            if (this.f2335aq != mapZoomer) {
                this.f2335aq = mapZoomer;
            }
        }
        if (this.f2344az) {
            return;
        }
        this.f2344az = true;
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void afterAnimation() {
        redrawInfoWindow();
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void onMapPOIClick(MapPoi mapPoi) {
        List listM3644a;
        MapConfig mapConfig = this.f2345b;
        if (mapConfig == null || !mapConfig.isTouchPoiEnable() || (listM3644a = this.f2372u.m3644a(AMap.OnPOIClickListener.class.hashCode())) == null || listM3644a.size() <= 0 || mapPoi == null) {
            return;
        }
        Message messageObtain = Message.obtain();
        messageObtain.what = 20;
        messageObtain.obj = new Poi(mapPoi.getName(), new LatLng(mapPoi.getLatitude(), mapPoi.getLongitude()), mapPoi.getPoiid());
        this.f2361j.sendMessage(messageObtain);
    }

    @Override // com.autonavi.base.amap.mapcore.interfaces.IAMapListener
    public final void onMapBlankClick(double d2, double d3) {
        m3229a(d2, d3);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final long createGLOverlay(int i) {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            return gLMapEngine.createOverlay(this.f2271F, i);
        }
        return 0L;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final long getGlOverlayMgrPtr() {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            return gLMapEngine.getGlOverlayMgrPtr(this.f2271F);
        }
        return 0L;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final CrossOverlay addCrossVector(CrossOverlayOptions crossOverlayOptions) {
        if (crossOverlayOptions == null || crossOverlayOptions.getRes() == null) {
            return null;
        }
        final CrossVectorOverlay crossVectorOverlay = new CrossVectorOverlay(this.f2271F, getContext(), this);
        if (crossOverlayOptions != null) {
            crossVectorOverlay.setAttribute(crossOverlayOptions.getAttribute());
        }
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.36
            @Override // java.lang.Runnable
            public final void run() {
                GLOverlayBundle overlayBundle;
                if (C0816m.this.f2357f == null || (overlayBundle = C0816m.this.f2357f.getOverlayBundle(C0816m.this.f2271F)) == null) {
                    return;
                }
                overlayBundle.addOverlay(crossVectorOverlay);
            }
        });
        crossVectorOverlay.resumeMarker(crossOverlayOptions.getRes());
        return new CrossOverlay(crossOverlayOptions, crossVectorOverlay);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final RouteOverlay addNaviRouteOverlay() {
        final RouteOverlayInner routeOverlayInner = new RouteOverlayInner(this.f2271F, getContext(), this);
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.37
            @Override // java.lang.Runnable
            public final void run() {
                GLOverlayBundle overlayBundle;
                if (C0816m.this.f2357f == null || (overlayBundle = C0816m.this.f2357f.getOverlayBundle(C0816m.this.f2271F)) == null) {
                    return;
                }
                overlayBundle.addOverlay(routeOverlayInner);
            }
        });
        return new RouteOverlay(routeOverlayInner);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void addOverlayTexture(int i, GLTextureProperty gLTextureProperty) {
        GLOverlayBundle overlayBundle;
        try {
            GLMapEngine gLMapEngine = this.f2357f;
            if (gLMapEngine != null && (overlayBundle = gLMapEngine.getOverlayBundle(i)) != null && gLTextureProperty != null && gLTextureProperty.mBitmap != null) {
                this.f2357f.addOverlayTexture(i, gLTextureProperty);
                overlayBundle.addOverlayTextureItem(gLTextureProperty.mId, gLTextureProperty.mAnchor, gLTextureProperty.mXRatio, gLTextureProperty.mYRatio, gLTextureProperty.mBitmap.getWidth(), gLTextureProperty.mBitmap.getHeight());
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final int createOverlayTexture(int i, Bitmap bitmap) {
        try {
            GLMapEngine gLMapEngine = this.f2357f;
            if (gLMapEngine == null || bitmap == null) {
                return -1;
            }
            return gLMapEngine.createOverlayTexture(i, bitmap);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
        return -1;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void onAMapAppResourceRequest(AMapAppRequestParam aMapAppRequestParam) {
        C0877r c0877r = this.f2372u;
        if (c0877r == null) {
            return;
        }
        for (AMap.AMapAppResourceRequestListener aMapAppResourceRequestListener : c0877r.m3644a(AMap.AMapAppResourceRequestListener.class.hashCode())) {
            if (aMapAppResourceRequestListener != null) {
                aMapAppResourceRequestListener.onRequest(aMapAppRequestParam);
            }
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setTerrainAuth(boolean z) {
        GLMapEngine gLMapEngine;
        if (this.f2272G.get() || (gLMapEngine = this.f2357f) == null) {
            return;
        }
        gLMapEngine.setTerrainAuth(z);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setCustomMapStylePath(String str) {
        if (TextUtils.isEmpty(str) || str.equals(this.f2345b.getCustomStylePath())) {
            return;
        }
        this.f2345b.setCustomStylePath(str);
        this.f2266A = true;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setCustomMapStyleID(String str) {
        if (TextUtils.isEmpty(str) || str.equals(this.f2345b.getCustomStyleID())) {
            return;
        }
        this.f2345b.setCustomStyleID(str);
        this.f2266A = true;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setCustomTextureResourcePath(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.f2345b.setCustomTextureResourcePath(str);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setCustomMapStyle(CustomMapStyleOptions customMapStyleOptions) {
        if (customMapStyleOptions != null) {
            try {
                if (m3243a(true, false)) {
                    return;
                }
                if (customMapStyleOptions.isEnable() && (customMapStyleOptions.getStyleId() != null || customMapStyleOptions.getStyleTexturePath() != null || customMapStyleOptions.getStyleTextureData() != null || customMapStyleOptions.getStyleResDataPath() != null || customMapStyleOptions.getStyleResData() != null)) {
                    m3286o();
                }
                this.f2300aH.m3154c();
                this.f2300aH.m3151a(customMapStyleOptions);
                C1134b c1134b = this.f2317aY;
                if (c1134b != null) {
                    c1134b.m4774i();
                }
            } catch (Throwable th) {
                C0598dy.m1540a(th);
                return;
            }
        }
        resetRenderTime();
    }

    @Override // com.amap.api.col.p1093sl.C0789l.a
    /* JADX INFO: renamed from: a */
    public final void mo3157a() {
        C1134b c1134b = this.f2317aY;
        if (c1134b != null) {
            c1134b.m4774i();
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final MyLocationStyle getMyLocationStyle() throws RemoteException {
        C0559cm c0559cm = this.f2276K;
        if (c0559cm != null) {
            return c0559cm.m1247a();
        }
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void reloadMapCustomStyle() {
        C0789l c0789l = this.f2300aH;
        if (c0789l != null) {
            c0789l.m3153b();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setMapCustomEnable(boolean z, boolean z2) {
        C0566ct c0566ct;
        if (this.f2341aw && !this.f2272G.get()) {
            boolean z3 = z2 ? z2 : false;
            if (TextUtils.isEmpty(this.f2345b.getCustomStylePath()) && TextUtils.isEmpty(this.f2345b.getCustomStyleID())) {
                return;
            }
            if (z) {
                try {
                    if (this.f2345b.isProFunctionAuthEnable() && !TextUtils.isEmpty(this.f2345b.getCustomStyleID()) && (c0566ct = this.f2329ak) != null) {
                        c0566ct.m1281a(this.f2345b.getCustomStyleID());
                        this.f2329ak.m1282b();
                    }
                } catch (Throwable th) {
                    th.printStackTrace();
                    C0598dy.m1540a(th);
                    return;
                }
            }
            if (z2 || this.f2266A || (this.f2345b.isCustomStyleEnable() ^ z)) {
                m3239a(z, (byte[]) null, z3);
            }
            this.f2266A = false;
            return;
        }
        this.f2305aM.f2459b = true;
        this.f2305aM.f2460c = z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setMapCustomEnable(boolean z) {
        if (z) {
            m3286o();
        }
        setMapCustomEnable(z, false);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setCustomMapStyle(boolean z, byte[] bArr) {
        m3239a(z, bArr, false);
    }

    /* JADX INFO: renamed from: a */
    private void m3239a(boolean z, byte[] bArr, boolean z2) {
        C0575db c0575dbM1406a;
        try {
            this.f2345b.setCustomStyleEnable(z);
            boolean z3 = false;
            if (this.f2345b.isHideLogoEnable()) {
                this.f2377z.setLogoEnable(!z);
            }
            if (z) {
                m3302c(this.f2271F, true);
                C0574da c0574da = new C0574da();
                MyTrafficStyle myTrafficStyle = this.f2291Z;
                if (myTrafficStyle != null && myTrafficStyle.getTrafficRoadBackgroundColor() != -1) {
                    c0574da.m1408a(this.f2291Z.getTrafficRoadBackgroundColor());
                }
                if (this.f2345b.isProFunctionAuthEnable() && !TextUtils.isEmpty(this.f2345b.getCustomTextureResourcePath())) {
                    z3 = true;
                }
                StyleItem[] styleItemArrM1411c = null;
                if (bArr != null) {
                    c0575dbM1406a = c0574da.m1407a(bArr, z3);
                    if (c0575dbM1406a != null && (styleItemArrM1411c = c0575dbM1406a.m1411c()) != null) {
                        this.f2345b.setUseProFunction(true);
                    }
                } else {
                    c0575dbM1406a = null;
                }
                if (styleItemArrM1411c == null && (c0575dbM1406a = c0574da.m1406a(this.f2345b.getCustomStylePath(), z3)) != null) {
                    styleItemArrM1411c = c0575dbM1406a.m1411c();
                }
                if (c0574da.m1405a() != 0) {
                    this.f2345b.setCustomBackgroundColor(c0574da.m1405a());
                }
                if (c0575dbM1406a == null || c0575dbM1406a.m1412d() == null) {
                    m3240a(styleItemArrM1411c, z2);
                    return;
                } else {
                    if (this.f2330al != null) {
                        this.f2330al.m1292a((String) c0575dbM1406a.m1412d());
                        this.f2330al.m1291a(c0575dbM1406a);
                        this.f2330al.m1293b();
                        return;
                    }
                    return;
                }
            }
            m3302c(this.f2271F, false);
            m3296a(this.f2271F, this.f2345b.getMapStyleMode(), this.f2345b.getMapStyleTime());
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.amap.api.col.p1093sl.C0568cv.a
    /* JADX INFO: renamed from: a */
    public final void mo1294a(String str, C0575db c0575db) {
        setCustomTextureResourcePath(str);
        if (!this.f2345b.isCustomStyleEnable() || c0575db == null) {
            return;
        }
        m3240a(c0575db.m1411c(), false);
    }

    /* JADX INFO: renamed from: a */
    private void m3240a(StyleItem[] styleItemArr, boolean z) {
        if (z || (styleItemArr != null && styleItemArr.length > 0)) {
            m3232a(this.f2271F, 0, 0, true, styleItemArr);
            C0595dv.m1493a(this.f2356e, true);
        } else {
            C0595dv.m1493a(this.f2356e, false);
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void removeEngineGLOverlay(final BaseMapOverlay baseMapOverlay) {
        if (this.f2357f != null) {
            queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.38
                @Override // java.lang.Runnable
                public final void run() {
                    C0816m.this.f2357f.getOverlayBundle(C0816m.this.f2271F).removeOverlay(baseMapOverlay);
                }
            });
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float[] getFinalMatrix() {
        MapConfig mapConfig = this.f2345b;
        return mapConfig != null ? mapConfig.getMvpMatrix() : this.f2364m;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final String createId(String str) {
        IGlOverlayLayer iGlOverlayLayer = this.f2269D;
        if (iGlOverlayLayer != null) {
            return iGlOverlayLayer.createId(str);
        }
        return null;
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void showLogoEnabled(boolean z) {
        if (this.f2272G.get()) {
            return;
        }
        this.f2268C.mo1704f(Boolean.valueOf(z));
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float[] getViewMatrix() {
        MapConfig mapConfig = this.f2345b;
        return mapConfig != null ? mapConfig.getViewMatrix() : this.f2365n;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final float[] getProjectionMatrix() {
        MapConfig mapConfig = this.f2345b;
        return mapConfig != null ? mapConfig.getProjectionMatrix() : this.f2366o;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void changeSurface(GL10 gl10, int i, int i2) {
        try {
            changeSurface(1, gl10, i, i2);
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void createSurface(GL10 gl10, EGLConfig eGLConfig) {
        try {
            this.f2331am = Thread.currentThread().getId();
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
        }
        try {
            createSurface(1, gl10, eGLConfig);
        } catch (Throwable th2) {
            th2.printStackTrace();
            C0598dy.m1540a(th2);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void renderSurface(GL10 gl10) {
        drawFrame(gl10);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean canStopMapRender() {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine == null) {
            return true;
        }
        gLMapEngine.canStopMapRender(this.f2271F);
        return true;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void getLatLngRect(DPoint[] dPointArr) {
        try {
            Rectangle geoRectangle = this.f2345b.getGeoRectangle();
            if (geoRectangle != null) {
                IPoint[] clipRect = geoRectangle.getClipRect();
                for (int i = 0; i < 4; i++) {
                    GLMapState.geo2LonLat(clipRect[i].x, clipRect[i].y, dPointArr[i]);
                }
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void checkMapState(IGLMapState iGLMapState) {
        if (this.f2345b == null || this.f2272G.get()) {
            return;
        }
        LatLngBounds limitLatLngBounds = this.f2345b.getLimitLatLngBounds();
        try {
            if (limitLatLngBounds != null) {
                IPoint[] limitIPoints = this.f2345b.getLimitIPoints();
                if (limitIPoints == null) {
                    IPoint iPointObtain = IPoint.obtain();
                    GLMapState.lonlat2Geo(limitLatLngBounds.northeast.longitude, limitLatLngBounds.northeast.latitude, iPointObtain);
                    IPoint iPointObtain2 = IPoint.obtain();
                    GLMapState.lonlat2Geo(limitLatLngBounds.southwest.longitude, limitLatLngBounds.southwest.latitude, iPointObtain2);
                    IPoint[] iPointArr = {iPointObtain, iPointObtain2};
                    this.f2345b.setLimitIPoints(iPointArr);
                    limitIPoints = iPointArr;
                }
                float fM1520a = C0598dy.m1520a(this.f2345b, limitIPoints[0].x, limitIPoints[0].y, limitIPoints[1].x, limitIPoints[1].y, getMapWidth(), getMapHeight());
                float mapZoomer = iGLMapState.getMapZoomer();
                if (this.f2345b.isSetLimitZoomLevel()) {
                    float maxZoomLevel = this.f2345b.getMaxZoomLevel();
                    float minZoomLevel = this.f2345b.getMinZoomLevel();
                    float fMax = Math.max(fM1520a, Math.min(mapZoomer, maxZoomLevel));
                    if (fM1520a <= maxZoomLevel) {
                        maxZoomLevel = fMax;
                    }
                    fM1520a = maxZoomLevel < minZoomLevel ? minZoomLevel : maxZoomLevel;
                } else if (fM1520a <= 0.0f || mapZoomer >= fM1520a) {
                    fM1520a = mapZoomer;
                }
                iGLMapState.setMapZoomer(fM1520a);
                IPoint iPointObtain3 = IPoint.obtain();
                iGLMapState.getMapGeoCenter(iPointObtain3);
                int[] iArrM1557a = C0598dy.m1557a(limitIPoints[0].x, limitIPoints[0].y, limitIPoints[1].x, limitIPoints[1].y, this.f2345b, iGLMapState, iPointObtain3.x, iPointObtain3.y);
                iGLMapState.setMapGeoCenter(iArrM1557a[0], iArrM1557a[1]);
                iPointObtain3.recycle();
                return;
            }
            if (this.f2345b.isSetLimitZoomLevel()) {
                iGLMapState.setMapZoomer(Math.max(this.f2345b.getMinZoomLevel(), Math.min(iGLMapState.getMapZoomer(), this.f2345b.getMaxZoomLevel())));
            }
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setRenderMode(int i) {
        try {
            IGLSurfaceView iGLSurfaceView = this.f2267B;
            if (iGLSurfaceView != null) {
                iGLSurfaceView.setRenderMode(i);
            }
        } catch (Throwable unused) {
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void changeSize(int i, int i2) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            this.f2358g = i;
            this.f2359h = i2;
            mapConfig.setMapWidth(i);
            this.f2345b.setMapHeight(i2);
        }
    }

    /* JADX INFO: renamed from: a */
    public final Size m3295a(Size size) {
        Size size2 = new Size(getMapWidth(), getMapHeight());
        m3231a(getNativeEngineID(), 0, 0, size.getWidth(), size.getHeight(), size.getWidth(), size.getHeight());
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(size.getWidth(), size.getHeight());
        getGLMapView().setLayoutParams(layoutParams);
        this.f2268C.mo1703f().setLayoutParams(layoutParams);
        changeSize(size.getWidth(), size.getHeight());
        m3248b(false);
        return size2;
    }

    /* JADX INFO: renamed from: b */
    public final void m3301b(Size size) {
        m3231a(getNativeEngineID(), 0, 0, size.getWidth(), size.getHeight(), size.getWidth(), size.getHeight());
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-1, -1);
        getGLMapView().setLayoutParams(layoutParams);
        this.f2268C.mo1703f().setLayoutParams(layoutParams);
        changeSize(size.getWidth(), size.getHeight());
        m3248b(true);
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void setHideLogoEnble(boolean z) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            mapConfig.setHideLogoEnble(z);
            if (this.f2345b.isCustomStyleEnable()) {
                this.f2377z.setLogoEnable(!z);
            }
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void changeLogoIconStyle(String str, boolean z, int i) {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            interfaceC0610ej.mo1690a(str, Boolean.valueOf(z), Integer.valueOf(i));
        }
        C0500ah c0500ah = this.f2377z;
        if (c0500ah != null) {
            c0500ah.requestRefreshLogo();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final void refreshLogo() {
        InterfaceC0610ej interfaceC0610ej = this.f2268C;
        if (interfaceC0610ej != null) {
            interfaceC0610ej.mo1695c();
        }
    }

    @Override // com.autonavi.base.amap.api.mapcore.IAMapDelegate
    public final float getUnitLengthByZoom(int i) {
        GLMapState gLMapState = new GLMapState(this.f2271F, this.f2357f.getNativeInstance());
        gLMapState.setMapZoomer(i);
        gLMapState.recalculate();
        float gLUnitWithWin = gLMapState.getGLUnitWithWin(1);
        gLMapState.recycle();
        return gLUnitWithWin;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void setTouchPoiEnable(boolean z) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            mapConfig.setTouchPoiEnable(z);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final boolean isTouchPoiEnable() {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            return mapConfig.isTouchPoiEnable();
        }
        return true;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getSY() {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            return (int) mapConfig.getSY();
        }
        return -1;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int getSX() {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            return (int) mapConfig.getSX();
        }
        return -1;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final long getNativeMapController() {
        GLMapEngine gLMapEngine = this.f2357f;
        if (gLMapEngine != null) {
            return gLMapEngine.getNativeMapController(this.f2271F);
        }
        return 0L;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnCameraChangeListener(AMap.OnCameraChangeListener onCameraChangeListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnCameraChangeListener.class.hashCode()), onCameraChangeListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMapClickListener(AMap.OnMapClickListener onMapClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMapClickListener.class.hashCode()), onMapClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMarkerDragListener(AMap.OnMarkerDragListener onMarkerDragListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMarkerDragListener.class.hashCode()), onMarkerDragListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMapLoadedListener(AMap.OnMapLoadedListener onMapLoadedListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMapLoadedListener.class.hashCode()), onMapLoadedListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMapTouchListener(AMap.OnMapTouchListener onMapTouchListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMapTouchListener.class.hashCode()), onMapTouchListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMarkerClickListener(AMap.OnMarkerClickListener onMarkerClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMarkerClickListener.class.hashCode()), onMarkerClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnPolylineClickListener(AMap.OnPolylineClickListener onPolylineClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnPolylineClickListener.class.hashCode()), onPolylineClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnPOIClickListener(AMap.OnPOIClickListener onPOIClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnPOIClickListener.class.hashCode()), onPOIClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMapLongClickListener(AMap.OnMapLongClickListener onMapLongClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMapLongClickListener.class.hashCode()), onMapLongClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnInfoWindowClickListener(AMap.OnInfoWindowClickListener onInfoWindowClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnInfoWindowClickListener.class.hashCode()), onInfoWindowClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnIndoorBuildingActiveListener(AMap.OnIndoorBuildingActiveListener onIndoorBuildingActiveListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnIndoorBuildingActiveListener.class.hashCode()), onIndoorBuildingActiveListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addOnMyLocationChangeListener(AMap.OnMyLocationChangeListener onMyLocationChangeListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.OnMyLocationChangeListener.class.hashCode()), onMyLocationChangeListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnCameraChangeListener(AMap.OnCameraChangeListener onCameraChangeListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnCameraChangeListener.class.hashCode()), onCameraChangeListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMapClickListener(AMap.OnMapClickListener onMapClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMapClickListener.class.hashCode()), onMapClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMarkerDragListener(AMap.OnMarkerDragListener onMarkerDragListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMarkerDragListener.class.hashCode()), onMarkerDragListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMapLoadedListener(AMap.OnMapLoadedListener onMapLoadedListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMapLoadedListener.class.hashCode()), onMapLoadedListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMapTouchListener(AMap.OnMapTouchListener onMapTouchListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMapTouchListener.class.hashCode()), onMapTouchListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMarkerClickListener(AMap.OnMarkerClickListener onMarkerClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMarkerClickListener.class.hashCode()), onMarkerClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnPolylineClickListener(AMap.OnPolylineClickListener onPolylineClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnPolylineClickListener.class.hashCode()), onPolylineClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnPOIClickListener(AMap.OnPOIClickListener onPOIClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnPOIClickListener.class.hashCode()), onPOIClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMapLongClickListener(AMap.OnMapLongClickListener onMapLongClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMapLongClickListener.class.hashCode()), onMapLongClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnInfoWindowClickListener(AMap.OnInfoWindowClickListener onInfoWindowClickListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnInfoWindowClickListener.class.hashCode()), onInfoWindowClickListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnIndoorBuildingActiveListener(AMap.OnIndoorBuildingActiveListener onIndoorBuildingActiveListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnIndoorBuildingActiveListener.class.hashCode()), onIndoorBuildingActiveListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeOnMyLocationChangeListener(AMap.OnMyLocationChangeListener onMyLocationChangeListener) throws RemoteException {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.OnMyLocationChangeListener.class.hashCode()), onMyLocationChangeListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addAMapAppResourceListener(AMap.AMapAppResourceRequestListener aMapAppResourceRequestListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.AMapAppResourceRequestListener.class.hashCode()), aMapAppResourceRequestListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeAMapAppResourceListener(AMap.AMapAppResourceRequestListener aMapAppResourceRequestListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.AMapAppResourceRequestListener.class.hashCode()), aMapAppResourceRequestListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final int hideBuildings(final List<LatLng> list) {
        if (this.f2357f == null) {
            return -1;
        }
        FutureTask futureTask = new FutureTask(new Callable<Integer>() { // from class: com.amap.api.col.3sl.m.39
            /* JADX INFO: Access modifiers changed from: private */
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Integer call() throws Exception {
                return Integer.valueOf(C0816m.this.f2357f.hideBuildings(list));
            }
        });
        queueEvent(futureTask);
        try {
            return ((Integer) futureTask.get()).intValue();
        } catch (InterruptedException e) {
            e.printStackTrace();
            return -1;
        } catch (ExecutionException e2) {
            e2.printStackTrace();
            return -1;
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void showHideBuildings(final int i) {
        if (this.f2357f == null) {
            return;
        }
        queueEvent(new Runnable() { // from class: com.amap.api.col.3sl.m.40
            @Override // java.lang.Runnable
            public final void run() {
                C0816m.this.f2357f.showHideBuildings(i);
            }
        });
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void addSignleClickInterceptorListener(AMap.SignleClickInterceptorListener signleClickInterceptorListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3648a(Integer.valueOf(AMap.SignleClickInterceptorListener.class.hashCode()), signleClickInterceptorListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void removeSignleClickInterceptorListener(AMap.SignleClickInterceptorListener signleClickInterceptorListener) {
        C0877r c0877r = this.f2372u;
        if (c0877r != null) {
            c0877r.m3649b(Integer.valueOf(AMap.SignleClickInterceptorListener.class.hashCode()), signleClickInterceptorListener);
        }
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IAMap
    public final void loadWorldVectorMap(boolean z) {
        MapConfig mapConfig = this.f2345b;
        if (mapConfig != null) {
            mapConfig.setAbroadEnable(z);
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m3243a(boolean z, boolean z2) {
        if (z) {
            if (this.f2348bc) {
                C0578de.m1416a("setCustomMapStyle 和 setWorldVectorMapStyle 不能同时使用，setCustomMapStyle将不会生效");
                return true;
            }
            this.f2347bb = true;
        }
        if (!z2) {
            return false;
        }
        if (this.f2347bb) {
            C0578de.m1416a("setCustomMapStyle 和 setWorldVectorMapStyle 不能同时使用，setWorldVectorMapStyle将不会生效");
            return true;
        }
        this.f2348bc = true;
        return false;
    }

    /* JADX INFO: renamed from: r */
    private void m3293r() {
        C0564cr c0564cr = this.f2298aF;
        if (c0564cr != null) {
            c0564cr.m1266a();
            this.f2298aF = null;
        }
    }
}
