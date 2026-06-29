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
import com.amap.api.col.p1093sl.C0862ns;
import com.autonavi.aps.amapapi.C1052c;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1083f;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.autonavi.base.p001ae.gmap.glyph.FontStyle;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TreeMap;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.k */
/* JADX INFO: compiled from: WifiManagerWrapper.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1067k {

    /* JADX INFO: renamed from: d */
    static long f4184d;

    /* JADX INFO: renamed from: e */
    static long f4185e;

    /* JADX INFO: renamed from: f */
    static long f4186f;

    /* JADX INFO: renamed from: g */
    public static long f4187g;

    /* JADX INFO: renamed from: h */
    static long f4188h;

    /* JADX INFO: renamed from: v */
    public static HashMap<String, Long> f4189v = new HashMap<>(36);

    /* JADX INFO: renamed from: w */
    public static long f4190w = 0;

    /* JADX INFO: renamed from: x */
    static int f4191x = 0;

    /* JADX INFO: renamed from: z */
    public static long f4192z = 0;

    /* JADX INFO: renamed from: E */
    private C1052c f4197E;

    /* JADX INFO: renamed from: a */
    WifiManager f4198a;

    /* JADX INFO: renamed from: i */
    Context f4201i;

    /* JADX INFO: renamed from: t */
    C1065i f4212t;

    /* JADX INFO: renamed from: b */
    ArrayList<C0862ns> f4199b = new ArrayList<>();

    /* JADX INFO: renamed from: c */
    ArrayList<C0862ns> f4200c = new ArrayList<>();

    /* JADX INFO: renamed from: j */
    boolean f4202j = false;

    /* JADX INFO: renamed from: k */
    StringBuilder f4203k = null;

    /* JADX INFO: renamed from: l */
    boolean f4204l = true;

    /* JADX INFO: renamed from: m */
    boolean f4205m = true;

    /* JADX INFO: renamed from: n */
    boolean f4206n = true;

    /* JADX INFO: renamed from: B */
    private volatile C1066j f4194B = null;

    /* JADX INFO: renamed from: o */
    String f4207o = null;

    /* JADX INFO: renamed from: p */
    TreeMap<Integer, C0862ns> f4208p = null;

    /* JADX INFO: renamed from: q */
    public boolean f4209q = true;

    /* JADX INFO: renamed from: r */
    public boolean f4210r = true;

    /* JADX INFO: renamed from: s */
    public boolean f4211s = false;

    /* JADX INFO: renamed from: C */
    private String f4195C = "";

    /* JADX INFO: renamed from: u */
    long f4213u = 0;

    /* JADX INFO: renamed from: y */
    ConnectivityManager f4214y = null;

    /* JADX INFO: renamed from: D */
    private long f4196D = 30000;

    /* JADX INFO: renamed from: A */
    volatile boolean f4193A = false;

    /* JADX INFO: renamed from: a */
    public final void m4442a(C1052c c1052c) {
        this.f4197E = c1052c;
    }

    /* JADX INFO: renamed from: a */
    public final void m4444a(boolean z, boolean z2, boolean z3, long j) {
        this.f4204l = z;
        this.f4205m = z2;
        this.f4206n = z3;
        if (j < 10000) {
            this.f4196D = 10000L;
        } else {
            this.f4196D = j;
        }
    }

    /* JADX INFO: renamed from: d */
    public final String m4449d() {
        return this.f4207o;
    }

    /* JADX INFO: renamed from: h */
    public final void m4453h() {
        this.f4194B = null;
    }

    /* JADX INFO: renamed from: k */
    public final void m4456k() {
        if (this.f4198a == null) {
            return;
        }
        this.f4193A = true;
    }

    /* JADX INFO: renamed from: l */
    public final boolean m4457l() {
        return this.f4209q;
    }

    /* JADX INFO: renamed from: m */
    public final boolean m4458m() {
        return this.f4210r;
    }

    /* JADX INFO: renamed from: o */
    public final boolean m4460o() {
        return this.f4202j;
    }

    /* JADX INFO: renamed from: r */
    public final long m4462r() {
        return this.f4213u;
    }

    public C1067k(Context context, WifiManager wifiManager, Handler handler) {
        this.f4198a = wifiManager;
        this.f4201i = context;
        C1065i c1065i = new C1065i(context, "wifiAgee", handler);
        this.f4212t = c1065i;
        c1065i.m4324a();
    }

    /* JADX INFO: renamed from: a */
    public final ArrayList<C0862ns> m4441a() {
        if (!this.f4211s) {
            return this.f4200c;
        }
        m4446b(true);
        return this.f4200c;
    }

    /* JADX INFO: renamed from: s */
    private List<C0862ns> m4433s() {
        List<ScanResult> scanResults;
        if (this.f4198a != null) {
            try {
                if (C1087j.m4739c(this.f4201i, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                    scanResults = this.f4198a.getScanResults();
                } else {
                    C1079b.m4607a(new Exception("gst_n_aws"), "OPENSDK_WMW", "gsr_n_aws");
                    scanResults = null;
                }
                HashMap<String, Long> map = new HashMap<>(36);
                if (scanResults != null) {
                    for (ScanResult scanResult : scanResults) {
                        map.put(scanResult.BSSID, Long.valueOf(scanResult.timestamp));
                    }
                }
                if (f4189v.isEmpty() || !f4189v.equals(map)) {
                    f4189v = map;
                    f4190w = C1087j.m4727b();
                }
                this.f4207o = null;
                ArrayList arrayList = new ArrayList();
                this.f4195C = "";
                this.f4194B = m4459n();
                if (m4429a(this.f4194B)) {
                    this.f4195C = this.f4194B.m4421a();
                }
                if (scanResults != null && scanResults.size() > 0) {
                    int size = scanResults.size();
                    for (int i = 0; i < size; i++) {
                        ScanResult scanResult2 = scanResults.get(i);
                        C0862ns c0862ns = new C0862ns(!TextUtils.isEmpty(this.f4195C) && this.f4195C.equals(scanResult2.BSSID));
                        c0862ns.f2614b = scanResult2.SSID;
                        c0862ns.f2616d = scanResult2.frequency;
                        c0862ns.f2617e = scanResult2.timestamp;
                        c0862ns.f2613a = C0862ns.m3539a(scanResult2.BSSID);
                        c0862ns.f2615c = (short) scanResult2.level;
                        c0862ns.f2619g = (short) ((SystemClock.elapsedRealtime() - (scanResult2.timestamp / 1000)) / 1000);
                        if (c0862ns.f2619g < 0) {
                            c0862ns.f2619g = (short) 0;
                        }
                        c0862ns.f2618f = C1087j.m4727b();
                        arrayList.add(c0862ns);
                    }
                }
                this.f4212t.m4327a((List) arrayList);
                return arrayList;
            } catch (SecurityException e) {
                this.f4207o = e.getMessage();
            } catch (Throwable th) {
                this.f4207o = null;
                C1079b.m4607a(th, "WifiManagerWrapper", "getScanResults");
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    public static long m4430b() {
        return ((C1087j.m4727b() - f4190w) / 1000) + 1;
    }

    /* JADX INFO: renamed from: c */
    public final WifiInfo m4447c() {
        try {
            if (this.f4198a == null) {
                return null;
            }
            if (C1087j.m4739c(this.f4201i, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                return this.f4198a.getConnectionInfo();
            }
            C1079b.m4607a(new Exception("gci_n_aws"), "OPENSDK_WMW", "gci_n_aws");
            return null;
        } catch (Throwable th) {
            C1079b.m4607a(th, "WifiManagerWrapper", "getConnectionInfo");
            return null;
        }
    }

    /* JADX INFO: renamed from: t */
    private int m4434t() {
        WifiManager wifiManager = this.f4198a;
        if (wifiManager != null) {
            return wifiManager.getWifiState();
        }
        return 4;
    }

    /* JADX INFO: renamed from: u */
    private boolean m4435u() {
        long jM4727b = C1087j.m4727b() - f4184d;
        if (jM4727b < 4900) {
            return false;
        }
        if (m4436v() && jM4727b < 9900) {
            return false;
        }
        if (f4191x > 1) {
            long jM4593o = this.f4196D;
            if (jM4593o == 30000) {
                jM4593o = C1078a.m4593o() != -1 ? C1078a.m4593o() : 30000L;
            }
            if (Build.VERSION.SDK_INT >= 28 && jM4727b < jM4593o) {
                return false;
            }
        }
        if (this.f4198a != null) {
            f4184d = C1087j.m4727b();
            int i = f4191x;
            if (i < 2) {
                f4191x = i + 1;
            }
            if (C1087j.m4739c(this.f4201i, "WYW5kcm9pZC5wZXJtaXNzaW9uLkNIQU5HRV9XSUZJX1NUQVRF")) {
                return this.f4198a.startScan();
            }
            C1079b.m4607a(new Exception("n_cws"), "OPENSDK_WMW", "wfs_n_cws");
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public final boolean m4445a(ConnectivityManager connectivityManager) {
        try {
            if (C1087j.m4705a(connectivityManager.getActiveNetworkInfo()) == 1) {
                return m4429a(m4459n());
            }
            return false;
        } catch (Throwable th) {
            C1079b.m4607a(th, "WifiManagerWrapper", "wifiAccess");
            return false;
        }
    }

    /* JADX INFO: renamed from: v */
    private boolean m4436v() {
        if (this.f4214y == null) {
            this.f4214y = (ConnectivityManager) C1087j.m4707a(this.f4201i, "connectivity");
        }
        return m4445a(this.f4214y);
    }

    /* JADX INFO: renamed from: w */
    private boolean m4437w() {
        if (this.f4198a == null) {
            return false;
        }
        return C1087j.m4750g(this.f4201i);
    }

    /* JADX INFO: renamed from: a */
    public final void m4443a(boolean z) {
        Context context = this.f4201i;
        if (!C1078a.m4592n() || !this.f4206n || this.f4198a == null || context == null || !z || C1087j.m4736c() <= 17) {
            return;
        }
        ContentResolver contentResolver = context.getContentResolver();
        try {
            if (((Integer) C1083f.m4652a("android.provider.Settings$Global", "getInt", new Object[]{contentResolver, "wifi_scan_always_enabled"}, (Class<?>[]) new Class[]{ContentResolver.class, String.class})).intValue() == 0) {
                C1083f.m4652a("android.provider.Settings$Global", "putInt", new Object[]{contentResolver, "wifi_scan_always_enabled", 1}, (Class<?>[]) new Class[]{ContentResolver.class, String.class, Integer.TYPE});
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "WifiManagerWrapper", "enableWifiAlwaysScan");
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4429a(C1066j c1066j) {
        if (c1066j == null) {
            return false;
        }
        return c1066j.m4424d();
    }

    /* JADX INFO: renamed from: d */
    private void m4431d(boolean z) {
        ArrayList<C0862ns> arrayList = this.f4199b;
        if (arrayList == null || arrayList.isEmpty()) {
            return;
        }
        if (C1087j.m4727b() - f4187g > 3600000) {
            m4452g();
        }
        if (this.f4208p == null) {
            this.f4208p = new TreeMap<>(Collections.reverseOrder());
        }
        this.f4208p.clear();
        if (this.f4211s && z) {
            try {
                this.f4200c.clear();
            } catch (Throwable unused) {
            }
        }
        int size = this.f4199b.size();
        this.f4213u = 0L;
        for (int i = 0; i < size; i++) {
            C0862ns c0862ns = this.f4199b.get(i);
            if (c0862ns.f2620h) {
                this.f4213u = c0862ns.f2618f;
            }
            if (C1087j.m4718a(c0862ns != null ? C0862ns.m3540a(c0862ns.f2613a) : "") && (size <= 20 || m4428a(c0862ns.f2615c))) {
                if (this.f4211s && z) {
                    this.f4200c.add(c0862ns);
                }
                if (!TextUtils.isEmpty(c0862ns.f2614b)) {
                    if (!"<unknown ssid>".equals(c0862ns.f2614b)) {
                        c0862ns.f2614b = String.valueOf(i);
                    }
                } else {
                    c0862ns.f2614b = "unkwn";
                }
                this.f4208p.put(Integer.valueOf((c0862ns.f2615c * 25) + i), c0862ns);
            }
        }
        this.f4199b.clear();
        Iterator<C0862ns> it = this.f4208p.values().iterator();
        while (it.hasNext()) {
            this.f4199b.add(it.next());
        }
        this.f4208p.clear();
    }

    /* JADX INFO: renamed from: e */
    public final ArrayList<C0862ns> m4450e() {
        if (this.f4199b == null) {
            return null;
        }
        ArrayList<C0862ns> arrayList = new ArrayList<>();
        if (!this.f4199b.isEmpty()) {
            arrayList.addAll(this.f4199b);
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: b */
    public final void m4446b(boolean z) {
        if (z) {
            m4438x();
        } else {
            m4439y();
        }
        boolean z2 = false;
        if (this.f4193A) {
            this.f4193A = false;
            m4425A();
        }
        m4440z();
        if (C1087j.m4727b() - f4187g > 20000) {
            this.f4199b.clear();
        }
        f4185e = C1087j.m4727b();
        if (this.f4199b.isEmpty()) {
            f4187g = C1087j.m4727b();
            List<C0862ns> listM4433s = m4433s();
            if (listM4433s != null) {
                this.f4199b.addAll(listM4433s);
                z2 = true;
            }
        }
        m4431d(z2);
    }

    /* JADX INFO: renamed from: f */
    public final void m4451f() {
        try {
            this.f4211s = true;
            List<C0862ns> listM4433s = m4433s();
            if (listM4433s != null) {
                this.f4199b.clear();
                this.f4199b.addAll(listM4433s);
            }
            m4431d(true);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: x */
    private void m4438x() {
        if (m4427C()) {
            long jM4727b = C1087j.m4727b();
            if (jM4727b - f4185e >= 10000) {
                this.f4199b.clear();
                f4188h = f4187g;
            }
            m4439y();
            if (jM4727b - f4185e >= 10000) {
                for (int i = 20; i > 0 && f4187g == f4188h; i--) {
                    try {
                        Thread.sleep(150L);
                    } catch (Throwable unused) {
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: g */
    public final void m4452g() {
        this.f4194B = null;
        this.f4199b.clear();
    }

    /* JADX INFO: renamed from: y */
    private void m4439y() {
        if (m4427C()) {
            try {
                if (m4435u()) {
                    f4186f = C1087j.m4727b();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "WifiManager", "wifiScan");
            }
        }
    }

    /* JADX INFO: renamed from: z */
    private void m4440z() {
        List<C0862ns> listM4433s;
        if (f4188h != f4187g) {
            try {
                listM4433s = m4433s();
            } catch (Throwable th) {
                C1079b.m4607a(th, "WifiManager", "updateScanResult");
                listM4433s = null;
            }
            f4188h = f4187g;
            if (listM4433s != null) {
                this.f4199b.clear();
                this.f4199b.addAll(listM4433s);
            } else {
                this.f4199b.clear();
            }
        }
    }

    /* JADX INFO: renamed from: i */
    public final void m4454i() {
        f4192z = System.currentTimeMillis();
        C1052c c1052c = this.f4197E;
        if (c1052c != null) {
            c1052c.m4264b();
        }
    }

    /* JADX INFO: renamed from: j */
    public final void m4455j() {
        if (this.f4198a != null && C1087j.m4727b() - f4187g > 4900) {
            f4187g = C1087j.m4727b();
        }
    }

    /* JADX INFO: renamed from: A */
    private void m4425A() {
        int iM4434t;
        try {
            if (this.f4198a == null) {
                return;
            }
            try {
                iM4434t = m4434t();
            } catch (Throwable th) {
                C1079b.m4607a(th, "OPENSDK_WMW", "cwsc");
                iM4434t = 4;
            }
            if (this.f4199b == null) {
                this.f4199b = new ArrayList<>();
            }
            if (iM4434t == 0 || iM4434t == 1 || iM4434t == 4) {
                m4452g();
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m4428a(int i) {
        try {
            return WifiManager.calculateSignalLevel(i, 20) > 0;
        } catch (ArithmeticException e) {
            C1079b.m4607a(e, "Aps", "wifiSigFine");
            return true;
        }
    }

    /* JADX INFO: renamed from: B */
    private void m4426B() {
        try {
            if (C1087j.m4739c(this.f4201i, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF")) {
                this.f4210r = this.f4198a.isWifiEnabled();
            }
        } catch (Throwable unused) {
            C1081d.m4627b();
        }
    }

    /* JADX INFO: renamed from: C */
    private boolean m4427C() {
        this.f4209q = m4437w();
        m4426B();
        if (!this.f4209q || !this.f4204l) {
            return false;
        }
        if (f4186f != 0) {
            if (C1087j.m4727b() - f4186f < 4900 || C1087j.m4727b() - f4187g < 1500) {
                return false;
            }
            C1087j.m4727b();
        }
        return true;
    }

    /* JADX INFO: renamed from: n */
    public final C1066j m4459n() {
        m4426B();
        if (!m4458m()) {
            return null;
        }
        if (this.f4194B == null) {
            this.f4194B = new C1066j(m4447c());
        }
        return this.f4194B;
    }

    /* JADX INFO: renamed from: p */
    public final String m4461p() {
        boolean z;
        String str;
        StringBuilder sb = this.f4203k;
        if (sb == null) {
            this.f4203k = new StringBuilder(FontStyle.WEIGHT_BOLD);
        } else {
            sb.delete(0, sb.length());
        }
        this.f4202j = false;
        int size = this.f4199b.size();
        int i = 0;
        boolean z2 = false;
        boolean z3 = false;
        while (i < size) {
            String strM3540a = C0862ns.m3540a(this.f4199b.get(i).f2613a);
            if (!this.f4205m && !"<unknown ssid>".equals(this.f4199b.get(i).f2614b)) {
                z2 = true;
            }
            if (TextUtils.isEmpty(this.f4195C) || !this.f4195C.equals(strM3540a)) {
                z = z3;
                str = "nb";
            } else {
                str = "access";
                z = true;
            }
            this.f4203k.append(String.format(Locale.US, "#%s,%s", strM3540a, str));
            i++;
            z3 = z;
        }
        if (this.f4199b.size() == 0) {
            z2 = true;
        }
        if (!this.f4205m && !z2) {
            this.f4202j = true;
        }
        if (!z3 && !TextUtils.isEmpty(this.f4195C)) {
            StringBuilder sb2 = this.f4203k;
            sb2.append("#");
            sb2.append(this.f4195C);
            this.f4203k.append(",access");
        }
        return this.f4203k.toString();
    }

    /* JADX INFO: renamed from: c */
    public final void m4448c(boolean z) {
        m4452g();
        this.f4199b.clear();
        this.f4212t.m4328a(z);
    }

    /* JADX INFO: renamed from: q */
    public static String m4432q() {
        return String.valueOf(C1087j.m4727b() - f4187g);
    }
}
