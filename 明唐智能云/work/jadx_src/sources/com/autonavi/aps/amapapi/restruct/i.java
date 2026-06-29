package com.autonavi.aps.amapapi.restruct;

import android.content.ContentResolver;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Handler;
import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.p0003l.ks;
import com.autonavi.base.ae.gmap.glyph.FontStyle;
import com.umeng.analytics.pro.ak;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TreeMap;

/* JADX INFO: compiled from: WifiManagerWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public final class i {
    static long d;
    static long e;
    static long f;
    public static long g;
    static long h;
    private com.autonavi.aps.amapapi.c E;
    WifiManager a;
    Context i;
    h t;
    public static HashMap<String, Long> w = new HashMap<>(36);
    public static long x = 0;
    static int y = 0;
    public static long A = 0;
    ArrayList<ks> b = new ArrayList<>();
    ArrayList<ks> c = new ArrayList<>();
    boolean j = false;
    StringBuilder k = null;
    boolean l = true;
    boolean m = true;
    boolean n = true;
    private volatile WifiInfo C = null;
    String o = null;
    TreeMap<Integer, ks> p = null;
    public boolean q = true;
    public boolean r = true;
    public boolean s = false;
    String u = "";
    long v = 0;
    ConnectivityManager z = null;
    private long D = 30000;
    volatile boolean B = false;

    public i(Context context, WifiManager wifiManager, Handler handler) {
        this.a = wifiManager;
        this.i = context;
        h hVar = new h(context, "wifiAgee", handler);
        this.t = hVar;
        hVar.a();
    }

    public final ArrayList<ks> a() {
        if (!this.s) {
            return this.c;
        }
        b(true);
        return this.c;
    }

    private List<ks> r() {
        List<ScanResult> scanResults;
        if (this.a != null) {
            try {
                if (com.autonavi.aps.amapapi.utils.i.c(this.i, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                    scanResults = this.a.getScanResults();
                } else {
                    com.autonavi.aps.amapapi.utils.b.a(new Exception("gst_n_aws"), "OPENSDK_WMW", "gsr_n_aws");
                    scanResults = null;
                }
                if (Build.VERSION.SDK_INT >= 17) {
                    HashMap<String, Long> map = new HashMap<>(36);
                    if (scanResults != null) {
                        for (ScanResult scanResult : scanResults) {
                            map.put(scanResult.BSSID, Long.valueOf(scanResult.timestamp));
                        }
                    }
                    if (w.isEmpty() || !w.equals(map)) {
                        w = map;
                        x = com.autonavi.aps.amapapi.utils.i.b();
                    }
                } else {
                    x = com.autonavi.aps.amapapi.utils.i.b();
                }
                this.o = null;
                ArrayList arrayList = new ArrayList();
                this.u = "";
                this.C = m();
                if (a(this.C)) {
                    this.u = this.C.getBSSID();
                }
                if (scanResults != null && scanResults.size() > 0) {
                    int size = scanResults.size();
                    for (int i = 0; i < size; i++) {
                        ScanResult scanResult2 = scanResults.get(i);
                        ks ksVar = new ks(!TextUtils.isEmpty(this.u) && this.u.equals(scanResult2.BSSID));
                        ksVar.b = scanResult2.SSID;
                        ksVar.d = scanResult2.frequency;
                        ksVar.e = scanResult2.timestamp;
                        ksVar.a = ks.a(scanResult2.BSSID);
                        ksVar.c = (short) scanResult2.level;
                        if (Build.VERSION.SDK_INT >= 17) {
                            ksVar.g = (short) ((SystemClock.elapsedRealtime() - (scanResult2.timestamp / 1000)) / 1000);
                            if (ksVar.g < 0) {
                                ksVar.g = (short) 0;
                            }
                        }
                        ksVar.f = com.autonavi.aps.amapapi.utils.i.b();
                        arrayList.add(ksVar);
                    }
                }
                this.t.a((List) arrayList);
                return arrayList;
            } catch (SecurityException e2) {
                this.o = e2.getMessage();
            } catch (Throwable th) {
                this.o = null;
                com.autonavi.aps.amapapi.utils.b.a(th, "WifiManagerWrapper", "getScanResults");
            }
        }
        return null;
    }

    public static long b() {
        return ((com.autonavi.aps.amapapi.utils.i.b() - x) / 1000) + 1;
    }

    public final WifiInfo c() {
        try {
            if (this.a == null) {
                return null;
            }
            if (com.autonavi.aps.amapapi.utils.i.c(this.i, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                return this.a.getConnectionInfo();
            }
            com.autonavi.aps.amapapi.utils.b.a(new Exception("gci_n_aws"), "OPENSDK_WMW", "gci_n_aws");
            return null;
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "WifiManagerWrapper", "getConnectionInfo");
            return null;
        }
    }

    private int s() {
        WifiManager wifiManager = this.a;
        if (wifiManager != null) {
            return wifiManager.getWifiState();
        }
        return 4;
    }

    private boolean t() {
        long jB = com.autonavi.aps.amapapi.utils.i.b() - d;
        if (jB < 4900) {
            return false;
        }
        if (u() && jB < 9900) {
            return false;
        }
        if (y > 1) {
            long jO = this.D;
            if (jO == 30000) {
                jO = com.autonavi.aps.amapapi.utils.a.o() != -1 ? com.autonavi.aps.amapapi.utils.a.o() : 30000L;
            }
            if (Build.VERSION.SDK_INT >= 28 && jB < jO) {
                return false;
            }
        }
        if (this.a != null) {
            d = com.autonavi.aps.amapapi.utils.i.b();
            int i = y;
            if (i < 2) {
                y = i + 1;
            }
            if (com.autonavi.aps.amapapi.utils.i.c(this.i, "WYW5kcm9pZC5wZXJtaXNzaW9uLkNIQU5HRV9XSUZJX1NUQVRF")) {
                return this.a.startScan();
            }
            com.autonavi.aps.amapapi.utils.b.a(new Exception("n_cws"), "OPENSDK_WMW", "wfs_n_cws");
        }
        return false;
    }

    public final boolean a(ConnectivityManager connectivityManager) {
        try {
            if (com.autonavi.aps.amapapi.utils.i.a(connectivityManager.getActiveNetworkInfo()) == 1) {
                return a(c());
            }
            return false;
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "WifiManagerWrapper", "wifiAccess");
            return false;
        }
    }

    private boolean u() {
        if (this.z == null) {
            this.z = (ConnectivityManager) com.autonavi.aps.amapapi.utils.i.a(this.i, "connectivity");
        }
        return a(this.z);
    }

    private boolean v() {
        if (this.a == null) {
            return false;
        }
        return com.autonavi.aps.amapapi.utils.i.g(this.i);
    }

    public final void a(boolean z) {
        Context context = this.i;
        if (!com.autonavi.aps.amapapi.utils.a.n() || !this.n || this.a == null || context == null || !z || com.autonavi.aps.amapapi.utils.i.c() <= 17) {
            return;
        }
        ContentResolver contentResolver = context.getContentResolver();
        try {
            if (((Integer) com.autonavi.aps.amapapi.utils.e.a("android.provider.Settings$Global", "getInt", new Object[]{contentResolver, "wifi_scan_always_enabled"}, (Class<?>[]) new Class[]{ContentResolver.class, String.class})).intValue() == 0) {
                com.autonavi.aps.amapapi.utils.e.a("android.provider.Settings$Global", "putInt", new Object[]{contentResolver, "wifi_scan_always_enabled", 1}, (Class<?>[]) new Class[]{ContentResolver.class, String.class, Integer.TYPE});
            }
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "WifiManagerWrapper", "enableWifiAlwaysScan");
        }
    }

    public static boolean a(WifiInfo wifiInfo) {
        return (wifiInfo == null || TextUtils.isEmpty(wifiInfo.getSSID()) || !com.autonavi.aps.amapapi.utils.i.a(wifiInfo.getBSSID())) ? false : true;
    }

    public final String d() {
        return this.o;
    }

    private void d(boolean z) {
        ArrayList<ks> arrayList = this.b;
        if (arrayList == null || arrayList.isEmpty()) {
            return;
        }
        if (com.autonavi.aps.amapapi.utils.i.b() - g > com.heytap.mcssdk.constant.a.e) {
            g();
        }
        if (this.p == null) {
            this.p = new TreeMap<>(Collections.reverseOrder());
        }
        this.p.clear();
        if (this.s && z) {
            try {
                this.c.clear();
            } catch (Throwable unused) {
            }
        }
        int size = this.b.size();
        this.v = 0L;
        for (int i = 0; i < size; i++) {
            ks ksVar = this.b.get(i);
            if (ksVar.h) {
                this.v = ksVar.f;
            }
            if (com.autonavi.aps.amapapi.utils.i.a(ksVar != null ? ks.a(ksVar.a) : "") && (size <= 20 || a(ksVar.c))) {
                if (this.s && z) {
                    this.c.add(ksVar);
                }
                if (!TextUtils.isEmpty(ksVar.b)) {
                    if (!"<unknown ssid>".equals(ksVar.b)) {
                        ksVar.b = String.valueOf(i);
                    }
                } else {
                    ksVar.b = "unkwn";
                }
                this.p.put(Integer.valueOf((ksVar.c * 25) + i), ksVar);
            }
        }
        this.b.clear();
        Iterator<ks> it = this.p.values().iterator();
        while (it.hasNext()) {
            this.b.add(it.next());
        }
        this.p.clear();
    }

    public final ArrayList<ks> e() {
        if (this.b == null) {
            return null;
        }
        ArrayList<ks> arrayList = new ArrayList<>();
        if (!this.b.isEmpty()) {
            arrayList.addAll(this.b);
        }
        return arrayList;
    }

    public final void b(boolean z) {
        if (z) {
            w();
        } else {
            x();
        }
        boolean z2 = false;
        if (this.B) {
            this.B = false;
            z();
        }
        y();
        if (com.autonavi.aps.amapapi.utils.i.b() - g > 20000) {
            this.b.clear();
        }
        e = com.autonavi.aps.amapapi.utils.i.b();
        if (this.b.isEmpty()) {
            g = com.autonavi.aps.amapapi.utils.i.b();
            List<ks> listR = r();
            if (listR != null) {
                this.b.addAll(listR);
                z2 = true;
            }
        }
        d(z2);
    }

    public final void f() {
        try {
            this.s = true;
            List<ks> listR = r();
            if (listR != null) {
                this.b.clear();
                this.b.addAll(listR);
            }
            d(true);
        } catch (Throwable unused) {
        }
    }

    private void w() {
        if (B()) {
            long jB = com.autonavi.aps.amapapi.utils.i.b();
            if (jB - e >= com.heytap.mcssdk.constant.a.q) {
                this.b.clear();
                h = g;
            }
            x();
            if (jB - e >= com.heytap.mcssdk.constant.a.q) {
                for (int i = 20; i > 0 && g == h; i--) {
                    try {
                        Thread.sleep(150L);
                    } catch (Throwable unused) {
                    }
                }
            }
        }
    }

    public final void a(boolean z, boolean z2, boolean z3, long j) {
        this.l = z;
        this.m = z2;
        this.n = z3;
        if (j < com.heytap.mcssdk.constant.a.q) {
            this.D = com.heytap.mcssdk.constant.a.q;
        } else {
            this.D = j;
        }
    }

    public final void g() {
        this.C = null;
        this.b.clear();
    }

    private void x() {
        if (B()) {
            try {
                if (t()) {
                    f = com.autonavi.aps.amapapi.utils.i.b();
                }
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "WifiManager", "wifiScan");
            }
        }
    }

    private void y() {
        if (h != g) {
            List<ks> listR = null;
            try {
                listR = r();
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "WifiManager", "updateScanResult");
            }
            h = g;
            if (listR != null) {
                this.b.clear();
                this.b.addAll(listR);
            } else {
                this.b.clear();
            }
        }
    }

    public final void a(com.autonavi.aps.amapapi.c cVar) {
        this.E = cVar;
    }

    public final void h() {
        A = System.currentTimeMillis();
        com.autonavi.aps.amapapi.c cVar = this.E;
        if (cVar != null) {
            cVar.b();
        }
    }

    public final void i() {
        if (this.a != null && com.autonavi.aps.amapapi.utils.i.b() - g > 4900) {
            g = com.autonavi.aps.amapapi.utils.i.b();
        }
    }

    private void z() {
        int iS;
        try {
            if (this.a == null) {
                return;
            }
            try {
                iS = s();
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "OPENSDK_WMW", "cwsc");
                iS = 4;
            }
            if (this.b == null) {
                this.b = new ArrayList<>();
            }
            if (iS == 0 || iS == 1 || iS == 4) {
                g();
            }
        } catch (Throwable unused) {
        }
    }

    public final void j() {
        if (this.a == null) {
            return;
        }
        this.B = true;
    }

    private static boolean a(int i) {
        int iCalculateSignalLevel = 20;
        try {
            iCalculateSignalLevel = WifiManager.calculateSignalLevel(i, 20);
        } catch (ArithmeticException e2) {
            com.autonavi.aps.amapapi.utils.b.a(e2, "Aps", "wifiSigFine");
        }
        return iCalculateSignalLevel > 0;
    }

    public final boolean k() {
        return this.q;
    }

    public final boolean l() {
        return this.r;
    }

    private void A() {
        try {
            if (com.autonavi.aps.amapapi.utils.i.c(this.i, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                this.r = this.a.isWifiEnabled();
            }
        } catch (Throwable unused) {
        }
    }

    private boolean B() {
        this.q = v();
        A();
        if (this.q && this.l) {
            if (f == 0) {
                return true;
            }
            if (com.autonavi.aps.amapapi.utils.i.b() - f >= 4900 && com.autonavi.aps.amapapi.utils.i.b() - g >= 1500) {
                int i = ((com.autonavi.aps.amapapi.utils.i.b() - g) > 4900L ? 1 : ((com.autonavi.aps.amapapi.utils.i.b() - g) == 4900L ? 0 : -1));
                return true;
            }
        }
        return false;
    }

    public final WifiInfo m() {
        this.C = c();
        return this.C;
    }

    public final boolean n() {
        return this.j;
    }

    public final String o() {
        boolean z;
        String str;
        StringBuilder sb = this.k;
        if (sb == null) {
            this.k = new StringBuilder(FontStyle.WEIGHT_BOLD);
        } else {
            sb.delete(0, sb.length());
        }
        this.j = false;
        int size = this.b.size();
        int i = 0;
        boolean z2 = false;
        boolean z3 = false;
        while (i < size) {
            String strA = ks.a(this.b.get(i).a);
            if (!this.m && !"<unknown ssid>".equals(this.b.get(i).b)) {
                z2 = true;
            }
            if (TextUtils.isEmpty(this.u) || !this.u.equals(strA)) {
                z = z3;
                str = "nb";
            } else {
                str = ak.Q;
                z = true;
            }
            this.k.append(String.format(Locale.US, "#%s,%s", strA, str));
            i++;
            z3 = z;
        }
        if (this.b.size() == 0) {
            z2 = true;
        }
        if (!this.m && !z2) {
            this.j = true;
        }
        if (!z3 && !TextUtils.isEmpty(this.u)) {
            StringBuilder sb2 = this.k;
            sb2.append("#");
            sb2.append(this.u);
            this.k.append(",access");
        }
        return this.k.toString();
    }

    public final void c(boolean z) {
        g();
        this.b.clear();
        this.t.a(z);
    }

    public static String p() {
        return String.valueOf(com.autonavi.aps.amapapi.utils.i.b() - g);
    }

    public final long q() {
        return this.v;
    }
}
