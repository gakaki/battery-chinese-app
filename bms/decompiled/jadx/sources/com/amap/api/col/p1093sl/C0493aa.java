package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.GestureDetector;
import android.view.MotionEvent;
import com.amap.api.col.p1093sl.C0509aq;
import com.amap.api.col.p1093sl.C0510ar;
import com.amap.api.col.p1093sl.C0512at;
import com.amap.api.col.p1093sl.C0513au;
import com.amap.api.maps.model.AMapGestureListener;
import com.amap.api.maps.utils.SpatialRelationUtil;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.mapcore.message.HoverGestureMapMessage;
import com.autonavi.base.amap.mapcore.message.MoveGestureMapMessage;
import com.autonavi.base.amap.mapcore.message.RotateGestureMapMessage;
import com.autonavi.base.amap.mapcore.message.ScaleGestureMapMessage;
import com.autonavi.base.p001ae.gmap.gesture.EAMapPlatformGestureInfo;

/* JADX INFO: renamed from: com.amap.api.col.3sl.aa */
/* JADX INFO: compiled from: GlMapGestureDetector.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0493aa {

    /* JADX INFO: renamed from: a */
    IAMapDelegate f114a;

    /* JADX INFO: renamed from: b */
    Context f115b;

    /* JADX INFO: renamed from: c */
    GestureDetector f116c;

    /* JADX INFO: renamed from: d */
    public AMapGestureListener f117d;

    /* JADX INFO: renamed from: e */
    private C0512at f118e;

    /* JADX INFO: renamed from: f */
    private C0510ar f119f;

    /* JADX INFO: renamed from: g */
    private C0509aq f120g;

    /* JADX INFO: renamed from: h */
    private C0513au f121h;

    /* JADX INFO: renamed from: r */
    private int f131r;

    /* JADX INFO: renamed from: s */
    private int f132s;

    /* JADX INFO: renamed from: i */
    private boolean f122i = false;

    /* JADX INFO: renamed from: j */
    private int f123j = 0;

    /* JADX INFO: renamed from: k */
    private int f124k = 0;

    /* JADX INFO: renamed from: l */
    private int f125l = 0;

    /* JADX INFO: renamed from: m */
    private int f126m = 0;

    /* JADX INFO: renamed from: n */
    private int f127n = 0;

    /* JADX INFO: renamed from: o */
    private boolean f128o = false;

    /* JADX INFO: renamed from: p */
    private boolean f129p = false;

    /* JADX INFO: renamed from: q */
    private boolean f130q = true;

    /* JADX INFO: renamed from: t */
    private Handler f133t = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: a */
    public final void m795a() {
        this.f123j = 0;
        this.f125l = 0;
        this.f124k = 0;
        this.f126m = 0;
        this.f127n = 0;
    }

    /* JADX INFO: renamed from: a */
    public final void m797a(AMapGestureListener aMapGestureListener) {
        this.f117d = aMapGestureListener;
    }

    /* JADX INFO: renamed from: b */
    public final int m799b() {
        return this.f131r;
    }

    /* JADX INFO: renamed from: c */
    public final int m800c() {
        return this.f132s;
    }

    /* JADX INFO: renamed from: g */
    static /* synthetic */ int m787g(C0493aa c0493aa) {
        int i = c0493aa.f124k;
        c0493aa.f124k = i + 1;
        return i;
    }

    /* JADX INFO: renamed from: h */
    static /* synthetic */ int m788h(C0493aa c0493aa) {
        int i = c0493aa.f125l;
        c0493aa.f125l = i + 1;
        return i;
    }

    /* JADX INFO: renamed from: l */
    static /* synthetic */ int m792l(C0493aa c0493aa) {
        int i = c0493aa.f123j;
        c0493aa.f123j = i + 1;
        return i;
    }

    /* JADX INFO: renamed from: m */
    static /* synthetic */ int m793m(C0493aa c0493aa) {
        int i = c0493aa.f126m;
        c0493aa.f126m = i + 1;
        return i;
    }

    /* JADX INFO: renamed from: n */
    static /* synthetic */ boolean m794n(C0493aa c0493aa) {
        c0493aa.f130q = true;
        return true;
    }

    public C0493aa(IAMapDelegate iAMapDelegate) {
        byte b2 = 0;
        this.f115b = iAMapDelegate.getContext();
        this.f114a = iAMapDelegate;
        a aVar = new a(this, b2);
        GestureDetector gestureDetector = new GestureDetector(this.f115b, aVar, this.f133t);
        this.f116c = gestureDetector;
        gestureDetector.setOnDoubleTapListener(aVar);
        this.f118e = new C0512at(this.f115b, new d(this, b2));
        this.f119f = new C0510ar(this.f115b, new c(this, b2));
        this.f120g = new C0509aq(this.f115b, new b(this, b2));
        this.f121h = new C0513au(this.f115b, new e(this, b2));
    }

    /* JADX INFO: renamed from: a */
    public final void m796a(int i, int i2) {
        this.f131r = i;
        this.f132s = i2;
        C0512at c0512at = this.f118e;
        if (c0512at != null) {
            c0512at.m898a(i, i2);
        }
        C0510ar c0510ar = this.f119f;
        if (c0510ar != null) {
            c0510ar.m882a(i, i2);
        }
        C0509aq c0509aq = this.f120g;
        if (c0509aq != null) {
            c0509aq.m882a(i, i2);
        }
        C0513au c0513au = this.f121h;
        if (c0513au != null) {
            c0513au.m882a(i, i2);
        }
    }

    /* JADX INFO: renamed from: a */
    public final boolean m798a(MotionEvent motionEvent) {
        if (this.f127n < motionEvent.getPointerCount()) {
            this.f127n = motionEvent.getPointerCount();
        }
        if ((motionEvent.getAction() & 255) == 0) {
            this.f129p = false;
            this.f130q = false;
        }
        if (motionEvent.getAction() == 6 && motionEvent.getPointerCount() > 0) {
            this.f129p = true;
        }
        if (this.f128o && this.f127n >= 2) {
            this.f128o = false;
        }
        try {
            int[] iArr = {0, 0};
            IAMapDelegate iAMapDelegate = this.f114a;
            if (iAMapDelegate != null && iAMapDelegate.getGLMapView() != null) {
                this.f114a.getGLMapView().getLocationOnScreen(iArr);
            }
            if (this.f117d != null) {
                if (motionEvent.getAction() == 0) {
                    this.f117d.onDown(motionEvent.getX(), motionEvent.getY());
                } else if (motionEvent.getAction() == 1) {
                    this.f117d.onUp(motionEvent.getX(), motionEvent.getY());
                }
            }
            this.f116c.onTouchEvent(motionEvent);
            this.f120g.m886b(motionEvent, iArr[0], iArr[1]);
            if (!this.f122i || this.f126m <= 0) {
                this.f121h.m886b(motionEvent, iArr[0], iArr[1]);
                if (!this.f128o) {
                    this.f118e.m899a(motionEvent);
                    this.f119f.m886b(motionEvent, iArr[0], iArr[1]);
                }
            }
            return true;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.aa$a */
    /* JADX INFO: compiled from: GlMapGestureDetector.java */
    private class a implements GestureDetector.OnDoubleTapListener, GestureDetector.OnGestureListener {

        /* JADX INFO: renamed from: a */
        float f134a;

        /* JADX INFO: renamed from: b */
        long f135b;

        /* JADX INFO: renamed from: d */
        private int f137d;

        /* JADX INFO: renamed from: e */
        private EAMapPlatformGestureInfo f138e;

        @Override // android.view.GestureDetector.OnGestureListener
        public final boolean onSingleTapUp(MotionEvent motionEvent) {
            return false;
        }

        private a() {
            this.f137d = 0;
            this.f134a = 0.0f;
            this.f138e = new EAMapPlatformGestureInfo();
            this.f135b = 0L;
        }

        /* synthetic */ a(C0493aa c0493aa, byte b) {
            this();
        }

        @Override // android.view.GestureDetector.OnGestureListener
        public final boolean onDown(MotionEvent motionEvent) {
            C0493aa.this.f128o = false;
            return true;
        }

        @Override // android.view.GestureDetector.OnGestureListener
        public final boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            if (C0493aa.this.f117d != null) {
                C0493aa.this.f117d.onFling(f, f2);
            }
            try {
                if (C0493aa.this.f114a.getUiSettings().isScrollGesturesEnabled() && C0493aa.this.f126m <= 0 && C0493aa.this.f124k <= 0 && C0493aa.this.f125l == 0 && !C0493aa.this.f130q) {
                    this.f138e.mGestureState = 3;
                    this.f138e.mGestureType = 3;
                    this.f138e.mLocation = new float[]{motionEvent2.getX(), motionEvent2.getY()};
                    int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e);
                    C0493aa.this.f114a.onFling();
                    C0493aa.this.f114a.getGLMapEngine().startMapSlidAnim(engineIDWithGestureInfo, new Point((int) motionEvent2.getX(), (int) motionEvent2.getY()), f, f2);
                }
                return true;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onFling");
                th.printStackTrace();
                return true;
            }
        }

        @Override // android.view.GestureDetector.OnGestureListener
        public final void onLongPress(MotionEvent motionEvent) {
            if (C0493aa.this.f127n == 1) {
                this.f138e.mGestureState = 3;
                this.f138e.mGestureType = 7;
                this.f138e.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
                C0493aa.this.f114a.onLongPress(C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e), motionEvent);
                if (C0493aa.this.f117d != null) {
                    C0493aa.this.f117d.onLongPress(motionEvent.getX(), motionEvent.getY());
                }
            }
        }

        @Override // android.view.GestureDetector.OnGestureListener
        public final boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
            if (C0493aa.this.f117d == null) {
                return false;
            }
            C0493aa.this.f117d.onScroll(f, f2);
            return false;
        }

        @Override // android.view.GestureDetector.OnGestureListener
        public final void onShowPress(MotionEvent motionEvent) {
            try {
                this.f138e.mGestureState = 3;
                this.f138e.mGestureType = 7;
                this.f138e.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
                C0493aa.this.f114a.getGLMapEngine().clearAnimations(C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e), false);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }

        @Override // android.view.GestureDetector.OnDoubleTapListener
        public final boolean onDoubleTap(MotionEvent motionEvent) {
            C0493aa.this.f116c.setIsLongpressEnabled(false);
            this.f137d = motionEvent.getPointerCount();
            if (C0493aa.this.f117d != null) {
                C0493aa.this.f117d.onDoubleTap(motionEvent.getX(), motionEvent.getY());
            }
            return false;
        }

        @Override // android.view.GestureDetector.OnDoubleTapListener
        public final boolean onDoubleTapEvent(MotionEvent motionEvent) {
            if (this.f137d < motionEvent.getPointerCount()) {
                this.f137d = motionEvent.getPointerCount();
            }
            int action = motionEvent.getAction() & 255;
            if (this.f137d != 1) {
                return false;
            }
            try {
                if (!C0493aa.this.f114a.getUiSettings().isZoomGesturesEnabled()) {
                    C0493aa.this.f116c.setIsLongpressEnabled(true);
                    return false;
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onDoubleTapEvent");
                th.printStackTrace();
            }
            if (action == 0) {
                this.f138e.mGestureState = 1;
                this.f138e.mGestureType = 9;
                this.f138e.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
                int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e);
                this.f134a = motionEvent.getY();
                C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, ScaleGestureMapMessage.obtain(100, 1.0f, 0, 0));
                this.f135b = SystemClock.uptimeMillis();
                return true;
            }
            if (action == 2) {
                C0493aa.this.f128o = true;
                float y = this.f134a - motionEvent.getY();
                if (Math.abs(y) < 20.0f) {
                    return true;
                }
                this.f138e.mGestureState = 2;
                this.f138e.mGestureType = 9;
                this.f138e.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
                C0493aa.this.f114a.addGestureMapMessage(C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e), ScaleGestureMapMessage.obtain(101, (y * 4.0f) / C0493aa.this.f114a.getMapHeight(), 0, 0));
                this.f134a = motionEvent.getY();
                return true;
            }
            this.f138e.mGestureState = 3;
            this.f138e.mGestureType = 9;
            this.f138e.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
            int engineIDWithGestureInfo2 = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e);
            C0493aa.this.f116c.setIsLongpressEnabled(true);
            C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo2, ScaleGestureMapMessage.obtain(102, 1.0f, 0, 0));
            if (action != 1) {
                C0493aa.this.f128o = false;
                return true;
            }
            C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo2, 3);
            long jUptimeMillis = SystemClock.uptimeMillis() - this.f135b;
            if (C0493aa.this.f128o && jUptimeMillis >= 200) {
                C0493aa.this.f128o = false;
                return true;
            }
            return C0493aa.this.f114a.onDoubleTap(engineIDWithGestureInfo2, motionEvent);
        }

        @Override // android.view.GestureDetector.OnDoubleTapListener
        public final boolean onSingleTapConfirmed(MotionEvent motionEvent) {
            if (C0493aa.this.f127n != 1) {
                return false;
            }
            this.f138e.mGestureState = 3;
            this.f138e.mGestureType = 8;
            this.f138e.mLocation = new float[]{motionEvent.getX(), motionEvent.getY()};
            int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f138e);
            if (C0493aa.this.f117d != null) {
                try {
                    C0493aa.this.f117d.onSingleTap(motionEvent.getX(), motionEvent.getY());
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
            return C0493aa.this.f114a.onSingleTapConfirmed(engineIDWithGestureInfo, motionEvent);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.aa$d */
    /* JADX INFO: compiled from: GlMapGestureDetector.java */
    private class d extends C0512at.a {

        /* JADX INFO: renamed from: b */
        private boolean f144b;

        /* JADX INFO: renamed from: c */
        private boolean f145c;

        /* JADX INFO: renamed from: d */
        private boolean f146d;

        /* JADX INFO: renamed from: e */
        private Point f147e;

        /* JADX INFO: renamed from: f */
        private float[] f148f;

        /* JADX INFO: renamed from: g */
        private float f149g;

        /* JADX INFO: renamed from: h */
        private float[] f150h;

        /* JADX INFO: renamed from: i */
        private float f151i;

        /* JADX INFO: renamed from: j */
        private EAMapPlatformGestureInfo f152j;

        private d() {
            this.f144b = false;
            this.f145c = false;
            this.f146d = false;
            this.f147e = new Point();
            this.f148f = new float[10];
            this.f149g = 0.0f;
            this.f150h = new float[10];
            this.f151i = 0.0f;
            this.f152j = new EAMapPlatformGestureInfo();
        }

        /* synthetic */ d(C0493aa c0493aa, byte b) {
            this();
        }

        /* JADX WARN: Removed duplicated region for block: B:27:0x00c8  */
        @Override // com.amap.api.col.p1093sl.C0512at.a
        /* JADX INFO: renamed from: a */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final boolean mo807a(C0512at c0512at) {
            this.f152j.mGestureState = 2;
            this.f152j.mGestureType = 4;
            boolean z = false;
            boolean z2 = true;
            this.f152j.mLocation = new float[]{c0512at.m897a().getX(), c0512at.m897a().getY()};
            int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f152j);
            float fH = c0512at.m906h();
            float fI = c0512at.m907i();
            int iB = (int) c0512at.m900b();
            int iC = (int) c0512at.m901c();
            float fAbs = Math.abs(iB - this.f147e.x);
            float fAbs2 = Math.abs(iC - this.f147e.y);
            this.f147e.x = iB;
            this.f147e.y = iC;
            float fLog = (float) Math.log(fH);
            if (C0493aa.this.f124k <= 0 && Math.abs(fLog) > 0.2f) {
                this.f146d = true;
            }
            try {
                if (C0493aa.this.f114a.getUiSettings().isZoomGesturesEnabled()) {
                    if (!this.f144b && 0.06f < Math.abs(fLog)) {
                        this.f144b = true;
                    }
                    if (this.f144b) {
                        if (0.01f < Math.abs(fLog)) {
                            if (fAbs > 2.0f || fAbs2 > 2.0f) {
                                try {
                                    if (Math.abs(fLog) >= 0.02f) {
                                        if (fI > 0.0f) {
                                            float f = fLog / fI;
                                            this.f149g = f;
                                            this.f148f[C0493aa.this.f124k % 10] = Math.abs(f);
                                            C0493aa.m787g(C0493aa.this);
                                            C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, ScaleGestureMapMessage.obtain(101, fLog, iB, iC));
                                            if (fLog > 0.0f) {
                                                C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 1);
                                            } else {
                                                C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 2);
                                            }
                                        }
                                    }
                                    z = true;
                                } catch (Throwable th) {
                                    th = th;
                                    z = true;
                                    C0759jx.m2895c(th, "GLMapGestrureDetector", "onScaleRotate");
                                    th.printStackTrace();
                                }
                            }
                        }
                    }
                }
            } catch (Throwable th2) {
                th = th2;
            }
            try {
                if (C0493aa.this.f114a.getUiSettings().isRotateGesturesEnabled() && !C0493aa.this.f114a.isLockMapAngle(engineIDWithGestureInfo) && !this.f146d) {
                    float fM911j = c0512at.m911j();
                    if (!this.f145c && Math.abs(fM911j) >= 4.0f) {
                        this.f145c = true;
                    }
                    if (this.f145c && 1.0f < Math.abs(fM911j) && ((fAbs <= 4.0f && fAbs2 <= 4.0f) || Math.abs(fM911j) >= 2.0f)) {
                        float f2 = fM911j / fI;
                        this.f151i = f2;
                        this.f150h[C0493aa.this.f125l % 10] = Math.abs(f2);
                        C0493aa.m788h(C0493aa.this);
                        C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, RotateGestureMapMessage.obtain(101, fM911j, iB, iC));
                        try {
                            C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 6);
                            return true;
                        } catch (Throwable th3) {
                            th = th3;
                            C0759jx.m2895c(th, "GLMapGestrureDetector", "onScaleRotate");
                            th.printStackTrace();
                            return z2;
                        }
                    }
                }
                return z;
            } catch (Throwable th4) {
                th = th4;
                z2 = z;
            }
        }

        @Override // com.amap.api.col.p1093sl.C0512at.a
        /* JADX INFO: renamed from: b */
        public final boolean mo808b(C0512at c0512at) {
            this.f152j.mGestureState = 1;
            this.f152j.mGestureType = 4;
            this.f152j.mLocation = new float[]{c0512at.m897a().getX(), c0512at.m897a().getY()};
            int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f152j);
            int iB = (int) c0512at.m900b();
            int iC = (int) c0512at.m901c();
            this.f146d = false;
            this.f147e.x = iB;
            this.f147e.y = iC;
            this.f144b = false;
            this.f145c = false;
            C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, ScaleGestureMapMessage.obtain(100, 1.0f, iB, iC));
            try {
                if (C0493aa.this.f114a.getUiSettings().isRotateGesturesEnabled() && !C0493aa.this.f114a.isLockMapAngle(engineIDWithGestureInfo)) {
                    C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, RotateGestureMapMessage.obtain(100, C0493aa.this.f114a.getMapAngle(engineIDWithGestureInfo), iB, iC));
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onScaleRotateBegin");
                th.printStackTrace();
            }
            return true;
        }

        /* JADX WARN: Removed duplicated region for block: B:49:0x0132  */
        @Override // com.amap.api.col.p1093sl.C0512at.a
        /* JADX INFO: renamed from: c */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final void mo809c(C0512at c0512at) {
            float f;
            float f2;
            float preciseLevel;
            this.f152j.mGestureState = 3;
            this.f152j.mGestureType = 4;
            this.f152j.mLocation = new float[]{c0512at.m897a().getX(), c0512at.m897a().getY()};
            int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f152j);
            this.f146d = false;
            C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, ScaleGestureMapMessage.obtain(102, 1.0f, 0, 0));
            if (C0493aa.this.f124k > 0) {
                int i = C0493aa.this.f124k > 10 ? 10 : C0493aa.this.f124k;
                float f3 = 0.0f;
                for (int i2 = 0; i2 < 10; i2++) {
                    float[] fArr = this.f148f;
                    f3 += fArr[i2];
                    fArr[i2] = 0.0f;
                }
                float f4 = f3 / i;
                if (0.004f <= f4) {
                    float f5 = f4 * 300.0f;
                    if (f5 >= 1.5f) {
                        f5 = 1.5f;
                    }
                    if (this.f149g < 0.0f) {
                        f5 = -f5;
                    }
                    preciseLevel = C0493aa.this.f114a.getPreciseLevel(engineIDWithGestureInfo) + f5;
                } else {
                    preciseLevel = -9999.0f;
                }
                this.f149g = 0.0f;
                f = preciseLevel;
            } else {
                f = -9999.0f;
            }
            if (C0493aa.this.f114a.isLockMapAngle(engineIDWithGestureInfo)) {
                f2 = -9999.0f;
            } else {
                try {
                    if (C0493aa.this.f114a.getUiSettings().isRotateGesturesEnabled()) {
                        C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, RotateGestureMapMessage.obtain(102, C0493aa.this.f114a.getMapAngle(engineIDWithGestureInfo), 0, 0));
                    }
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "GLMapGestrureDetector", "onScaleRotateEnd");
                    th.printStackTrace();
                }
                if (C0493aa.this.f125l > 0) {
                    C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 6);
                    int i3 = C0493aa.this.f125l > 10 ? 10 : C0493aa.this.f125l;
                    float f6 = 0.0f;
                    for (int i4 = 0; i4 < 10; i4++) {
                        float[] fArr2 = this.f150h;
                        f6 += fArr2[i4];
                        fArr2[i4] = 0.0f;
                    }
                    float f7 = f6 / i3;
                    if (0.1f <= f7) {
                        float f8 = f7 * 200.0f;
                        int mapAngle = ((int) C0493aa.this.f114a.getMapAngle(engineIDWithGestureInfo)) % SpatialRelationUtil.A_CIRCLE_DEGREE;
                        if (f8 >= 60.0f) {
                            f8 = 60.0f;
                        }
                        if (this.f151i < 0.0f) {
                            f8 = -f8;
                        }
                        f2 = ((int) (mapAngle + f8)) % SpatialRelationUtil.A_CIRCLE_DEGREE;
                    } else {
                        f2 = -9999.0f;
                    }
                    this.f149g = 0.0f;
                }
            }
            if (f == -9999.0f && f2 == -9999.0f) {
                return;
            }
            C0493aa.this.f114a.getGLMapEngine().startPivotZoomRotateAnim(engineIDWithGestureInfo, this.f147e, f, (int) f2, 500);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.aa$c */
    /* JADX INFO: compiled from: GlMapGestureDetector.java */
    private class c implements C0510ar.a {

        /* JADX INFO: renamed from: b */
        private EAMapPlatformGestureInfo f142b;

        private c() {
            this.f142b = new EAMapPlatformGestureInfo();
        }

        /* synthetic */ c(C0493aa c0493aa, byte b) {
            this();
        }

        @Override // com.amap.api.col.p1093sl.C0510ar.a
        /* JADX INFO: renamed from: a */
        public final boolean mo804a(C0510ar c0510ar) {
            if (C0493aa.this.f122i) {
                return true;
            }
            try {
                if (C0493aa.this.f114a.getUiSettings().isScrollGesturesEnabled()) {
                    if (!C0493aa.this.f129p) {
                        this.f142b.mGestureState = 2;
                        this.f142b.mGestureType = 3;
                        this.f142b.mLocation = new float[]{c0510ar.m887c().getX(), c0510ar.m887c().getY()};
                        int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f142b);
                        PointF pointFM889d = c0510ar.m889d();
                        float f = C0493aa.this.f123j == 0 ? 4.0f : 1.0f;
                        if (Math.abs(pointFM889d.x) <= f && Math.abs(pointFM889d.y) <= f) {
                            return false;
                        }
                        if (C0493aa.this.f123j == 0) {
                            C0493aa.this.f114a.getGLMapEngine().clearAnimations(engineIDWithGestureInfo, false);
                        }
                        C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, MoveGestureMapMessage.obtain(101, pointFM889d.x, pointFM889d.y, c0510ar.m887c().getX(), c0510ar.m887c().getY()));
                        C0493aa.m792l(C0493aa.this);
                    }
                }
                return true;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onMove");
                th.printStackTrace();
                return true;
            }
        }

        @Override // com.amap.api.col.p1093sl.C0510ar.a
        /* JADX INFO: renamed from: b */
        public final boolean mo805b(C0510ar c0510ar) {
            try {
                if (!C0493aa.this.f114a.getUiSettings().isScrollGesturesEnabled()) {
                    return true;
                }
                this.f142b.mGestureState = 1;
                this.f142b.mGestureType = 3;
                this.f142b.mLocation = new float[]{c0510ar.m887c().getX(), c0510ar.m887c().getY()};
                C0493aa.this.f114a.addGestureMapMessage(C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f142b), MoveGestureMapMessage.obtain(100, 0.0f, 0.0f, c0510ar.m887c().getX(), c0510ar.m887c().getY()));
                return true;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onMoveBegin");
                th.printStackTrace();
                return true;
            }
        }

        @Override // com.amap.api.col.p1093sl.C0510ar.a
        /* JADX INFO: renamed from: c */
        public final void mo806c(C0510ar c0510ar) {
            try {
                if (C0493aa.this.f114a.getUiSettings().isScrollGesturesEnabled()) {
                    this.f142b.mGestureState = 3;
                    this.f142b.mGestureType = 3;
                    this.f142b.mLocation = new float[]{c0510ar.m887c().getX(), c0510ar.m887c().getY()};
                    int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f142b);
                    if (C0493aa.this.f123j > 0) {
                        C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 5);
                    }
                    C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, MoveGestureMapMessage.obtain(102, 0.0f, 0.0f, c0510ar.m887c().getX(), c0510ar.m887c().getY()));
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onMoveEnd");
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.aa$b */
    /* JADX INFO: compiled from: GlMapGestureDetector.java */
    private class b implements C0509aq.a {

        /* JADX INFO: renamed from: b */
        private EAMapPlatformGestureInfo f140b;

        private b() {
            this.f140b = new EAMapPlatformGestureInfo();
        }

        /* synthetic */ b(C0493aa c0493aa, byte b) {
            this();
        }

        @Override // com.amap.api.col.p1093sl.C0509aq.a
        /* JADX INFO: renamed from: a */
        public final boolean mo801a(C0509aq c0509aq) {
            this.f140b.mGestureState = 2;
            this.f140b.mGestureType = 6;
            this.f140b.mLocation = new float[]{c0509aq.m887c().getX(), c0509aq.m887c().getY()};
            try {
                if (!C0493aa.this.f114a.getUiSettings().isTiltGesturesEnabled()) {
                    return true;
                }
                int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f140b);
                if (C0493aa.this.f114a.isLockMapCameraDegree(engineIDWithGestureInfo) || C0493aa.this.f125l > 3) {
                    return false;
                }
                float f = c0509aq.m888d().x;
                float f2 = c0509aq.m888d().y;
                if (!C0493aa.this.f122i) {
                    PointF pointFA = c0509aq.m877a(0);
                    PointF pointFA2 = c0509aq.m877a(1);
                    if (((pointFA.y > 10.0f && pointFA2.y > 10.0f) || (pointFA.y < -10.0f && pointFA2.y < -10.0f)) && Math.abs(f2) > 10.0f && Math.abs(f) < 10.0f) {
                        C0493aa.this.f122i = true;
                    }
                }
                if (C0493aa.this.f122i) {
                    C0493aa.this.f122i = true;
                    float f3 = f2 / 6.0f;
                    if (Math.abs(f3) > 1.0f) {
                        C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, HoverGestureMapMessage.obtain(101, f3));
                        C0493aa.m793m(C0493aa.this);
                    }
                }
                return true;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onHove");
                th.printStackTrace();
                return true;
            }
        }

        @Override // com.amap.api.col.p1093sl.C0509aq.a
        /* JADX INFO: renamed from: b */
        public final boolean mo802b(C0509aq c0509aq) {
            this.f140b.mGestureState = 1;
            this.f140b.mGestureType = 6;
            this.f140b.mLocation = new float[]{c0509aq.m887c().getX(), c0509aq.m887c().getY()};
            try {
                if (!C0493aa.this.f114a.getUiSettings().isTiltGesturesEnabled()) {
                    return true;
                }
                int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f140b);
                if (C0493aa.this.f114a.isLockMapCameraDegree(engineIDWithGestureInfo)) {
                    return false;
                }
                C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, HoverGestureMapMessage.obtain(100, C0493aa.this.f114a.getCameraDegree(engineIDWithGestureInfo)));
                return true;
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onHoveBegin");
                th.printStackTrace();
                return true;
            }
        }

        @Override // com.amap.api.col.p1093sl.C0509aq.a
        /* JADX INFO: renamed from: c */
        public final void mo803c(C0509aq c0509aq) {
            this.f140b.mGestureState = 3;
            this.f140b.mGestureType = 6;
            this.f140b.mLocation = new float[]{c0509aq.m887c().getX(), c0509aq.m887c().getY()};
            try {
                if (C0493aa.this.f114a.getUiSettings().isTiltGesturesEnabled()) {
                    int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f140b);
                    if (C0493aa.this.f114a.isLockMapCameraDegree(engineIDWithGestureInfo)) {
                        return;
                    }
                    if (C0493aa.this.f114a.getCameraDegree(engineIDWithGestureInfo) >= 0.0f && C0493aa.this.f126m > 0) {
                        C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 7);
                    }
                    C0493aa.this.f122i = false;
                    C0493aa.this.f114a.addGestureMapMessage(engineIDWithGestureInfo, HoverGestureMapMessage.obtain(102, C0493aa.this.f114a.getCameraDegree(engineIDWithGestureInfo)));
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onHoveEnd");
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.aa$e */
    /* JADX INFO: compiled from: GlMapGestureDetector.java */
    private class e extends C0513au.b {

        /* JADX INFO: renamed from: a */
        EAMapPlatformGestureInfo f153a;

        private e() {
            this.f153a = new EAMapPlatformGestureInfo();
        }

        /* synthetic */ e(C0493aa c0493aa, byte b) {
            this();
        }

        @Override // com.amap.api.col.p1093sl.C0513au.b, com.amap.api.col.p1093sl.C0513au.a
        /* JADX INFO: renamed from: a */
        public final void mo810a(C0513au c0513au) {
            try {
                if (C0493aa.this.f114a.getUiSettings().isZoomGesturesEnabled() && Math.abs(c0513au.m912d()) <= 10.0f && Math.abs(c0513au.m913e()) <= 10.0f && c0513au.m885b() < 200) {
                    C0493aa.m794n(C0493aa.this);
                    this.f153a.mGestureState = 2;
                    this.f153a.mGestureType = 2;
                    this.f153a.mLocation = new float[]{c0513au.m887c().getX(), c0513au.m887c().getY()};
                    int engineIDWithGestureInfo = C0493aa.this.f114a.getEngineIDWithGestureInfo(this.f153a);
                    C0493aa.this.f114a.setGestureStatus(engineIDWithGestureInfo, 4);
                    C0493aa.this.f114a.zoomOut(engineIDWithGestureInfo);
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "GLMapGestrureDetector", "onZoomOut");
                th.printStackTrace();
            }
        }
    }
}
