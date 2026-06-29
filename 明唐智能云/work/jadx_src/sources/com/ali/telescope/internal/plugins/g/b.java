package com.ali.telescope.internal.plugins.g;

import android.app.Activity;
import android.app.Application;
import android.app.TabActivity;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.ActionMode;
import android.view.Choreographer;
import android.view.KeyEvent;
import android.view.KeyboardShortcutGroup;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.SearchEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.webkit.WebView;
import android.widget.AbsListView;
import android.widget.HorizontalScrollView;
import android.widget.ScrollView;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.data.PageGetter;
import com.ali.telescope.util.TelescopeLog;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONObject;

/* JADX INFO: compiled from: SmoothPlugin.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends Plugin {
    long F;
    long G;
    long H;
    long I;
    long J;
    long K;

    /* JADX INFO: renamed from: K, reason: collision with other field name */
    boolean f67K;
    boolean L;
    boolean M;
    int N;
    int O;

    /* JADX INFO: renamed from: O, reason: collision with other field name */
    boolean f69O;
    int P;
    volatile View a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    ViewTreeObserver f70a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    a f71a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    ViewTreeObserverOnPreDrawListenerC0014b f72a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    short[] f73a;
    int ah;
    int ai;
    int aj;
    int ak;
    int al;
    int am;
    int an;
    int ao;
    int ap;
    Application application;
    int aq;
    volatile View c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    ITelescopeContext f75c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    Class f76c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    Class f77d;
    long k;

    /* JADX INFO: renamed from: k, reason: collision with other field name */
    String f79k;
    private String l;
    private String m;

    /* JADX INFO: renamed from: m, reason: collision with other field name */
    short f80m;
    int q;
    int r;

    /* JADX INFO: renamed from: r, reason: collision with other field name */
    long f81r;
    int s;

    /* JADX INFO: renamed from: s, reason: collision with other field name */
    long f82s;

    /* JADX INFO: renamed from: t, reason: collision with other field name */
    boolean f83t;
    long t = 0;
    long E = 0;
    long u = 0;

    /* JADX INFO: renamed from: N, reason: collision with other field name */
    boolean f68N = false;
    Rect d = new Rect();
    WeakHashMap<View, Integer> b = new WeakHashMap<>();

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    ArrayList<d> f78d = new ArrayList<>(20);
    ArrayList<d> e = new ArrayList<>(20);
    int ar = 16;

    /* JADX INFO: renamed from: u, reason: collision with other field name */
    boolean f84u = true;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public int[] f74b = new int[20];

    /* JADX INFO: compiled from: SmoothPlugin.java */
    public static class d implements Serializable {
        public short A;
        public short B;
        public short C;
        public short D;
        public short E;
        public short F;
        public short G;
        public int index;
        public String n;
        public short x;
        public short y;
        public short z;
    }

    /* JADX INFO: compiled from: SmoothPlugin.java */
    public interface e {
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public boolean isPaused() {
        return false;
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onEvent(int i, Event event) {
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onPause(int i, int i2) {
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onResume(int i, int i2) {
    }

    /* JADX INFO: renamed from: com.ali.telescope.internal.plugins.g.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: SmoothPlugin.java */
    class ViewTreeObserverOnPreDrawListenerC0014b implements ViewTreeObserver.OnPreDrawListener {
        int t;

        public ViewTreeObserverOnPreDrawListenerC0014b(int i) {
            this.t = i;
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            if (b.this.s != this.t) {
                return true;
            }
            b.this.c(System.nanoTime() / 1000000);
            return true;
        }
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, final ITelescopeContext iTelescopeContext, JSONObject jSONObject) {
        this.f75c = iTelescopeContext;
        this.application = application;
        application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.ali.telescope.internal.plugins.g.b.1
            short c = 0;

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityDestroyed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityCreated(Activity activity, Bundle bundle) {
                b.this.a(activity);
                TelescopeLog.w(PluginIDContant.KEY_SMOOTHPREF, "onCreate - > onActivityCreated");
                b.this.l = PageGetter.getPageName(activity, iTelescopeContext.getNameConverter());
                b.this.m = PageGetter.getPageHashCode(activity);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStarted(Activity activity) {
                this.c = (short) (this.c + 1);
                if (!(activity instanceof TabActivity)) {
                    try {
                        b.this.a = activity.getWindow().getDecorView().getRootView();
                    } catch (Throwable unused) {
                    }
                    if (b.this.a == null) {
                        return;
                    }
                    b bVar = b.this;
                    bVar.f70a = bVar.a.getViewTreeObserver();
                    if (b.this.f70a != null && b.this.f70a.isAlive()) {
                        b.this.f70a.removeOnPreDrawListener(b.this.f72a);
                        b.this.s++;
                        b bVar2 = b.this;
                        bVar2.f72a = bVar2.new ViewTreeObserverOnPreDrawListenerC0014b(bVar2.s);
                        b.this.f70a.addOnPreDrawListener(b.this.f72a);
                    }
                    Window window = activity.getWindow();
                    Window.Callback callback = window.getCallback();
                    if (!(callback instanceof c)) {
                        window.setCallback(b.this.new c(callback));
                    }
                }
                b.this.onActivityStarted(activity);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityResumed(Activity activity) {
                b.this.a = activity.getWindow().getDecorView().getRootView();
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPaused(Activity activity) {
                if (b.this.f69O || b.this.L) {
                    b.this.q();
                }
                b.this.onActivityPaused(activity);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStopped(Activity activity) {
                short s = (short) (this.c - 1);
                this.c = s;
                if (s == 0) {
                    b.this.a = null;
                    b.this.b.clear();
                    b.this.c = null;
                }
            }
        });
    }

    protected void a(Activity activity) {
        try {
            this.f76c = Class.forName("androidx.viewpager.widget.ViewPager");
        } catch (Throwable unused) {
        }
        try {
            this.f77d = Class.forName("androidx.recyclerview.widget.RecyclerView");
        } catch (Throwable unused2) {
        }
    }

    protected void onActivityPaused(Activity activity) {
        o();
        this.f79k = null;
        this.t = 0L;
        this.f82s = 0L;
        this.u = 0L;
        this.f67K = false;
        this.F = 0L;
        this.c = null;
        this.am = 0;
        this.an = 0;
        this.ao = 0;
        this.aq = 0;
        this.ap = 0;
        this.ai = 0;
        this.ah = 0;
        this.J = 0L;
        this.K = 0L;
        this.N = 0;
        this.O = 0;
        this.P = 0;
        this.M = true;
        this.b.clear();
    }

    private void o() {
        if (this.ao == 0 || this.am == 0) {
            return;
        }
        com.ali.telescope.internal.plugins.g.a aVar = new com.ali.telescope.internal.plugins.g.a();
        aVar.e = this.l;
        aVar.f = this.m;
        aVar.time = System.currentTimeMillis();
        int i = this.ao;
        int i2 = i == 0 ? 0 : (this.am * 1000) / i;
        if (i2 >= 60) {
            int i3 = this.P;
            if (i3 >= 0) {
                int i4 = (this.am * 1000) / 60;
                this.ao = i4;
                this.ao = i4 + i3;
            }
            int i5 = this.ao;
            i2 = i5 == 0 ? 0 : (this.am * 1000) / i5;
        }
        aVar.ab = i2;
        aVar.ac = this.aq;
        int i6 = this.ao;
        if (i6 > 0 && i6 < 600000) {
            aVar.ad = this.am;
            aVar.ae = this.ao;
            aVar.ag = this.ap;
            aVar.af = this.an;
        }
        TelescopeLog.i(PluginIDContant.KEY_SMOOTHPREF, "avgSm : " + aVar.ab + ", dragFlingCount : " + aVar.ac + ", activityTotalSmCount : " + aVar.ad + ", activityTotalSmUsedTime : " + aVar.ae + ", activityTotalBadSmUsedTime : " + aVar.ag + ", activityTotalBadSmCount : " + aVar.ag);
        this.f75c.getBeanReport().send(aVar);
    }

    protected void onActivityStarted(Activity activity) {
        if (Build.VERSION.SDK_INT >= 16 && this.f71a == null) {
            this.f71a = new a();
        }
        this.M = false;
        this.f68N = false;
        this.al = 0;
        this.ak = 0;
    }

    void a(MotionEvent motionEvent, long j, View view) {
        if (this.L) {
            q();
        }
        this.f69O = true;
        this.H = j;
        this.ah = 0;
        this.ai = 0;
        this.I = 0L;
        this.J = 0L;
        this.F++;
        this.L = false;
        this.t = 0L;
        if (this.f73a != null) {
            int i = 0;
            while (true) {
                short[] sArr = this.f73a;
                if (i >= sArr.length) {
                    break;
                }
                sArr[i] = 0;
                i++;
            }
            this.f80m = (short) 0;
            this.f82s = System.nanoTime() / 1000000;
        }
        this.u = 0L;
        this.f67K = false;
        this.O = 0;
        this.P = 0;
        this.N = 0;
        this.K = 0L;
        if (Build.VERSION.SDK_INT >= 16) {
            Choreographer.getInstance().postFrameCallback(this.f71a);
        }
        if (this.f68N || view == null) {
            return;
        }
        this.aj = 0;
        a(view, 0);
        this.f68N = true;
    }

    protected void a(MotionEvent motionEvent, long j) {
        this.f67K = true;
        a(motionEvent);
    }

    void b(long j) {
        p();
    }

    void p() {
        if (Build.VERSION.SDK_INT < 16) {
            return;
        }
        Log.e(PluginIDContant.KEY_SMOOTHPREF, "startSmCalculate");
        this.O = 0;
        this.P = 0;
        this.N = 0;
        this.K = 0L;
        this.t = this.f81r;
        long jNanoTime = System.nanoTime() / 1000000;
        this.E = jNanoTime;
        if (this.t == 0) {
            this.t = jNanoTime;
        }
        this.u = 0L;
        this.L = true;
        this.ai = 0;
        this.I = 0L;
        this.f71a.as = 0;
        Choreographer.getInstance().postFrameCallback(this.f71a);
    }

    void q() {
        if (Build.VERSION.SDK_INT < 16) {
            return;
        }
        r();
        Log.e(PluginIDContant.KEY_SMOOTHPREF, "stopSmoothSmCalculate");
        this.L = false;
        if (this.f71a != null) {
            Choreographer.getInstance().removeFrameCallback(this.f71a);
        }
    }

    void a(MotionEvent motionEvent) {
        View key;
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        if (!this.M && this.b.size() > 0) {
            int i = -1;
            for (Map.Entry<View, Integer> entry : this.b.entrySet()) {
                if (entry != null && (key = entry.getKey()) != null) {
                    key.getGlobalVisibleRect(this.d);
                    if (this.d.contains(x, y)) {
                        int iIntValue = entry.getValue().intValue();
                        if (i == -1 || i < iIntValue) {
                            this.c = key;
                            i = iIntValue;
                        }
                    }
                }
            }
        }
    }

    void a(View view, int i) {
        if (a(view)) {
            this.b.put(view, Integer.valueOf(i));
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (this.aj < i) {
                this.aj = i;
            }
            int childCount = viewGroup.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                a(viewGroup.getChildAt(i2), i + 1);
            }
        }
    }

    protected boolean a(View view) {
        if ((view instanceof AbsListView) || (view instanceof ScrollView) || (view instanceof HorizontalScrollView) || (view instanceof e) || (view instanceof WebView)) {
            return true;
        }
        Class cls = this.f76c;
        if (cls != null && cls.getClass().isAssignableFrom(view.getClass())) {
            return true;
        }
        Class cls2 = this.f77d;
        return cls2 != null && cls2.isAssignableFrom(view.getClass());
    }

    public static String a(String str) {
        if (str == null) {
            return "";
        }
        int iLastIndexOf = str.lastIndexOf(46);
        if (iLastIndexOf < 0) {
            iLastIndexOf = str.lastIndexOf(36);
        }
        return iLastIndexOf < 0 ? str : str.substring(iLastIndexOf + 1);
    }

    void r() {
        this.f79k = this.c != null ? a(this.c.getClass().getName()) : "";
        long j = (this.u - this.t) / 1000000;
        this.J = j;
        a(this.O, j, this.K, this.c, this.N);
        this.L = false;
    }

    void c(long j) {
        if (this.f69O) {
            this.ah++;
        }
        if (this.L) {
            this.ai++;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x0072  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean a(android.view.Window.Callback r10, android.view.MotionEvent r11, android.view.KeyEvent r12) {
        /*
            r9 = this;
            r0 = 0
            if (r11 != 0) goto L6
            if (r12 != 0) goto L6
            return r0
        L6:
            long r1 = java.lang.System.nanoTime()
            r3 = 1000000(0xf4240, double:4.940656E-318)
            long r1 = r1 / r3
            if (r11 == 0) goto L15
            int r5 = r11.getAction()
            goto L19
        L15:
            int r5 = r12.getAction()
        L19:
            r6 = 1
            if (r5 == 0) goto L1d
            goto L2e
        L1d:
            r9.f84u = r6
            r9.f83t = r0
            android.view.View r7 = r9.a
            r9.a(r11, r1, r7)
            r9.q = r0
            r9.r = r0
            r7 = 0
            r9.k = r7
        L2e:
            if (r11 == 0) goto L35
            boolean r10 = r10.dispatchTouchEvent(r11)
            goto L3d
        L35:
            if (r12 == 0) goto L3c
            boolean r10 = r10.dispatchKeyEvent(r12)
            goto L3d
        L3c:
            r10 = 0
        L3d:
            r9.G = r1
            long r7 = java.lang.System.nanoTime()
            long r7 = r7 / r3
            long r7 = r7 - r1
            int r12 = r9.q
            int r12 = r12 + r6
            r9.q = r12
            int r12 = r9.r
            long r3 = (long) r12
            long r3 = r3 + r7
            int r12 = (int) r3
            r9.r = r12
            long r3 = r9.k
            int r12 = (r3 > r7 ? 1 : (r3 == r7 ? 0 : -1))
            if (r12 >= 0) goto L59
            r9.k = r7
        L59:
            if (r5 == r6) goto L72
            r12 = 2
            if (r5 == r12) goto L62
            r11 = 3
            if (r5 == r11) goto L72
            goto L7d
        L62:
            if (r11 == 0) goto L7d
            boolean r12 = r9.f84u
            if (r12 == 0) goto L7d
            boolean r12 = r9.f83t
            if (r12 == 0) goto L7d
            r9.f84u = r0
            r9.a(r11, r1)
            goto L7d
        L72:
            boolean r11 = r9.f69O
            if (r11 != 0) goto L7a
            boolean r11 = r9.L
            if (r11 == 0) goto L7d
        L7a:
            r9.b(r1)
        L7d:
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ali.telescope.internal.plugins.g.b.a(android.view.Window$Callback, android.view.MotionEvent, android.view.KeyEvent):boolean");
    }

    void a(int i, long j, long j2, View view, int i2) {
        int i3;
        if (j == 0 || j >= com.heytap.mcssdk.constant.a.d || i == 0) {
            return;
        }
        int i4 = i * 1000;
        long j3 = i4;
        if (((int) (j3 / j)) >= 60 && (i3 = this.P) >= 0) {
            j = ((long) (i4 / 60)) + ((long) i3);
        }
        int i5 = (int) (j3 / j);
        int i6 = i5 <= 60 ? i5 : 60;
        this.am += i;
        this.ao = (int) (((long) this.ao) + j);
        this.aq++;
        this.ap += this.P;
        this.an += this.N;
        if (TelescopeLog.sLogLevel == 3) {
            d dVar = new d();
            dVar.index = this.ak;
            dVar.x = (short) 0;
            dVar.y = (short) 0;
            dVar.z = (short) 0;
            dVar.A = (short) j2;
            dVar.F = (short) this.K;
            dVar.B = (short) j;
            dVar.C = (short) i6;
            dVar.E = (short) this.N;
            dVar.D = (short) this.O;
            dVar.G = (short) this.P;
            if (view != null) {
                dVar.n = a(view.getClass().getName());
            }
            TelescopeLog.d(PluginIDContant.KEY_SMOOTHPREF, "fling TotalTime=" + j + ", SM=" + i6 + ", TotalSmCount=" + this.O + ", BadSmCount=" + this.N + ", MaxSMInterval=" + this.K);
            this.f78d.add(dVar);
        }
        this.ak++;
    }

    /* JADX INFO: compiled from: SmoothPlugin.java */
    public class a implements Choreographer.FrameCallback {
        int as = 0;

        public a() {
        }

        @Override // android.view.Choreographer.FrameCallback
        public void doFrame(long j) {
            b.this.f81r = j;
            long jNanoTime = System.nanoTime();
            b.this.O++;
            if (b.this.u > 0) {
                float f = (jNanoTime - b.this.u) / 1000000.0f;
                if (f >= 16.7f) {
                    b.this.N++;
                    b.this.P = (int) (r3.P + (f - 16.6f));
                }
                if (b.this.f73a != null && b.this.f80m < b.this.f73a.length) {
                    b.this.f73a[b.this.f80m] = (short) f;
                    b bVar = b.this;
                    bVar.f80m = (short) (bVar.f80m + 1);
                }
                long j2 = (long) f;
                if (b.this.K < j2) {
                    b.this.K = j2;
                }
                if (f >= 16.7f) {
                    int length = (((int) f) / b.this.ar) - 1;
                    if (length > b.this.f74b.length - 1) {
                        length = b.this.f74b.length - 1;
                    }
                    if (length >= 0) {
                        int[] iArr = b.this.f74b;
                        iArr[length] = iArr[length] + 1;
                    }
                }
            }
            b.this.u = jNanoTime;
            if (b.this.L) {
                int i = this.as + 1;
                this.as = i;
                int i2 = i - b.this.ai;
                if (i2 >= 2 || i2 <= -2) {
                    TelescopeLog.d(PluginIDContant.KEY_SMOOTHPREF, "停止滑动统计 , stopFrame=" + i2);
                    b.this.q();
                }
                long jNanoTime2 = System.nanoTime() / 1000000;
                if (i2 == 1 && jNanoTime2 - b.this.E > com.heytap.mcssdk.constant.a.q) {
                    b.this.E = jNanoTime2;
                    TelescopeLog.e(PluginIDContant.KEY_SMOOTHPREF, "界面有不停的刷新，可能有视频或者动画!");
                    b.this.q();
                }
            }
            if (b.this.f69O || b.this.L) {
                Choreographer.getInstance().postFrameCallback(b.this.f71a);
            }
        }
    }

    /* JADX INFO: compiled from: SmoothPlugin.java */
    class c implements Window.Callback {
        Window.Callback a;

        @Override // android.view.Window.Callback
        public void onProvideKeyboardShortcuts(List<KeyboardShortcutGroup> list, Menu menu, int i) {
        }

        @Override // android.view.Window.Callback
        public boolean onSearchRequested(SearchEvent searchEvent) {
            return false;
        }

        public c(Window.Callback callback) {
            this.a = callback;
        }

        @Override // android.view.Window.Callback
        public boolean dispatchKeyEvent(KeyEvent keyEvent) {
            try {
                return b.this.a(this.a, (MotionEvent) null, keyEvent);
            } catch (Throwable th) {
                TelescopeLog.e("SmoothPluginfindbug", Log.getStackTraceString(th));
                return false;
            }
        }

        @Override // android.view.Window.Callback
        public boolean dispatchKeyShortcutEvent(KeyEvent keyEvent) {
            return this.a.dispatchKeyShortcutEvent(keyEvent);
        }

        @Override // android.view.Window.Callback
        public boolean dispatchTouchEvent(MotionEvent motionEvent) {
            try {
                return b.this.a(this.a, motionEvent, (KeyEvent) null);
            } catch (Throwable th) {
                TelescopeLog.e("SmoothPluginfindbug", Log.getStackTraceString(th));
                return false;
            }
        }

        @Override // android.view.Window.Callback
        public boolean dispatchTrackballEvent(MotionEvent motionEvent) {
            return this.a.dispatchTrackballEvent(motionEvent);
        }

        @Override // android.view.Window.Callback
        public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
            return this.a.dispatchGenericMotionEvent(motionEvent);
        }

        @Override // android.view.Window.Callback
        public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
            return this.a.dispatchPopulateAccessibilityEvent(accessibilityEvent);
        }

        @Override // android.view.Window.Callback
        public View onCreatePanelView(int i) {
            return this.a.onCreatePanelView(i);
        }

        @Override // android.view.Window.Callback
        public boolean onCreatePanelMenu(int i, Menu menu) {
            return this.a.onCreatePanelMenu(i, menu);
        }

        @Override // android.view.Window.Callback
        public boolean onPreparePanel(int i, View view, Menu menu) {
            return this.a.onPreparePanel(i, view, menu);
        }

        @Override // android.view.Window.Callback
        public boolean onMenuOpened(int i, Menu menu) {
            return this.a.onMenuOpened(i, menu);
        }

        @Override // android.view.Window.Callback
        public boolean onMenuItemSelected(int i, MenuItem menuItem) {
            return this.a.onMenuItemSelected(i, menuItem);
        }

        @Override // android.view.Window.Callback
        public void onWindowAttributesChanged(WindowManager.LayoutParams layoutParams) {
            this.a.onWindowAttributesChanged(layoutParams);
        }

        @Override // android.view.Window.Callback
        public void onContentChanged() {
            this.a.onContentChanged();
        }

        @Override // android.view.Window.Callback
        public void onWindowFocusChanged(boolean z) {
            this.a.onWindowFocusChanged(z);
        }

        @Override // android.view.Window.Callback
        public void onAttachedToWindow() {
            this.a.onAttachedToWindow();
        }

        @Override // android.view.Window.Callback
        public void onDetachedFromWindow() {
            this.a.onDetachedFromWindow();
        }

        @Override // android.view.Window.Callback
        public void onPanelClosed(int i, Menu menu) {
            this.a.onPanelClosed(i, menu);
        }

        @Override // android.view.Window.Callback
        public boolean onSearchRequested() {
            return this.a.onSearchRequested();
        }

        @Override // android.view.Window.Callback
        public ActionMode onWindowStartingActionMode(ActionMode.Callback callback) {
            return this.a.onWindowStartingActionMode(callback);
        }

        @Override // android.view.Window.Callback
        public void onActionModeStarted(ActionMode actionMode) {
            this.a.onActionModeStarted(actionMode);
        }

        @Override // android.view.Window.Callback
        public void onActionModeFinished(ActionMode actionMode) {
            this.a.onActionModeFinished(actionMode);
        }

        @Override // android.view.Window.Callback
        public ActionMode onWindowStartingActionMode(ActionMode.Callback callback, int i) {
            return this.a.onWindowStartingActionMode(callback, i);
        }
    }
}
