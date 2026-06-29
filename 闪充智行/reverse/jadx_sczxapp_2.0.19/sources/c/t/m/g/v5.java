package c.t.m.g;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.location.LocationManager;
import android.net.wifi.WifiManager;
import android.os.Bundle;
import android.os.HandlerThread;
import android.telephony.TelephonyManager;
import c.t.m.g.g3;
import java.io.IOException;
import java.util.HashMap;
import java.util.Locale;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v5 {
    public static HandlerThread p;
    public static volatile v5 q;
    public final Context a;
    public final w5 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ExecutorService f193c;
    public final HashMap<String, x5> d;
    public final PackageManager e;
    public final TelephonyManager f;
    public final WifiManager g;
    public final LocationManager h;
    public final n7 i;
    public CountDownLatch j;
    public String k;
    public y7 l;
    public h3 m;
    public h3 n;
    public byte[] o;

    /* JADX INFO: compiled from: TML */
    public class a implements y2 {
        public a(v5 v5Var) {
        }

        @Override // c.t.m.g.y2
        public void a(int i, String str, String str2) {
            l5.k().a(str, str2);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b implements ThreadFactory {
        public b(v5 v5Var) {
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            return new Thread(runnable, "network_request_pool");
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            v5.this.q();
            v5.this.j.countDown();
        }
    }

    public v5(Context context) {
        this.a = context;
        x2.a(new a(this));
        this.o = i4.a(16);
        this.m = p2.a().a(g3.a.CORELOG);
        this.n = p2.a().a(g3.a.FORMALLOCREQ);
        this.e = context.getPackageManager();
        this.f = (TelephonyManager) context.getSystemService("phone");
        this.g = (WifiManager) context.getSystemService("wifi");
        this.h = (LocationManager) context.getSystemService("location");
        this.l = new z7(context);
        this.i = new s6(context, n8.a(context.getPackageName()));
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(1, 5, 60000L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(), new b(this));
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        this.f193c = threadPoolExecutor;
        HandlerThread handlerThread = new HandlerThread("GeoLocationService");
        p = handlerThread;
        handlerThread.start();
        HashMap<String, x5> map = new HashMap<>();
        this.d = map;
        map.put("cell", new y5("cell"));
        w5 w5Var = new w5();
        this.b = w5Var;
        try {
            String strB = b(context);
            if (f8.d()) {
                f8.b("AppContext", "key = " + strB);
            }
            w5Var.d(strB);
        } catch (Exception unused) {
            if (f8.d()) {
                f8.b("AppContext", "transactionTooLarge");
            }
        }
        k8.a(context.getApplicationContext());
        p();
    }

    public static v5 c() {
        return q;
    }

    public h3 b() {
        return this.m;
    }

    public byte[] d() {
        return this.o;
    }

    public LocationManager e() {
        return this.h;
    }

    public y7 f() {
        return this.l;
    }

    public h3 g() {
        return this.n;
    }

    public TelephonyManager h() {
        return this.f;
    }

    public ExecutorService i() {
        return this.f193c;
    }

    public WifiManager j() {
        return this.g;
    }

    public HandlerThread k() {
        HandlerThread handlerThread;
        synchronized (v5.class) {
            HandlerThread handlerThread2 = p;
            if (handlerThread2 == null || handlerThread2.getLooper() == null || !p.isAlive()) {
                HandlerThread handlerThread3 = new HandlerThread("GeoLocationService");
                p = handlerThread3;
                handlerThread3.start();
            }
            handlerThread = p;
        }
        return handlerThread;
    }

    public boolean l() {
        return this.h != null;
    }

    public boolean m() {
        return this.f != null;
    }

    public boolean n() {
        return this.g != null;
    }

    public final void o() {
        w5 w5Var = this.b;
        PackageInfo packageInfoR = r();
        w5Var.b(packageInfoR.versionCode);
        w5Var.l(packageInfoR.versionName);
        CharSequence charSequenceLoadLabel = this.a.getApplicationInfo().loadLabel(this.e);
        w5Var.a(charSequenceLoadLabel != null ? charSequenceLoadLabel.toString() : "unknown");
        try {
            TelephonyManager telephonyManagerH = h();
            if (telephonyManagerH != null) {
                this.k = j8.a(g5.i(), j8.a).toUpperCase(Locale.ENGLISH);
                String strA = j8.a(g5.j(), j8.b);
                w5Var.a(telephonyManagerH.getPhoneType());
                String networkOperator = telephonyManagerH.getNetworkOperator();
                String simOperator = telephonyManagerH.getSimOperator();
                if (networkOperator == null) {
                    networkOperator = "";
                }
                w5Var.g(networkOperator);
                if (simOperator == null) {
                    simOperator = "";
                }
                w5Var.i(simOperator);
                w5Var.b(this.k);
                w5Var.k(strA);
                if (f8.d()) {
                    f8.c("AppContext", "mDeviceId: " + this.k + "; subscriberId: " + strA + com.alipay.sdk.m.y.j.b);
                }
            }
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("AppContext", "", th);
            }
        }
        w5Var.f(j8.a(g5.l().replaceAll(":", "").toUpperCase(Locale.ENGLISH), j8.f132c));
        PackageManager packageManager = this.e;
        boolean zHasSystemFeature = packageManager.hasSystemFeature("android.hardware.location.gps");
        boolean zHasSystemFeature2 = packageManager.hasSystemFeature("android.hardware.wifi");
        boolean zHasSystemFeature3 = packageManager.hasSystemFeature("android.hardware.telephony");
        w5Var.b(zHasSystemFeature);
        w5Var.c(zHasSystemFeature2);
        w5Var.a(zHasSystemFeature3);
    }

    public void p() {
        this.j = new CountDownLatch(1);
        new Thread(new c()).start();
    }

    public void q() {
        try {
            if (f8.d()) {
                f8.c("AppContext", "doInBg: app status init start");
            }
            o();
            if (f8.d()) {
                f8.c("AppContext", "doInBg: app status init done");
            }
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("AppContext", "doInBg: app status init error", th);
            }
        }
    }

    public final PackageInfo r() {
        try {
            return this.e.getPackageInfo(this.a.getPackageName(), 0);
        } catch (PackageManager.NameNotFoundException unused) {
            return new PackageInfo();
        }
    }

    public static v5 a(Context context) {
        if (q == null) {
            synchronized (v5.class) {
                if (q == null) {
                    q = new v5(context);
                }
            }
        }
        return q;
    }

    public String b(String str) {
        return this.i.a(str);
    }

    public static String b(Context context) {
        try {
            Bundle bundle = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData;
            if (bundle != null) {
                if (bundle.containsKey("TencentGeoLocationSDK")) {
                    return bundle.getString("TencentGeoLocationSDK");
                }
                if (bundle.containsKey("TencentMapSDK")) {
                    return bundle.getString("TencentMapSDK");
                }
            }
        } catch (Exception unused) {
        }
        return "";
    }

    public w5 a() {
        return this.b;
    }

    public x5 a(String str) {
        return this.d.get(str);
    }

    public Bundle a(String str, byte[] bArr, boolean z, boolean z2) throws IOException {
        byte[] bArrB;
        String str2;
        long jCurrentTimeMillis = System.currentTimeMillis();
        Bundle bundleA = this.i.a(str, bArr);
        f8.a("HalleyTimeCost: " + (System.currentTimeMillis() - jCurrentTimeMillis) + ", reqKey: " + bundleA.getString("req_key"));
        if (z2) {
            if (f8.d()) {
                f8.c("AppContext", "currnt reqeust is iot");
            }
            if (z) {
                bArrB = n8.b(bundleA.getByteArray("data_bytes"));
            } else {
                bArrB = bundleA.getByteArray("data_bytes");
            }
        } else {
            if (f8.d()) {
                f8.c("AppContext", "currnt reqeust is not iot");
            }
            byte[] byteArray = bundleA.getByteArray("data_bytes");
            byte[] bArrD = c().d();
            byte[] bArrA = e4.a(byteArray, bArrD, bArrD);
            bArrB = z ? n8.b(bArrA) : bArrA;
        }
        if (bArrB != null) {
            str2 = new String(bArrB, bundleA.getString("data_charset"));
        } else {
            if (f8.d()) {
                f8.c("AppContext", "postSync: inflate failed");
            }
            str2 = "{}";
        }
        bundleA.remove("data_charset");
        bundleA.remove("data_bytes");
        bundleA.putString("result", str2);
        return bundleA;
    }
}
