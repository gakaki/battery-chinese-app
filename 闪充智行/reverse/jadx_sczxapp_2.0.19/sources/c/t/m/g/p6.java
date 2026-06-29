package c.t.m.g;

import android.location.Location;
import android.net.wifi.ScanResult;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.SparseArray;
import androidx.camera.camera2.internal.compat.CameraAccessExceptionCompat;
import c.t.m.g.f7;
import c.t.m.g.q3;
import c.t.m.g.t6;
import c.t.m.g.v7;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import com.taobao.weex.ui.component.WXComponent;
import com.taobao.weex.ui.module.WXModalUIModule;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.map.geolocation.TencentLocationListener;
import com.tencent.map.geolocation.TencentLocationManagerOptions;
import com.tencent.map.geolocation.TencentLocationRequest;
import com.tencent.map.geolocation.util.SoUtils;
import io.dcloud.WebAppActivity;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p6 {
    public static SparseArray<String> h0;
    public static final TencentLocationListener i0;
    public List<TencentLocationListener> A;
    public List<TencentLocationListener> B;
    public List<e> C;
    public long H;
    public v7 M;
    public double N;
    public double O;
    public v7 P;
    public long R;
    public String T;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public c f159c;
    public f d;
    public Handler e;
    public boolean f;
    public l6 g;
    public volatile CopyOnWriteArrayList<e7> g0;
    public r6 h;
    public boolean i;
    public o6 j;
    public t6 k;
    public a7 l;
    public n6 m;
    public j6 n;
    public q6 o;
    public w6 p;
    public u6 q;
    public volatile int r;
    public boolean s;
    public y6 t;
    public e7 u;
    public k7 v;
    public k7 w;
    public f7 x;
    public final v5 y;
    public w5 z;
    public int a = -1;
    public int b = 1;
    public long D = 0;
    public volatile long E = 0;
    public int F = 0;
    public volatile int G = 0;
    public final Object I = new Object();
    public final TencentLocationRequest J = TencentLocationRequest.create();
    public final TencentLocationRequest K = TencentLocationRequest.create();
    public long L = 0;
    public int Q = TencentLocation.ERROR_UNKNOWN;
    public volatile d S = d.Stop;
    public c.t.m.g.b U = null;
    public int V = 0;
    public long W = 0;
    public boolean X = false;
    public boolean Y = false;
    public int Z = 0;
    public String a0 = null;
    public long b0 = 0;
    public long c0 = 0;
    public final byte[] d0 = new byte[0];
    public final k2 e0 = new b();
    public String f0 = "";

    /* JADX INFO: compiled from: TML */
    public class a implements TencentLocationListener {
        @Override // com.tencent.map.geolocation.TencentLocationListener
        public void onLocationChanged(TencentLocation tencentLocation, int i, String str) {
        }

        @Override // com.tencent.map.geolocation.TencentLocationListener
        public void onStatusUpdate(String str, int i, String str2) {
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b extends k2 {
        public b() {
        }

        @Override // c.t.m.g.k2
        public void a(j2 j2Var) {
            if (f8.d()) {
                f8.c("TxLocManagerImpl#updateInner", "databus,BaseBusData type: " + j2Var.a());
            }
            switch (j2Var.a()) {
                case CameraAccessExceptionCompat.CAMERA_CHARACTERISTICS_CREATION_ERROR /* 10002 */:
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#updateInner", "databus,BaseBusData type: 10002");
                    }
                    p6.this.b((f7) j2Var);
                    break;
                case 10003:
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#updateInner", "databus,BaseBusData type: 10003");
                    }
                    p6.this.b((e7) j2Var);
                    break;
                case 10004:
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#updateInner", "databus,BaseBusData type: 10004");
                    }
                    p6.this.b((k7) j2Var);
                    break;
                case 10005:
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#updateInner", "databus,BaseBusData type: 10005");
                    }
                    l2 l2Var = (l2) j2Var;
                    p6.this.b(l2Var.b(), l2Var.c());
                    break;
                case 10006:
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#updateInner", "databus,BaseBusData type: 10006");
                    }
                    p6.this.a(((o2) j2Var).b());
                    break;
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c extends Handler {
        public String a;
        public long b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f160c;
        public boolean d;
        public int e;
        public t6.c f;

        /* JADX INFO: compiled from: TML */
        public class a implements t6.c {
            public a() {
            }

            @Override // c.t.m.g.t6.c
            public void a(v7 v7Var, int i) {
                if (i8.b(p6.this.k)) {
                    p6.this.k.a();
                }
                if (f8.d()) {
                    f8.c("TxLocationManagerImpl", "onTxNlpLocationChanged: error= " + i + "," + v7Var);
                }
                if (v7Var == null || v7Var == v7.q) {
                    if (f8.d()) {
                        f8.c("TxLocationManagerImpl", "nlp location is failed, update lastlocation");
                    }
                    p6.this.a(i, v7.q);
                    c.this.b(i);
                    return;
                }
                if (f8.d()) {
                    f8.c("TxLocationManagerImpl", "nlp location is ok, update lastlocation");
                }
                p6.this.a(0, v7Var);
                c.this.b(0);
            }
        }

        public c(Looper looper) {
            super(looper);
            this.a = "TxLocManagerImpl#MyHandler";
            this.e = 0;
            this.f = new a();
            this.b = 0L;
            this.f160c = false;
            this.d = false;
        }

        public final boolean b() {
            try {
                if (p6.this.J.getExtras() != null) {
                    return p6.this.J.getExtras().getBoolean("NetLocAccOptimize", false);
                }
                return false;
            } catch (Throwable unused) {
                return false;
            }
        }

        public void c() {
            this.e = 0;
            removeCallbacksAndMessages(null);
        }

        /* JADX WARN: Removed duplicated region for block: B:391:0x0954  */
        /* JADX WARN: Removed duplicated region for block: B:423:? A[RETURN, SYNTHETIC] */
        @Override // android.os.Handler
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void handleMessage(android.os.Message r33) {
            /*
                Method dump skipped, instruction units count: 2410
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.p6.c.handleMessage(android.os.Message):void");
        }

        public final void a(int i) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            long j = jCurrentTimeMillis - p6.this.L;
            long time = p6.this.M != null ? jCurrentTimeMillis - p6.this.M.getTime() : 0L;
            if (f8.d()) {
                f8.c("handleLocFailed", "error:" + i + ", locTimeDiff:" + time);
            }
            if (p6.this.Q == 0 && p6.this.M != null && time < 45000) {
                if (f8.d()) {
                    f8.c("handleLocFailed", "use cache location");
                }
                if (p6.this.J != null && p6.this.J.getExtras().getBoolean("AllowUseCache", false)) {
                    p6.this.M.a("cache");
                }
                b(i);
                return;
            }
            if (p6.this.J != null && p6.this.J.getExtras().getBoolean("AllowUseCache", false) && p6.this.Q == 0 && p6.this.M != null) {
                if (f8.d()) {
                    f8.c("handleLocFailed", "isAllowCache == true, use cache location");
                }
                p6.this.M.a("cache");
                b(i);
                return;
            }
            if (!m7.a) {
                if (f8.d()) {
                    f8.c("handleLocFailed", "not allow nlp location");
                }
                if (p6.this.Q == 0 && p6.this.M != null && time < 60000) {
                    b(0);
                    return;
                }
                p6.this.a(i, v7.q);
                b(i);
                if (f8.d()) {
                    f8.c("handleLocFailed", "cache timeout, error location");
                    return;
                }
                return;
            }
            if (f8.d()) {
                f8.c("handleLocFailed", "nlpTimeDiff: " + j);
            }
            if (!i8.b(p6.this.k) || j <= 30000) {
                if (f8.d()) {
                    f8.c("handleLocFailed", "don't start nlp location");
                    return;
                }
                return;
            }
            if (f8.d()) {
                f8.c("handleLocFailed", "mNlpProvider.startup()");
            }
            p6.this.L = jCurrentTimeMillis;
            p6.this.k.a(p6.this.b == 1);
            p6.this.k.a(this.f);
            p6.this.k.a(p6.this.T);
            p6.this.k.a(p6.this.b);
            p6.this.k.b(i);
            p6.this.k.a(p6.this.J);
            p6.this.k.b();
        }

        public final void b(int i) {
            if (p6.this.B == null || p6.this.B.isEmpty()) {
                return;
            }
            if (p6.this.Q != 0) {
                if (f8.d()) {
                    f8.b("TxLocManagerImpl#handleSingleLocationUpdate", "single message MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103) 3");
                }
                p6.this.a(v7.q, i, 3103);
            } else {
                if (f8.d()) {
                    f8.b("TxLocManagerImpl#handleSingleLocationUpdate", "single message MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103) 2");
                }
                p6 p6Var = p6.this;
                p6Var.a(p6Var.M, 0, 3103);
            }
        }

        public final void a() {
            if (p6.this.z.i() == 0) {
                p6.this.z.b(System.currentTimeMillis() - p6.this.z.u());
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public enum d {
        Normal,
        Daemon,
        Single,
        Stop
    }

    /* JADX INFO: compiled from: TML */
    public class e {
        public TencentLocationListener a;
        public long b;

        public e(p6 p6Var, TencentLocationListener tencentLocationListener, long j) {
            this.a = tencentLocationListener;
            this.b = j;
        }
    }

    /* JADX INFO: compiled from: TML */
    public class f extends Handler {
        public double a;
        public double b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public v7 f162c;
        public long d;

        public f(Looper looper) {
            super(looper);
            this.a = 0.0d;
            this.b = 0.0d;
            this.f162c = null;
            this.d = 0L;
        }

        /* JADX WARN: Removed duplicated region for block: B:102:0x02dc  */
        /* JADX WARN: Removed duplicated region for block: B:106:0x02f5  */
        /* JADX WARN: Removed duplicated region for block: B:199:0x06b1  */
        /* JADX WARN: Removed duplicated region for block: B:275:0x06b4 A[SYNTHETIC] */
        @Override // android.os.Handler
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void handleMessage(android.os.Message r36) {
            /*
                Method dump skipped, instruction units count: 2120
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.p6.f.handleMessage(android.os.Message):void");
        }

        public void a() {
            removeCallbacksAndMessages(null);
        }
    }

    static {
        SparseArray<String> sparseArray = new SparseArray<>();
        h0 = sparseArray;
        sparseArray.put(0, WXModalUIModule.OK);
        h0.put(1, "ERROR_NETWORK");
        h0.put(2, "ERROR_NOCELL&WIFI_LOCATIONSWITCHOFF");
        h0.put(4, "DEFLECT_FAILED");
        h0.put(TencentLocation.ERROR_UNKNOWN, "ERROR_SERVER_NOT_LOCATION");
        i0 = new a();
    }

    public p6(v5 v5Var) {
        this.r = 0;
        this.y = v5Var;
        if (TencentLocationManagerOptions.isLoadLibraryEnabled()) {
            try {
                System.loadLibrary("tencentloc");
                this.s = true;
                try {
                    System.loadLibrary("jnirtk");
                    if (f8.d()) {
                        f8.c("TencentLocationSDK", "load jnirtk library success");
                    }
                } catch (Throwable th) {
                    if (f8.d()) {
                        f8.a("TencentLocationSDK", "load jnirtk library failed", th);
                    }
                    this.s = false;
                }
            } catch (Throwable th2) {
                if (f8.d()) {
                    f8.a("TencentLocationSDK", "load library", th2);
                }
                this.r = 3;
                return;
            }
        }
        if (this.s && (Build.VERSION.SDK_INT < 24 || !w0.b())) {
            this.s = false;
            f8.c("TxLocationManagerImpl", "SDK level " + Build.VERSION.SDK_INT + ", isArm64 " + w0.b() + ", not support rtk");
        }
        this.z = this.y.a();
        try {
            if (!TextUtils.isEmpty(TencentLocationManagerOptions.getExtraKey())) {
                this.z.d(TencentLocationManagerOptions.getExtraKey());
            } else if (!TextUtils.isEmpty(TencentLocationManagerOptions.getKey())) {
                this.z.d(TencentLocationManagerOptions.getKey());
            }
        } catch (Throwable th3) {
            if (f8.d()) {
                f8.a("setKey", "setKey error", th3);
            }
        }
        v4.a("7.6.1.3.official_1-250818");
        String strJ = this.z.j();
        this.T = a(strJ);
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "mAppId: " + this.T);
        }
        if (TextUtils.isEmpty(this.T)) {
            if (f8.d()) {
                f8.b("TxLocationManagerImpl", "requestLocationUpdates: illegal key [" + strJ + Operators.ARRAY_END_STR);
            }
            this.r = 2;
            return;
        }
        u5.a(this.T);
        l.m.b(this.T);
        m6.b = this.T;
        try {
            q0.a(l8.a());
            q0.a(x3.a(), "txsdk_official", "7.6.1.3.official_1");
            q0.a(this.T);
            q0.i().a("SET_CC_USE_HTTPS", AbsoluteConst.TRUE);
        } catch (Exception e2) {
            if (f8.d()) {
                f8.a("TXCC", "", e2);
            }
        }
        i2.a().a(this.e0);
        this.t = new y6(10, 4);
        this.B = new CopyOnWriteArrayList();
        this.A = new CopyOnWriteArrayList();
        this.C = new CopyOnWriteArrayList();
        this.o = new q6(this.y);
        this.p = new w6();
        this.q = new u6(this.y);
        this.m = n6.a(v5Var.a);
        try {
            this.n = new j6(this.y.a);
        } catch (Exception unused) {
            this.n = null;
        }
        this.i = true;
        this.g = null;
        a7 a7VarG = g();
        this.l = a7VarG;
        r6 r6VarE = e();
        this.h = r6VarE;
        o6 o6VarD = d();
        this.j = o6VarD;
        t6 t6VarF = f();
        this.k = t6VarF;
        this.f = i8.a(a7VarG, r6VarE, o6VarD, t6VarF);
        if (this.f) {
            this.r = 1;
            return;
        }
        v1.a().a(new u5(v5Var.a));
        this.g0 = new CopyOnWriteArrayList<>();
        v4.b(this.T);
        v1.a().a(new u5(v5Var.a));
    }

    public final r6 e() {
        if (this.y.m()) {
            return new r6(this.y);
        }
        if (!f8.d()) {
            return null;
        }
        f8.b("TxLocationManagerImpl", "createNewCellProvider: failed");
        return null;
    }

    public final t6 f() {
        if (this.y.l() && m7.a) {
            return new t6(this.y);
        }
        if (!f8.d()) {
            return null;
        }
        f8.b("TxLocationManagerImpl", "createNlpProvider: failed");
        return null;
    }

    public final a7 g() {
        if (this.y.n()) {
            return new a7(this.y);
        }
        if (!f8.d()) {
            return null;
        }
        f8.b("TxLocationManagerImpl", "createWifiProvider: failed");
        return null;
    }

    public final c.t.m.g.c h() {
        try {
            w5 w5VarA = this.y.a();
            return new c.t.m.g.c(w5VarA.c(), "7.6.1.3.official_1", w5VarA.a());
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("TxLocationManagerImpl", "getAppInfo error.", th);
            }
            return new c.t.m.g.c("unknown", "unknown", "unknown");
        }
    }

    public int i() {
        return this.b;
    }

    /* JADX WARN: Removed duplicated region for block: B:87:0x01e3  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final c.t.m.g.g7 j() {
        /*
            Method dump skipped, instruction units count: 507
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.p6.j():c.t.m.g.g7");
    }

    public TencentLocation k() {
        if (this.Q != 0) {
            return null;
        }
        a(this.M);
        return this.M;
    }

    public final boolean l() {
        o6 o6Var = this.j;
        boolean z = false;
        if (o6Var != null) {
            if (o6Var.g() && this.j.f()) {
                z = true;
            }
            if (f8.d()) {
                f8.c("TxLocationManagerImpl", "gps enable and isavailable: " + z);
            }
        }
        if (!z && f8.d()) {
            f8.b("TxLocationManagerImpl", "isGpsValid: provider=" + z);
        }
        return z;
    }

    public final boolean m() {
        Bundle extras = this.J.getExtras();
        if (extras != null) {
            return extras.getBoolean("no_wifi_freq_limit", false);
        }
        return false;
    }

    public final void n() {
        this.G = 0;
        this.v = null;
        this.u = null;
        this.x = null;
        this.P = null;
        this.H = 0L;
        this.a0 = null;
        g7.f = 0L;
        this.X = false;
        this.Y = false;
        this.a = -1;
        if (f8.d()) {
            f8.c("TxLocManagerImpl#reset", "mRunningStatus(Normal, Daemon, Single, Stop): " + this.S);
        }
        this.S = d.Stop;
        this.L = 0L;
        this.Z = 0;
        this.b0 = 0L;
        x5 x5VarA = this.y.a("cell");
        if (x5VarA != null) {
            x5VarA.a();
        }
        w5 w5Var = this.z;
        if (w5Var != null) {
            w5Var.c("");
            this.z.a(0L);
            this.z.b(0L);
            this.z.d(0L);
            this.z.c(0L);
            this.z.e("");
            this.z.a(this.S);
        }
        e6.c();
    }

    public final void o() {
        if (this.S != d.Single) {
            TencentLocationRequest.copy(this.K, TencentLocationRequest.create());
        } else {
            c((TencentLocationListener) null);
            if (f8.d()) {
                f8.b("TxLocationManagerImpl", "singleLocReset remove update!");
            }
        }
    }

    public boolean p() {
        this.G = 1;
        if (f8.e()) {
            f8.d("LOC", "start indoor");
        }
        return true;
    }

    public final void q() {
        if (this.J.getInterval() > 0) {
            if (f8.d()) {
                f8.b("TxLocationManagerImpl", "send msg MSG_ID_TIMED_CALLBACK, startTimedCallback, interval is " + this.J.getInterval());
            }
            a(11999, this.J.getInterval());
        }
    }

    public final void r() {
        c cVar = this.f159c;
        if (cVar == null) {
            this.f159c = new c(this.y.k().getLooper());
            if (f8.d()) {
                f8.b("TxLocManagerImpl#startupProviders", "new mHandler");
            }
        } else {
            cVar.c();
            if (f8.d()) {
                f8.b("TxLocManagerImpl#startupProviders", "mHandler != null");
            }
        }
        if (Boolean.parseBoolean(l8.a().get("deny_secret_info"))) {
            g5.a(true);
        }
        boolean zU = u();
        boolean z = d.Daemon == this.S;
        c cVar2 = this.f159c;
        if (f8.d()) {
            StringBuilder sb = new StringBuilder("startupProviders start mHandler is null? ");
            sb.append(this.f159c == null);
            f8.b("TxLocManagerImpl#startupProviders", sb.toString());
        }
        if (System.currentTimeMillis() - this.c0 > 30000) {
            this.c0 = System.currentTimeMillis();
            r5.k().e();
            if (f8.d()) {
                f8.c("TxLocManagerImpl#startupProviders", "ReflowStatisticsLogProvider startup");
            }
        }
        l5.k().e();
        if (f8.e()) {
            f8.d("LOC", "request {interval: " + this.J.getInterval() + ", level: " + this.J.getRequestLevel() + ", gps: " + this.J.isAllowGPS() + ", direct: " + this.J.isAllowDirection() + "}");
        }
        this.q.a(cVar2, z);
        if (this.i) {
            if (zU && i8.b(this.h) && i8.b(cVar2)) {
                this.h.a(cVar2, z);
            }
        } else if (zU && i8.b(this.g) && i8.b(cVar2)) {
            this.g.a(cVar2);
        }
        if (zU && i8.b(this.l) && i8.b(cVar2)) {
            this.l.b(this.z.w());
            this.l.a(cVar2, this.d, this.e, z);
        }
        if (i8.b(this.j) && this.J.isAllowGPS() && i8.b(cVar2)) {
            this.j.c(this.b == 1);
            this.j.b(this.F);
            this.j.b(this.s);
            this.j.a(cVar2, this.d, this.e, z);
        }
        if (!z) {
            if (this.J.isAllowBLE() && Boolean.parseBoolean(l8.a().get("collect_bles"))) {
                this.n = new j6(this.y.a);
            } else {
                this.n = null;
            }
            if (i8.b(this.n) && i8.b(cVar2)) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#startupProviders", "blue.startup()");
                }
                this.n.a(cVar2);
            }
            if (i8.b(cVar2)) {
                this.o.b(cVar2);
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#startupProviders", "NetworkMonitor.startup()");
                }
                this.p.f();
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#startupProviders", "ThreadPoolManger.startup()");
                }
            }
            if (i8.b(this.m) && this.J.isAllowDirection() && i8.b(cVar2)) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#startupProviders", "direct.startup()");
                }
                this.m.a(cVar2);
            }
        }
        if (cVar2 != null) {
            cVar2.sendEmptyMessageDelayed(3991, 10000L);
        }
        if (i8.b(cVar2)) {
            int i = Integer.parseInt(l8.a().get("f_coll_item"));
            if ((i == 1 || i == 2) && this.U == null) {
                this.U = new c.t.m.g.b(this.y.a);
            } else {
                this.U = null;
            }
            if (this.U != null && cVar2 != null) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#startupProviders", "fc,set:" + i + ",daemon:" + z + ",version:" + c.t.m.g.b.b());
                }
                if (i == 2 || (i == 1 && !z)) {
                    this.U.a(h());
                    this.U.a("D_UP_NET", l8.a().get("f_coll_up_net"));
                    this.U.a("D_SDK_VER", "7.6.1.3.official_1");
                    TencentLocationManagerOptions.setUploadGpsForNavi(r0.b().b("start_gps_for_navi"));
                    this.U.a("D_UP_GPS_FOR_NAVI", Boolean.toString(TencentLocationManagerOptions.isUploadGpsForNavi()));
                    this.U.a(cVar2.getLooper());
                }
            }
        }
        p5.j().e();
        t5.j().e();
        if (f8.e()) {
            f8.d(WXComponent.PROP_FS_MATCH_PARENT, g5.g());
        }
        if (f8.d()) {
            StringBuilder sb2 = new StringBuilder("------ startupProviders end mHandler is null? ");
            sb2.append(this.f159c == null);
            f8.b("TxLocManagerImpl#startupProviders", sb2.toString());
        }
    }

    public boolean s() {
        if (this.G > 0) {
            if (i8.b(this.l)) {
                this.l.b(this.z.w());
            }
            if (i8.b(Long.valueOf(this.E))) {
                this.E = this.J.getInterval();
            }
            this.G = 0;
        }
        if (!f8.e()) {
            return true;
        }
        f8.d("LOC", "stop indoor");
        return true;
    }

    public final f7 t() {
        try {
            Location locationA = this.b == 1 ? a(this.J, true) : a(this.J, false);
            if (locationA == null || System.currentTimeMillis() - locationA.getTime() >= 20000) {
                return null;
            }
            return new f7(locationA, locationA.getTime(), 0, 0, 1024, f7.a.NONE);
        } catch (Throwable unused) {
            if (!f8.d()) {
                return null;
            }
            f8.b("TxLocationManagerImpl", "useGpsCashConstructInfo error");
            return null;
        }
    }

    public final boolean u() {
        Bundle extras = this.J.getExtras();
        if (extras != null) {
            return extras.getBoolean("use_network", true);
        }
        return true;
    }

    public final boolean v() {
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "nationcode, lastRegeostatus=" + this.a);
        }
        int i = this.a;
        return (i < 110 || i > 199) && i != 311;
    }

    public final o6 d() {
        if (!this.y.l()) {
            if (!f8.d()) {
                return null;
            }
            f8.b("TxLocationManagerImpl", "createGpsProvider: failed");
            return null;
        }
        return new o6(this.y, this.s);
    }

    public void c(TencentLocationListener tencentLocationListener) {
        List<TencentLocationListener> list;
        f fVar;
        if (f8.c()) {
            StringBuilder sb = new StringBuilder("removeUpdates,");
            sb.append(tencentLocationListener == null);
            b8.a(sb.toString());
        }
        o8.a().d();
        synchronized (this.I) {
            List<TencentLocationListener> list2 = this.A;
            if (list2 != null) {
                if (tencentLocationListener != null) {
                    list2.remove(tencentLocationListener);
                } else {
                    list2.clear();
                }
            }
            List<TencentLocationListener> list3 = this.B;
            if (list3 != null && !list3.isEmpty()) {
                if (tencentLocationListener != null) {
                    this.B.remove(tencentLocationListener);
                } else {
                    this.B.clear();
                }
            }
            List<e> list4 = this.C;
            if (list4 != null) {
                if (tencentLocationListener != null) {
                    Iterator<e> it = list4.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            break;
                        }
                        e next = it.next();
                        if (next.a.equals(tencentLocationListener)) {
                            this.C.remove(next);
                            break;
                        }
                    }
                } else {
                    list4.clear();
                }
            }
        }
        List<TencentLocationListener> list5 = this.B;
        if (list5 == null || !list5.isEmpty() || (list = this.A) == null || !list.isEmpty()) {
            return;
        }
        synchronized (this.d0) {
            a(true);
            if (f8.d()) {
                f8.b("TxLocationManagerImpl", "shutdown all providers");
            }
            try {
                c cVar = this.f159c;
                if (cVar != null) {
                    cVar.c();
                    if (f8.d()) {
                        f8.b("TxLocationManagerImpl", "mHandler set null");
                    }
                    this.f159c = null;
                }
                fVar = this.d;
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.a("TxLocationManagerImpl", "handler thread quit error!", th);
                }
            }
            if (fVar != null) {
                fVar.a();
                if (f8.d()) {
                    f8.b("TxLocationManagerImpl", "mUserHandler set null");
                }
                this.d = null;
            }
        }
        n();
    }

    public int b(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener, Looper looper) {
        List<e> list;
        List<TencentLocationListener> list2;
        if (this.r != 0) {
            return this.r;
        }
        if (tencentLocationListener != null && (list2 = this.B) != null) {
            list2.add(tencentLocationListener);
        }
        if (tencentLocationListener != null && (list = this.C) != null) {
            list.add(new e(this, tencentLocationListener, System.currentTimeMillis()));
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#requestSingleLocationFresh", "mSingleListenerList size: " + this.B.size());
        }
        if (f8.c()) {
            b8.a("requestSingle," + tencentLocationRequest + ",7.6.1.3.official_1_250818," + g5.g() + "," + this.B.size() + "," + g5.k());
        }
        b8.a("TxLocManagerImpl#requestSingleLocationFresh", this.y);
        if (tencentLocationRequest != null) {
            if (f8.d()) {
                f8.c("TxLocManagerImpl#requestSingleLocationFresh", "request: " + tencentLocationRequest.toString());
            }
            TencentLocationRequest.copy(this.K, tencentLocationRequest);
        } else if (f8.d()) {
            f8.c("TxLocManagerImpl#requestSingleLocationFresh", "request is null");
        }
        if (System.currentTimeMillis() - this.D < 2000 && this.B.size() > 1) {
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestSingleLocationFresh", "since last single less than 2s , return directly");
            }
            return 0;
        }
        this.D = System.currentTimeMillis();
        boolean zA = a(90000, HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT);
        boolean zA2 = a(tencentLocationRequest);
        if (zA && zA2) {
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestSingleLocationFresh", "single message MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103) 1");
            }
            a(this.M, this.Q, 3103);
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestSingleLocationFresh", " cache hit");
            }
            return 0;
        }
        if (this.S == d.Normal) {
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestSingleLocationFresh", " continues callback is running,send single prepare");
            }
            b(3997);
            return 0;
        }
        if (f8.d()) {
            f8.b("TxLocManagerImpl#requestSingleLocationFresh", " no continues callback, start all provider");
        }
        if (tencentLocationRequest != null) {
            tencentLocationRequest.setSmallAppKey(tencentLocationRequest.getSmallAppKey()).setInterval(0L);
        } else {
            tencentLocationRequest = TencentLocationRequest.create().setInterval(0L);
            tencentLocationRequest.setAllowGPS(false);
        }
        return a(tencentLocationRequest, i0, looper);
    }

    public int a(TencentLocationRequest tencentLocationRequest, TencentLocationListener tencentLocationListener, Looper looper) {
        if (this.r != 0) {
            if (f8.d()) {
                f8.c("TxLocManagerImpl#requestLocationUpdates", "requestLocationUpdates mSoAndKeyStatus: " + this.r);
            }
            if (f8.c()) {
                b8.a("init error," + this.r);
            }
            return this.r;
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#requestLocationUpdates", "requestLocationUpdates reset(): ");
        }
        n();
        this.Q = TencentLocation.ERROR_UNKNOWN;
        this.M = null;
        synchronized (this.I) {
            if (tencentLocationListener != null) {
                List<TencentLocationListener> list = this.A;
                if (list != null && tencentLocationListener != i0) {
                    list.add(tencentLocationListener);
                }
            }
        }
        m6.f147c = tencentLocationRequest.getExtras().getBoolean("NetLocationImprove", false);
        if (f8.d()) {
            f8.c("TxLocManagerImpl#requestLocationUpdates", "requestLocationUpdates isImproveNetLoc: " + m6.f147c);
        }
        TencentLocationListener tencentLocationListener2 = i0;
        if (tencentLocationListener == tencentLocationListener2) {
            if (f8.d()) {
                f8.c("TxLocManagerImpl#requestLocationUpdates", "requestLocationUpdates current is single request");
            }
            if (this.S == d.Stop || this.S == d.Single) {
                this.S = d.Single;
                if (!m6.f147c) {
                    p8.d = true;
                } else {
                    p8.d = false;
                }
            }
        } else {
            this.S = d.Normal;
            p8.d = false;
            if (f8.c()) {
                b8.a("requestContinue," + tencentLocationRequest + ",7.6.1.3.official_1_250818," + g5.g() + "," + g5.k());
            }
            b8.a("TxLocManagerImpl#requestLocationUpdates", this.y);
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#requestLocationUpdates", "IS_SINGLE_REQUEST_LIMIT: " + p8.d);
        }
        Bundle extras = tencentLocationRequest.getExtras();
        if (extras != null && extras.getString("LOCATION_URL_IOT") != null && extras.getString("LOCATION_URL_IOT").equals(AbsoluteConst.TRUE)) {
            m6.e = true;
            if (f8.d()) {
                f8.c("TxLocManagerImpl#requestLocationUpdates", "use LOCATION_URL_IOT");
            }
        } else {
            m6.e = false;
            if (f8.d()) {
                f8.c("TxLocManagerImpl#requestLocationUpdates", "use LOCATION_URL");
            }
        }
        TencentLocationRequest.copy(this.J, tencentLocationRequest);
        if (this.J.isIndoorLocationMode()) {
            this.G = 1;
        }
        this.F = tencentLocationRequest.getGnssSource();
        v6.a(tencentLocationRequest.getGnssSource());
        w5 w5Var = this.z;
        if (w5Var != null) {
            w5Var.d(System.currentTimeMillis());
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestLocationUpdates", "startLocTime begin set: " + this.z.u());
            }
            if (this.z.d().equals(this.z.e())) {
                this.y.p();
            }
            this.z.h(tencentLocationRequest.getQQ());
            this.z.j(tencentLocationRequest.getSmallAppKey());
            this.z.a(tencentLocationRequest.getInterval(), this.J.isIndoorLocationMode(), m());
            this.z.a(this.S);
        }
        this.E = this.J.getInterval();
        b(looper);
        a(1001, o8.a().b);
        o6.a(this.y);
        if (f8.d()) {
            f8.c("TxLocManagerImpl#requestLocationUpdates", "requestLocationUpdates request:" + this.J.toString());
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#requestLocationUpdates", "requestLocationUpdates cost:" + (System.currentTimeMillis() - this.z.u()));
        }
        if (tencentLocationListener == tencentLocationListener2) {
            if (f8.f()) {
                f8.e("Statistics", "sigLocRequest:" + tencentLocationRequest.toBriefString());
            }
        } else if (f8.f()) {
            f8.e("Statistics", "conLocRequest:" + tencentLocationRequest.toBriefString());
        }
        if (f8.f()) {
            f8.e("Statistics", "startLocTime:" + (System.currentTimeMillis() - this.z.u()));
        }
        boolean z = System.currentTimeMillis() - this.W > 600000;
        Boolean boolValueOf = Boolean.valueOf(z);
        if (f8.d()) {
            f8.c("GpsNaviPro", "mOrderStatus(last one): " + this.V + ", exceed 10 mins: " + boolValueOf);
        }
        if (this.W != 0) {
            boolValueOf.getClass();
            if (z) {
                this.V = 0;
            }
        }
        a("orderStatus", String.valueOf(this.V));
        if (this.J.getLocMode() == 10 && this.J.isGpsFirst()) {
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestLocationUpdates", "send msg MSG_ID_TIME_OUT_CALLBACK(11997), GpsFirstTimeOut, send delayed " + this.J.getGpsFirstTimeOut());
            }
            a(11997, this.J.getGpsFirstTimeOut());
        } else if (this.J.getLocMode() == 12) {
            if (f8.d()) {
                f8.b("TxLocManagerImpl#requestLocationUpdates", "ONLY_GPS_TIME_OUT MSG_ID_TIME_OUT_CALLBACK(11997) send delayed");
            }
            a(11997, 8000L);
        }
        e6.a(this.J.isEnableAntiMock());
        return 0;
    }

    public final void b(Looper looper) {
        if (f8.d()) {
            f8.b("TxLocManagerImpl#restartProviders", "restartProviders in");
        }
        synchronized (this.d0) {
            if (f8.d()) {
                f8.b("TxLocManagerImpl#restartProviders", "restartProviders in got lock");
            }
            a(looper);
            a(false);
            System.currentTimeMillis();
            r();
        }
    }

    public void c(int i) {
        if (this.b == i) {
            return;
        }
        synchronized (this.I) {
            if (i8.b(this.A) && !this.A.isEmpty()) {
                throw new IllegalStateException("removeUpdates MUST called before set coordinate type!");
            }
        }
        this.b = i;
    }

    public final l6 c() {
        if (!this.y.m()) {
            if (!f8.d()) {
                return null;
            }
            f8.b("TxLocationManagerImpl", "createCellProvider: failed");
            return null;
        }
        return new l6(this.y);
    }

    public void b(int i, TencentLocationListener tencentLocationListener) {
        i6.a(this.y).b(i, tencentLocationListener);
    }

    public void b(TencentLocationListener tencentLocationListener) {
        List<TencentLocationListener> list;
        synchronized (this.I) {
            if (tencentLocationListener != null) {
                List<TencentLocationListener> list2 = this.A;
                if (list2 != null && !list2.isEmpty()) {
                    this.A.remove(tencentLocationListener);
                    if (f8.d()) {
                        f8.c("TxLocationManagerImpl", "removeLocationListener direct");
                    }
                    List<TencentLocationListener> list3 = this.B;
                    if (list3 != null && list3.isEmpty() && (list = this.A) != null && list.isEmpty()) {
                        c((TencentLocationListener) null);
                    }
                }
            }
        }
    }

    public final boolean b() {
        return this.Q == 404;
    }

    public final void b(int i) {
        if (this.f159c == null) {
            if (f8.d()) {
                f8.b("TxLocationManagerImpl", "mHandler is null");
            }
            this.f159c = new c(this.y.k().getLooper());
        }
        this.f159c.sendEmptyMessage(i);
    }

    public final void b(e7 e7Var) {
        if (f8.d()) {
            f8.c("TxLocManagerImpl#onCellInfoEvent", "onCellInfoEvent");
        }
        a(e7Var);
        c.t.m.g.b bVar = this.U;
        if (bVar != null) {
            c.t.m.g.d dVar = new c.t.m.g.d(e7Var.b, e7Var.f105c, e7Var.d, e7Var.f, e7Var.e, e7Var.a.ordinal());
            ArrayList arrayList = new ArrayList();
            arrayList.add(dVar);
            bVar.a(dVar, arrayList);
        }
    }

    public final void b(k7 k7Var) {
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "onWifiInfoEvent");
        }
        if (f8.d()) {
            StringBuilder sb = new StringBuilder("onWifiInfoEvent mHandler is null? ");
            sb.append(this.f159c == null);
            f8.b("TxLocationManagerImpl", sb.toString());
        }
        a(k7Var);
        c.t.m.g.b bVar = this.U;
        if (bVar != null) {
            bVar.a(k7Var.b());
        }
    }

    public final void b(f7 f7Var) {
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "onGpsInfoEvent");
        }
        a(f7Var);
        c.t.m.g.b bVar = this.U;
        if (bVar != null) {
            bVar.a(f7Var.a);
            this.W = System.currentTimeMillis();
        }
        t5.j().a(0, f7Var.a);
    }

    /* JADX WARN: Removed duplicated region for block: B:40:0x006b A[PHI: r2
      0x006b: PHI (r2v5 java.lang.String) = (r2v1 java.lang.String), (r2v6 java.lang.String) binds: [B:39:0x0069, B:13:0x0036] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void b(int r5, int r6) {
        /*
            Method dump skipped, instruction units count: 246
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.p6.b(int, int):void");
    }

    public final void a(Looper looper) {
        if (i8.a(this.d) || this.d.getLooper() != looper) {
            this.d = new f(looper);
        }
        this.d.removeCallbacksAndMessages(null);
        this.d.f162c = null;
        this.d.d = 0L;
        Handler handler = this.e;
        if (handler == null || handler.getLooper() != Looper.getMainLooper()) {
            this.e = new Handler(Looper.getMainLooper());
        }
    }

    public final void a(v7 v7Var) {
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "fillExtra");
        }
        if (v7Var != null) {
            if (this.m != null && this.J.isAllowDirection()) {
                u3.a(v7Var.getExtra(), "direction", Double.valueOf(this.m.a()), Double.class);
            }
            try {
                v7Var.getExtra().putAll(this.J.getExtras());
            } catch (Exception unused) {
            }
        }
    }

    public int a(int i, TencentLocationListener tencentLocationListener) {
        return i6.a(this.y).a(i, tencentLocationListener);
    }

    public void a(TencentLocationListener tencentLocationListener) {
        synchronized (this.I) {
            if (tencentLocationListener != null) {
                List<TencentLocationListener> list = this.A;
                if (list != null) {
                    list.add(tencentLocationListener);
                    if (f8.d()) {
                        f8.c("TxLocationManagerImpl", "addLocationListener direct");
                    }
                }
            }
        }
    }

    public final void a(boolean z) {
        if (f8.d()) {
            f8.c("TxLocManagerImpl#shutdownProviders", "shutdownProviders");
        }
        a8.a = false;
        if (i8.b(this.o)) {
            this.o.a();
        }
        if (i8.b(this.p)) {
            this.p.e();
        }
        if (i8.b(this.q)) {
            this.q.c();
        }
        if (i8.b(this.t)) {
            this.t.b();
        }
        if (i8.b(this.l)) {
            this.l.b();
        }
        if (this.i) {
            if (i8.b(this.h)) {
                this.h.b();
            }
        } else if (i8.b(this.g)) {
            this.g.f();
        }
        if (i8.b(this.j)) {
            this.j.d(z || this.F == 20);
        }
        if (i8.b(this.k)) {
            this.k.a();
        }
        if (i8.b(this.m) && this.J.isAllowDirection()) {
            this.m.b();
        }
        if (i8.b(this.n)) {
            this.n.b();
        }
        c.t.m.g.b bVar = this.U;
        if (bVar != null) {
            bVar.f();
            this.U = null;
        }
        l5.k().c();
        r5.k().c();
        p5.j().c();
        t5.j().c();
        if (f8.d()) {
            f8.c("TxLocManagerImpl#shutdownProviders", "----------finish, shutdownProviders");
        }
        try {
            q0.i().c();
        } catch (Exception e2) {
            if (f8.d()) {
                f8.a("TXCC", "", e2);
            }
        }
    }

    public final boolean b(String str) {
        if (str != null && !str.isEmpty()) {
            return true;
        }
        if (!f8.d()) {
            return false;
        }
        f8.b("TxLocationManagerImpl", "key is empty");
        return false;
    }

    public final boolean a(int i, v7 v7Var) {
        Bundle extras;
        if (v7Var == null) {
            return false;
        }
        int i2 = (this.b == 1 && (v7Var == v7.q || w3.a(v7Var.getLatitude(), v7Var.getLongitude()))) ? 1 : 0;
        v7.b(v7Var, i2);
        try {
            if (!v7Var.getProvider().equals("gps")) {
                Location locationA = i2 == 1 ? a(this.J, true) : a(this.J, false);
                if (locationA != null && System.currentTimeMillis() - locationA.getTime() < 20000) {
                    Location location = new Location(locationA);
                    if (i2 == 1 && (extras = location.getExtras()) != null) {
                        location.setLatitude(extras.getDouble("lat"));
                        location.setLongitude(extras.getDouble("lng"));
                    }
                    if (i != 0) {
                        v7Var.a("cache", location);
                        try {
                            if (f8.d()) {
                                f8.c("TxLocationManagerImpl", "error loc is update to: " + v7Var + " GpsCach: " + location);
                            }
                            i = 0;
                        } catch (Throwable unused) {
                            i = 0;
                            if (f8.d()) {
                                f8.b("TxLocationManagerImpl", "updateLastLocation use gpsCache error");
                            }
                        }
                    } else if (this.x == null && (v7Var.getProvider().equals(TencentLocation.NETWORK_PROVIDER) || v7Var.getProvider().equals(TencentLocation.COARSE_PROVIDER))) {
                        v7Var.a("cache", location);
                        if (f8.d()) {
                            f8.c("TxLocationManagerImpl", "loc is update to: " + v7Var + " GpsCach: " + location);
                        }
                    }
                }
            }
        } catch (Throwable unused2) {
        }
        if (b()) {
            if (v7Var.getAccuracy() < 5000.0f && v7Var.getAccuracy() > 0.0f) {
                this.t.a((TencentLocation) v7Var);
            }
            this.N = v7Var.getLatitude();
            this.O = v7Var.getLongitude();
            if (i8.b(this.A) && this.A.size() > 0) {
                q();
            }
        } else if (i == 0 && v7Var.getLatitude() != 0.0d && v7Var.getLongitude() != 0.0d && Math.abs(v7Var.getLatitude() - this.N) >= 1.0E-8d && Math.abs(v7Var.getLongitude() - this.O) >= 1.0E-8d) {
            if (!this.t.a(v7Var, this.y, this.j.g())) {
                if (f8.d()) {
                    f8.c("TxLocationManagerImpl", "discard " + v7Var);
                }
                return false;
            }
            this.N = v7Var.getLatitude();
            this.O = v7Var.getLongitude();
            if (v7Var.getAccuracy() < 5000.0f && v7Var.getAccuracy() > 0.0f) {
                this.t.a(v7Var);
                this.t.a((TencentLocation) v7Var);
            }
        }
        boolean z = this.Q != 0 && i == 0;
        this.Q = i;
        this.M = v7Var;
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "mLastLocation location:" + this.M.toString());
        }
        if (this.J.getInterval() == 0 && i8.b(this.A) && !this.A.isEmpty()) {
            if (f8.d()) {
                StringBuilder sb = new StringBuilder("interval 0, direct callback, mHandler is null? ");
                sb.append(this.f159c == null);
                f8.b("TxLocationManagerImpl", sb.toString());
            }
            b(11998);
        } else if (z && i8.b(this.A) && !this.A.isEmpty()) {
            if (f8.d()) {
                StringBuilder sb2 = new StringBuilder("error_ok, direct callback, mHandler is null? ");
                sb2.append(this.f159c == null);
                f8.b("TxLocationManagerImpl", sb2.toString());
            }
            b(11998);
        }
        return true;
    }

    public final void a(int i, long j) {
        if (this.f159c == null) {
            if (f8.d()) {
                f8.b("TxLocationManagerImpl", "mHandler is null delayed");
            }
            this.f159c = new c(this.y.k().getLooper());
        }
        this.f159c.sendEmptyMessageDelayed(i, j);
    }

    public final void a(int i) {
        String strB = g8.b(this.y.a);
        if (f8.c()) {
            b8.a("netstatus," + i + "," + strB);
        }
        if (i == -1) {
            if (f8.d()) {
                f8.c("TxLocationManagerImpl", "onNetworkEvent: networks not found");
                return;
            }
            return;
        }
        if (i == 0) {
            if (f8.d()) {
                f8.c("TxLocationManagerImpl", "onNetworkEvent: " + strB + " disconnected");
                return;
            }
            return;
        }
        if (i != 1) {
            return;
        }
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "onNetworkEvent: " + strB + " connected");
        }
        a(7999, 1000L);
    }

    public final void a(k7 k7Var) {
        if (k7Var != null) {
            try {
                if (k7Var != k7.i) {
                    k7Var.a(this.u);
                }
            } catch (Throwable unused) {
                if (f8.d()) {
                    f8.b("TxLocManagerImpl#onWifiChanged", "add cellInfo to wifiInfo error");
                }
            }
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#onWifiChanged", "onWifiChanged," + k7Var);
        }
        if (f8.d()) {
            StringBuilder sb = new StringBuilder("onWifiChanged mHandler is null? ");
            sb.append(this.f159c == null);
            f8.b("TxLocManagerImpl#onWifiChanged", sb.toString());
        }
        k7 k7Var2 = this.w;
        boolean zA = k7Var2 != null ? k7Var2.a(k7Var) : false;
        if (zA) {
            this.H = System.currentTimeMillis();
        }
        List<ScanResult> listB = k7Var == null ? Collections.EMPTY_LIST : k7Var.b();
        StringBuilder sb2 = new StringBuilder("len:");
        sb2.append(listB.size());
        sb2.append(",sim:");
        sb2.append(zA ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        StringBuilder sb3 = new StringBuilder(sb2.toString());
        for (int i = 0; i < Math.min(3, listB.size()); i++) {
            ScanResult scanResult = listB.get(i);
            if (scanResult != null) {
                sb3.append(Operators.ARRAY_SEPRATOR);
                sb3.append(scanResult.BSSID.replaceAll(":", ""));
                sb3.append('_');
                sb3.append(scanResult.level);
            }
        }
        if (f8.e()) {
            f8.d("WIFI", sb3.toString());
        }
        if (f8.c()) {
            StringBuilder sb4 = new StringBuilder("wifi prepare,");
            sb4.append(this.G);
            sb4.append(",");
            sb4.append(zA);
            sb4.append(",");
            sb4.append(this.v == null);
            sb4.append(",");
            sb4.append(k7Var == k7.i);
            sb4.append(",");
            sb4.append(this.H == -1);
            sb4.append(",");
            sb4.append(k7Var != null ? k7Var.b().size() + "" : "null");
            b8.a(sb4.toString());
        }
        if (this.v == null || this.G == 2 || k7Var == k7.i || this.H == -1 || k7Var.b().size() < 3 || !zA) {
            if (f8.d()) {
                f8.c("TxLocManagerImpl#onWifiChanged", "onWifiChanged: --> prepare json");
            }
            if (f8.e()) {
                f8.d("WIFI", "rany- wifi req");
            }
            if (f8.d()) {
                StringBuilder sb5 = new StringBuilder("mHandler is null? ");
                sb5.append(this.f159c == null);
                f8.b("TxLocManagerImpl#onWifiChanged", sb5.toString());
            }
            b(3999);
            o8.a().L++;
        }
        if (k7Var == null || k7Var == k7.i) {
            return;
        }
        this.v = k7Var;
    }

    /* JADX WARN: Removed duplicated region for block: B:59:0x017d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void a(c.t.m.g.e7 r20) {
        /*
            Method dump skipped, instruction units count: 619
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.p6.a(c.t.m.g.e7):void");
    }

    public final void a(f7 f7Var) {
        double d2;
        double d3;
        double d4;
        if (f8.d()) {
            f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged, " + f7Var);
        }
        if (f7Var.a == m6.a) {
            return;
        }
        this.x = f7Var;
        int requestLevel = this.J.getRequestLevel();
        v7 v7Var = this.P;
        Location location = new Location(f7Var.a);
        Bundle extras = location.getExtras();
        if (extras != null) {
            d2 = extras.getDouble("lat");
            d3 = extras.getDouble("lng");
        } else {
            d2 = 0.0d;
            d3 = 0.0d;
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged,  location extras:" + d2 + "," + d3);
        }
        if (d2 == 0.0d && d3 == 0.0d) {
            if (f8.e()) {
                f8.d("g", "defl error");
                return;
            }
            return;
        }
        if (b()) {
            if (f8.d()) {
                f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged, onGpsChanged: --> prepare json");
            }
            if (f8.d()) {
                d4 = 0.0d;
                StringBuilder sb = new StringBuilder("rany- onGpsChanged, mHandler is null? ");
                sb.append(this.f159c == null);
                f8.b("TxLocManagerImpl#onGpsChanged", sb.toString());
            } else {
                d4 = 0.0d;
            }
            if (f8.c()) {
                b8.a("gps prepare,in first");
            }
            b(3999);
            o8.a().N++;
        } else {
            d4 = 0.0d;
        }
        if (!b() && System.currentTimeMillis() - this.b0 > 10000 && v7Var != null && f7Var.b - v7Var.getTime() > 60000 && m8.a(f7Var.a.getLatitude(), f7Var.a.getLongitude(), v7Var.getLatitude(), v7Var.getLongitude()) > 1000.0d) {
            this.b0 = System.currentTimeMillis();
            if (f8.d()) {
                f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged, initiative: --> prepare json");
            }
            if (f8.e()) {
                f8.d("GPS", "rany- gps req");
            }
            b(3999);
            o8.a().N++;
        }
        v7 v7VarA = new v7.b().a(v7Var).b("gps").a(requestLevel).a(location.getExtras()).a(new Location(f7Var.a)).a();
        location.setLatitude(d2);
        location.setLongitude(d3);
        v7VarA.b(location);
        v7VarA.c();
        if (f8.d()) {
            f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged, location:" + v7VarA);
        }
        if (f8.d()) {
            f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged, updateLastLocation: mIndoorLocationStatus: " + this.G + ", beforeFirstFix: " + b());
        }
        if (this.G != 2) {
            a(0, v7VarA);
            if (f8.d()) {
                f8.c("TxLocManagerImpl#onGpsChanged", "onGpsChanged, updateLastLocation:" + v7VarA.getLatitude() + "," + v7VarA.getLongitude());
            }
            if (this.S == d.Single) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#onGpsChanged", "gps send msg MSG_ID_TIME_OUT_CALLBACK(11997)");
                }
                a(11997, com.alipay.sdk.m.y.b.a);
            }
        }
        b(12002, 3);
        Location location2 = f7Var.a;
        if (location2 != null) {
            double speed = location2.getSpeed();
            double bearing = f7Var.a.getBearing();
            r6 r6Var = this.h;
            if (r6Var == null || speed <= 5.0d || bearing <= d4) {
                return;
            }
            r6Var.a(false);
        }
    }

    public final synchronized void a(v7 v7Var, int i, int i2) {
        if (v7Var != null) {
            if (this.d != null) {
                try {
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#processLocationChanged", "location:" + v7Var);
                    }
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#processLocationChanged", "error:" + i);
                    }
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#processLocationChanged", "msg_id:" + i2);
                    }
                    Bundle extras = this.J.getExtras();
                    int i3 = this.Z;
                    if (i3 != 0 && i == 0) {
                        v7Var.a(i3);
                        if (f8.d()) {
                            f8.c("TxLocManagerImpl#processLocationChanged", "set nation code: " + v7Var.getNationCode());
                        }
                    } else if (i == 0 && extras != null && extras.containsKey("ReGeoCodingnKey") && v()) {
                        String string = extras.getString("ReGeoCodingnKey", "default");
                        if (!"default".equals(string)) {
                            if (f8.d()) {
                                f8.c("TxLocManagerImpl#processLocationChanged", "sendmessage to request nationcode");
                            }
                            m6.d = string;
                            n4.b(this.f159c, 5999, i, i2, v7Var);
                            return;
                        }
                    }
                    if (f8.d()) {
                        f8.c("TxLocManagerImpl#processLocationChanged", "sendmessage to callback user");
                    }
                    Message messageObtainMessage = this.d.obtainMessage(i2);
                    messageObtainMessage.arg1 = i;
                    messageObtainMessage.obj = v7Var;
                    messageObtainMessage.sendToTarget();
                    if ((this.d.getLooper() == null || this.d.getLooper().getThread() == null || !this.d.getLooper().getThread().isAlive()) && f8.e()) {
                        f8.d("U", i + ",user thread is invalid");
                    }
                } catch (Throwable th) {
                    if (f8.e()) {
                        f8.d("U", th.toString());
                    }
                }
                return;
            }
        }
        if (f8.e()) {
            f8.d("G", "user handler is null or loc is null");
        }
    }

    public final String a(String str) {
        String str2;
        String str3;
        if (f8.d()) {
            f8.c("TxLocationManagerImpl", "calcAppIdFromKey, key: " + str);
        }
        try {
            if (str.contains(",")) {
                String[] strArrSplit = str.split(",");
                if (f8.d()) {
                    f8.c("hh", "fun_w");
                }
                boolean zB = b(strArrSplit[0]);
                boolean z = (strArrSplit == null || strArrSplit.length <= 1 || (str2 = strArrSplit[0]) == null || (str3 = strArrSplit[1]) == null || SoUtils.fun_w(str2, str3) <= 0) ? false : true;
                if (z && zB) {
                    m6.f = true;
                } else {
                    this.s = false;
                    m6.f = false;
                }
                if (f8.d()) {
                    f8.c("TxLocationManagerImpl", "extraKey is " + m6.f);
                }
                return z ? strArrSplit[0] : "";
            }
            if (f8.d()) {
                f8.c("hh", "fun_v");
            }
            int iFun_v = SoUtils.fun_v(str);
            this.s = false;
            return iFun_v >= 0 ? Integer.toString(iFun_v) : "";
        } catch (UnsatisfiedLinkError unused) {
            return null;
        }
    }

    public final boolean a(v7 v7Var, TencentLocationRequest tencentLocationRequest) {
        return tencentLocationRequest == null || tencentLocationRequest.getLocMode() != 10 || !tencentLocationRequest.isGpsFirst() || v7Var.getProvider().equals("gps");
    }

    public final boolean a(int i, int i2) {
        List<TencentLocationListener> list = this.B;
        if (list == null || list.isEmpty() || this.Q != 0 || this.M == null || this.z.u() == 0) {
            return false;
        }
        if (!"gps".equals(this.M.getProvider()) || System.currentTimeMillis() - this.M.getTime() > i) {
            return TencentLocation.NETWORK_PROVIDER.equals(this.M.getProvider()) && System.currentTimeMillis() - this.M.getTime() <= ((long) i2);
        }
        return true;
    }

    public final boolean a(TencentLocationRequest tencentLocationRequest) {
        if (tencentLocationRequest == null) {
            return true;
        }
        if (this.M == null) {
            return false;
        }
        if ((tencentLocationRequest.isGpsFirst() && tencentLocationRequest.getLocMode() == 10) || tencentLocationRequest.getLocMode() == 12) {
            return "gps".equals(this.M.getProvider()) && System.currentTimeMillis() - this.M.getTime() <= WebAppActivity.SPLASH_SECOND;
        }
        if (tencentLocationRequest.getLocMode() == 11) {
            return TencentLocation.NETWORK_PROVIDER.equals(this.M.getProvider()) && System.currentTimeMillis() - this.M.getTime() <= WebAppActivity.SPLASH_SECOND;
        }
        return true;
    }

    public void a(long j) {
        if (this.S == d.Normal) {
            if (j <= 0) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#changeCallbackInterval", "callback interval <= 0, return");
                    return;
                }
                return;
            }
            if (j == this.E) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#changeCallbackInterval", "callback interval is not change, return");
                    return;
                }
                return;
            }
            this.J.setInterval(j);
            this.E = j;
            boolean zU = u();
            boolean z = d.Daemon == this.S;
            c cVar = this.f159c;
            if (i8.b(this.j)) {
                this.j.d(true);
            }
            if (i8.b(this.j) && this.J.isAllowGPS() && i8.b(cVar)) {
                this.j.a(j);
                this.j.c(this.b == 1);
                this.j.b(this.F);
                this.j.a(cVar, this.d, this.e, z);
            }
            long jW = this.z.w();
            this.z.a(this.J.getInterval(), this.J.isIndoorLocationMode(), m());
            if (jW == this.z.w()) {
                if (f8.d()) {
                    f8.c("TxLocManagerImpl#changeCallbackInterval", "wifi scan interval is not change, return");
                    return;
                }
                return;
            }
            if (i8.b(this.l)) {
                this.l.b();
            }
            if (zU && i8.b(this.l) && i8.b(cVar)) {
                this.l.b(this.z.w());
                this.l.a(cVar, this.d, this.e, z);
            }
        }
    }

    public void a(String str, String str2) {
        if ("orderStatus".equals(str)) {
            try {
                this.V = Integer.parseInt(str2);
                p5.j().a(this.V);
                c.t.m.g.b bVar = this.U;
                if (bVar != null) {
                    bVar.a(4, 0L, new Integer(this.V));
                    return;
                }
                return;
            } catch (NumberFormatException e2) {
                if (f8.d()) {
                    f8.c("TxLocationManagerImpl", "parse order status value error: " + e2.getMessage());
                    return;
                }
                return;
            }
        }
        if ("RunningState".equals(str)) {
            if (AbsoluteConst.EVENTS_WEBAPP_FOREGROUND.equals(str2)) {
                q3.a(q3.a.FOREGROUND);
                return;
            } else {
                if ("background".equals(str2)) {
                    q3.a(q3.a.BACKGROUND);
                    return;
                }
                return;
            }
        }
        if ("enableLocalLog".equals(str)) {
            boolean z = Boolean.parseBoolean(str2);
            f8.a = z;
            if (!z) {
                f8.a();
            }
            if (!z || f8.d) {
                return;
            }
            f8.a(this.y.a);
            return;
        }
        throw new IllegalArgumentException("the key: " + str + " is not supported");
    }

    public final boolean a(String str, k7 k7Var) {
        if (str != null && k7Var != null) {
            try {
                if (!"{}".equals(str) && !"{}".equals(k7Var.d()) && a7.a(this.y.a) && k7Var.h()) {
                    if (new JSONObject(str).getString("mac").equals(new JSONObject(k7Var.d()).getString("mac"))) {
                        return true;
                    }
                }
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    public final boolean a(k7 k7Var, e7 e7Var) {
        if (k7Var != null && e7Var != null) {
            try {
                if (k7Var.c() != null) {
                    if (e7Var.c().equals(k7Var.c().c())) {
                        return true;
                    }
                }
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    public static Location a(TencentLocationRequest tencentLocationRequest, boolean z) {
        if (tencentLocationRequest != null && tencentLocationRequest.isAllowGPS() && tencentLocationRequest.isAllowCache()) {
            return z ? o6.N : o6.M;
        }
        return null;
    }
}
