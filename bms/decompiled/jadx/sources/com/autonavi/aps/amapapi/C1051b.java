package com.autonavi.aps.amapapi;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.location.LocationManager;
import android.net.ConnectivityManager;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.provider.Settings;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0715ig;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.col.p1093sl.C0720il;
import com.amap.api.col.p1093sl.C0729iu;
import com.amap.api.col.p1093sl.C0759jx;
import com.amap.api.col.p1093sl.C0793ld;
import com.amap.api.col.p1093sl.C0862ns;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.autonavi.aps.amapapi.filters.C1055a;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.restruct.C1058b;
import com.autonavi.aps.amapapi.restruct.C1060d;
import com.autonavi.aps.amapapi.restruct.C1061e;
import com.autonavi.aps.amapapi.restruct.C1062f;
import com.autonavi.aps.amapapi.restruct.C1063g;
import com.autonavi.aps.amapapi.restruct.C1067k;
import com.autonavi.aps.amapapi.security.C1068a;
import com.autonavi.aps.amapapi.storage.C1069a;
import com.autonavi.aps.amapapi.trans.C1072a;
import com.autonavi.aps.amapapi.trans.C1074c;
import com.autonavi.aps.amapapi.trans.C1075d;
import com.autonavi.aps.amapapi.trans.C1076e;
import com.autonavi.aps.amapapi.trans.C1077f;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1083f;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.autonavi.base.p001ae.gmap.glyph.FontStyle;
import com.hjq.permissions.Permission;
import io.dcloud.common.util.ExifInterface;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.b */
/* JADX INFO: compiled from: Aps.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1051b {

    /* JADX INFO: renamed from: A */
    static int f3988A = -1;

    /* JADX INFO: renamed from: K */
    private static boolean f3991K = false;

    /* JADX INFO: renamed from: F */
    boolean f3995F;

    /* JADX INFO: renamed from: N */
    private Handler f4002N;

    /* JADX INFO: renamed from: O */
    private C1063g f4003O;

    /* JADX INFO: renamed from: P */
    private String f4004P;

    /* JADX INFO: renamed from: R */
    private C1052c f4005R;

    /* JADX INFO: renamed from: D */
    public static String[] f3989D = {Permission.ACCESS_COARSE_LOCATION, Permission.ACCESS_FINE_LOCATION};

    /* JADX INFO: renamed from: E */
    public static String f3990E = Permission.ACCESS_BACKGROUND_LOCATION;

    /* JADX INFO: renamed from: Q */
    private static volatile boolean f3992Q = false;

    /* JADX INFO: renamed from: a */
    Context f4006a = null;

    /* JADX INFO: renamed from: b */
    ConnectivityManager f4007b = null;

    /* JADX INFO: renamed from: c */
    C1067k f4008c = null;

    /* JADX INFO: renamed from: d */
    C1061e f4009d = null;

    /* JADX INFO: renamed from: e */
    C1069a f4010e = null;

    /* JADX INFO: renamed from: f */
    C1076e f4011f = null;

    /* JADX INFO: renamed from: g */
    ArrayList<C0862ns> f4012g = new ArrayList<>();

    /* JADX INFO: renamed from: h */
    a f4013h = null;

    /* JADX INFO: renamed from: i */
    AMapLocationClientOption f4014i = new AMapLocationClientOption();

    /* JADX INFO: renamed from: j */
    C1056a f4015j = null;

    /* JADX INFO: renamed from: k */
    long f4016k = 0;

    /* JADX INFO: renamed from: I */
    private int f3998I = 0;

    /* JADX INFO: renamed from: l */
    C1077f f4017l = null;

    /* JADX INFO: renamed from: m */
    boolean f4018m = false;

    /* JADX INFO: renamed from: J */
    private String f3999J = null;

    /* JADX INFO: renamed from: n */
    C1074c f4019n = null;

    /* JADX INFO: renamed from: o */
    StringBuilder f4020o = new StringBuilder();

    /* JADX INFO: renamed from: p */
    boolean f4021p = true;

    /* JADX INFO: renamed from: q */
    boolean f4022q = true;

    /* JADX INFO: renamed from: r */
    AMapLocationClientOption.GeoLanguage f4023r = AMapLocationClientOption.GeoLanguage.DEFAULT;

    /* JADX INFO: renamed from: s */
    boolean f4024s = true;

    /* JADX INFO: renamed from: t */
    boolean f4025t = false;

    /* JADX INFO: renamed from: L */
    private String f4000L = null;

    /* JADX INFO: renamed from: u */
    StringBuilder f4026u = null;

    /* JADX INFO: renamed from: v */
    boolean f4027v = false;

    /* JADX INFO: renamed from: w */
    public boolean f4028w = false;

    /* JADX INFO: renamed from: x */
    int f4029x = 12;

    /* JADX INFO: renamed from: M */
    private boolean f4001M = true;

    /* JADX INFO: renamed from: y */
    C1058b f4030y = null;

    /* JADX INFO: renamed from: z */
    boolean f4031z = false;

    /* JADX INFO: renamed from: B */
    C1055a f3993B = null;

    /* JADX INFO: renamed from: C */
    String f3994C = null;

    /* JADX INFO: renamed from: G */
    IntentFilter f3996G = null;

    /* JADX INFO: renamed from: H */
    LocationManager f3997H = null;

    /* JADX INFO: renamed from: d */
    private void m4214d(C1056a c1056a) {
        if (c1056a != null) {
            this.f4015j = c1056a;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4232a(Handler handler) {
        this.f4002N = handler;
    }

    public C1051b(boolean z) {
        this.f3995F = z;
    }

    /* JADX INFO: renamed from: a */
    public final void m4231a(Context context) {
        try {
            if (this.f4006a != null) {
                return;
            }
            this.f3993B = new C1055a();
            Context applicationContext = context.getApplicationContext();
            this.f4006a = applicationContext;
            C1087j.m4729b(applicationContext);
            if (this.f4008c == null) {
                this.f4008c = new C1067k(this.f4006a, (WifiManager) C1087j.m4707a(this.f4006a, "wifi"), this.f4002N);
            }
            if (this.f4009d == null) {
                this.f4009d = new C1061e(this.f4006a, this.f4002N);
            }
            this.f4003O = new C1063g(context, this.f4002N);
            if (this.f4010e == null) {
                this.f4010e = new C1069a();
            }
            if (this.f4011f == null) {
                this.f4011f = new C1076e();
            }
        } catch (Throwable th) {
            th.printStackTrace();
            C1079b.m4607a(th, "Aps", "initBase");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4230a() {
        C1061e c1061e = this.f4009d;
        if (c1061e != null) {
            c1061e.m4385b();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4238b() {
        this.f4019n = C1074c.m4531a(this.f4006a);
        m4215i();
        if (this.f4007b == null) {
            this.f4007b = (ConnectivityManager) C1087j.m4707a(this.f4006a, "connectivity");
        }
        if (this.f4017l == null) {
            this.f4017l = new C1077f();
        }
    }

    /* JADX INFO: renamed from: i */
    private void m4215i() {
        if (this.f4019n != null) {
            try {
                if (this.f4014i == null) {
                    this.f4014i = new AMapLocationClientOption();
                }
                this.f4019n.m4535a(this.f4014i.getHttpTimeOut(), this.f4014i.getLocationProtocol().equals(AMapLocationClientOption.AMapLocationProtocol.HTTPS), m4216j());
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.b$1, reason: invalid class name */
    /* JADX INFO: compiled from: Aps.java */
    static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f4032a;

        static {
            int[] iArr = new int[AMapLocationClientOption.GeoLanguage.values().length];
            f4032a = iArr;
            try {
                iArr[AMapLocationClientOption.GeoLanguage.DEFAULT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f4032a[AMapLocationClientOption.GeoLanguage.ZH.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f4032a[AMapLocationClientOption.GeoLanguage.EN.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: renamed from: j */
    private int m4216j() {
        int i;
        if (this.f4014i.getGeoLanguage() == null || (i = AnonymousClass1.f4032a[this.f4014i.getGeoLanguage().ordinal()]) == 1) {
            return 0;
        }
        if (i != 2) {
            return i != 3 ? 0 : 2;
        }
        return 1;
    }

    /* JADX INFO: renamed from: c */
    public final void m4241c() {
        if (this.f4030y == null) {
            this.f4030y = new C1058b(this.f4006a);
        }
        m4219m();
        C1067k c1067k = this.f4008c;
        if (c1067k != null) {
            c1067k.m4446b(false);
            this.f4012g = this.f4008c.m4450e();
        }
        C1061e c1061e = this.f4009d;
        if (c1061e != null) {
            c1061e.m4384a(false, m4223q());
        }
        this.f4010e.m4489a(this.f4006a);
        m4211b(this.f4006a);
        this.f4028w = true;
    }

    /* JADX INFO: renamed from: a */
    public final void m4234a(AMapLocationClientOption aMapLocationClientOption) {
        this.f4014i = aMapLocationClientOption;
        if (aMapLocationClientOption == null) {
            this.f4014i = new AMapLocationClientOption();
        }
        C1067k c1067k = this.f4008c;
        if (c1067k != null) {
            this.f4014i.isWifiActiveScan();
            c1067k.m4444a(this.f4014i.isWifiScan(), this.f4014i.isMockEnable(), AMapLocationClientOption.isOpenAlwaysScanWifi(), aMapLocationClientOption.getScanWifiInterval());
        }
        m4215i();
        C1069a c1069a = this.f4010e;
        if (c1069a != null) {
            c1069a.m4490a(this.f4014i);
        }
        C1076e c1076e = this.f4011f;
        if (c1076e != null) {
            c1076e.m4554a(this.f4014i);
        }
        C1061e c1061e = this.f4009d;
        if (c1061e != null) {
            c1061e.m4388c(this.f4014i.isNoLocReqCgiEnable());
        }
        m4217k();
    }

    /* JADX INFO: renamed from: k */
    private void m4217k() {
        boolean zIsNeedAddress;
        boolean z;
        boolean zIsOffset;
        boolean zIsLocationCacheEnable;
        AMapLocationClientOption.GeoLanguage geoLanguage = AMapLocationClientOption.GeoLanguage.DEFAULT;
        boolean z2 = true;
        try {
            geoLanguage = this.f4014i.getGeoLanguage();
            zIsNeedAddress = this.f4014i.isNeedAddress();
            try {
                zIsOffset = this.f4014i.isOffset();
                try {
                    zIsLocationCacheEnable = this.f4014i.isLocationCacheEnable();
                } catch (Throwable unused) {
                    z2 = zIsOffset;
                    z = true;
                    boolean z3 = z;
                    zIsOffset = z2;
                    zIsLocationCacheEnable = z3;
                    this.f4022q = zIsOffset;
                    this.f4021p = zIsNeedAddress;
                    this.f4024s = zIsLocationCacheEnable;
                    this.f4023r = geoLanguage;
                }
            } catch (Throwable unused2) {
            }
        } catch (Throwable unused3) {
            zIsNeedAddress = true;
        }
        try {
            this.f4025t = this.f4014i.isOnceLocationLatest();
            this.f4031z = this.f4014i.isSensorEnable();
            if (zIsOffset != this.f4022q || zIsNeedAddress != this.f4021p || zIsLocationCacheEnable != this.f4024s || geoLanguage != this.f4023r) {
                m4225s();
            }
        } catch (Throwable unused4) {
            z = zIsLocationCacheEnable;
            z2 = zIsOffset;
            boolean z32 = z;
            zIsOffset = z2;
            zIsLocationCacheEnable = z32;
        }
        this.f4022q = zIsOffset;
        this.f4021p = zIsNeedAddress;
        this.f4024s = zIsLocationCacheEnable;
        this.f4023r = geoLanguage;
    }

    /* JADX INFO: renamed from: d */
    public final void m4242d() {
        if (this.f4020o.length() > 0) {
            StringBuilder sb = this.f4020o;
            sb.delete(0, sb.length());
        }
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4227a(C1050a c1050a) throws Throwable {
        C1067k c1067k;
        C1058b c1058b;
        C1067k c1067k2;
        m4242d();
        c1050a.m4199e("conitue");
        if (this.f4006a == null) {
            c1050a.m4201f("#0101");
            this.f4020o.append("context is null#0101");
            return m4206a(1, this.f4020o.toString());
        }
        int i = this.f3998I + 1;
        this.f3998I = i;
        if (i == 1) {
            m4222p();
        }
        if (m4209a(this.f4016k) && C1087j.m4717a(this.f4015j)) {
            if (this.f4024s && C1078a.m4567a(this.f4015j.getTime())) {
                this.f4015j.setLocationType(2);
            }
            return this.f4015j;
        }
        C1058b c1058b2 = this.f4030y;
        if (c1058b2 != null) {
            if (this.f4031z) {
                c1058b2.m4339a();
            } else {
                c1058b2.m4340b();
            }
        }
        try {
            boolean z = this.f4014i.isOnceLocationLatest() || !this.f4014i.isOnceLocation();
            C1067k c1067k3 = this.f4008c;
            if (c1067k3 != null) {
                c1067k3.m4446b(z);
                this.f4012g = this.f4008c.m4450e();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "Aps", "getLocation getScanResultsParam");
        }
        try {
            C1061e c1061e = this.f4009d;
            if (c1061e != null) {
                c1061e.m4384a(false, m4223q());
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "Aps", "getLocation getCgiListParam");
        }
        String strM4212c = m4212c(c1050a);
        this.f4000L = strM4212c;
        if (TextUtils.isEmpty(strM4212c)) {
            return m4206a(this.f4029x, this.f4020o.toString());
        }
        this.f4026u = m4208a(this.f4026u);
        C1067k c1067k4 = this.f4008c;
        if (c1067k4 != null && c1067k4.m4460o()) {
            C1056a c1056aM4206a = m4206a(15, "networkLocation has been mocked!#1502");
            c1050a.m4201f("#1502");
            c1056aM4206a.setMock(true);
            c1056aM4206a.setTrustedLevel(4);
            return c1056aM4206a;
        }
        boolean zM4221o = m4221o();
        C1061e c1061e2 = this.f4009d;
        C1056a c1056aM4487a = null;
        C1056a c1056aM4487a2 = (c1061e2 == null || (c1067k2 = this.f4008c) == null) ? null : this.f4010e.m4487a(c1061e2, zM4221o, this.f4015j, c1067k2, this.f4026u, this.f4000L, this.f4006a, false);
        if (C1087j.m4717a(c1056aM4487a2)) {
            c1056aM4487a2.setTrustedLevel(2);
            m4214d(c1056aM4487a2);
        } else {
            c1056aM4487a2 = m4210b(true, c1050a);
            if (C1087j.m4717a(c1056aM4487a2)) {
                c1056aM4487a2.m4302e("new");
                this.f4010e.m4492a(this.f4026u.toString());
                C1061e c1061e3 = this.f4009d;
                if (c1061e3 != null) {
                    this.f4010e.m4491a(c1061e3.m4390e());
                }
                m4214d(c1056aM4487a2);
            } else {
                C1061e c1061e4 = this.f4009d;
                if (c1061e4 != null && (c1067k = this.f4008c) != null) {
                    c1056aM4487a = this.f4010e.m4487a(c1061e4, false, this.f4015j, c1067k, this.f4026u, this.f4000L, this.f4006a, true);
                }
                if (C1087j.m4717a(c1056aM4487a)) {
                    c1050a.m4201f("#0001");
                    c1056aM4487a.setTrustedLevel(2);
                    m4214d(c1056aM4487a);
                    c1056aM4487a2 = c1056aM4487a;
                }
            }
        }
        try {
            if (this.f4008c != null && c1056aM4487a2 != null) {
                long jM4430b = C1067k.m4430b();
                if (jM4430b <= 15) {
                    c1056aM4487a2.setTrustedLevel(1);
                } else if (jM4430b <= 120) {
                    c1056aM4487a2.setTrustedLevel(2);
                } else if (jM4430b <= 600) {
                    c1056aM4487a2.setTrustedLevel(3);
                } else {
                    c1056aM4487a2.setTrustedLevel(4);
                }
            }
        } catch (Throwable unused) {
        }
        this.f4010e.m4493a(this.f4000L, this.f4026u, c1056aM4487a2, this.f4006a, true);
        C1087j.m4717a(c1056aM4487a2);
        StringBuilder sb = this.f4026u;
        sb.delete(0, sb.length());
        if (c1056aM4487a2 != null) {
            if (this.f4031z && (c1058b = this.f4030y) != null) {
                c1056aM4487a2.setAltitude(c1058b.m4341c());
                c1056aM4487a2.setBearing(this.f4030y.m4342d());
                c1056aM4487a2.setSpeed((float) this.f4030y.m4343e());
            } else {
                c1056aM4487a2.setAltitude(0.0d);
                c1056aM4487a2.setBearing(0.0f);
                c1056aM4487a2.setSpeed(0.0f);
            }
        }
        m4214d(c1056aM4487a2);
        return this.f4015j;
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4228a(C1056a c1056a) {
        this.f3993B.m4286a(this.f4024s);
        return this.f3993B.m4284a(c1056a);
    }

    /* JADX INFO: renamed from: e */
    public final void m4243e() {
        this.f3994C = null;
        this.f4027v = false;
        this.f4028w = false;
        C1069a c1069a = this.f4010e;
        if (c1069a != null) {
            c1069a.m4494b(this.f4006a);
        }
        C1055a c1055a = this.f3993B;
        if (c1055a != null) {
            c1055a.m4285a();
        }
        if (this.f4011f != null) {
            this.f4011f = null;
        }
        C1063g c1063g = this.f4003O;
        if (c1063g != null) {
            c1063g.m4414a(this.f3995F);
        }
        m4218l();
        ArrayList<C0862ns> arrayList = this.f4012g;
        if (arrayList != null) {
            arrayList.clear();
        }
        C1058b c1058b = this.f4030y;
        if (c1058b != null) {
            c1058b.m4344f();
        }
        this.f4015j = null;
        this.f4006a = null;
        this.f4026u = null;
        this.f3997H = null;
    }

    /* JADX INFO: renamed from: l */
    private void m4218l() {
        a aVar;
        try {
            Context context = this.f4006a;
            if (context != null && (aVar = this.f4013h) != null) {
                context.unregisterReceiver(aVar);
            }
        } finally {
            try {
            } finally {
            }
        }
        C1061e c1061e = this.f4009d;
        if (c1061e != null) {
            c1061e.m4383a(this.f3995F);
        }
        C1067k c1067k = this.f4008c;
        if (c1067k != null) {
            c1067k.m4448c(this.f3995F);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4236a(boolean z) {
        C1061e c1061e = this.f4009d;
        if (c1061e != null) {
            c1061e.m4386b(z);
        }
    }

    /* JADX INFO: renamed from: m */
    private void m4219m() {
        try {
            if (this.f4013h == null) {
                this.f4013h = new a();
            }
            if (this.f3996G == null) {
                IntentFilter intentFilter = new IntentFilter();
                this.f3996G = intentFilter;
                intentFilter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
                this.f3996G.addAction("android.net.wifi.SCAN_RESULTS");
                this.f3996G.addAction("android.net.wifi.STATE_CHANGE");
            }
            this.f4006a.registerReceiver(this.f4013h, this.f3996G);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Aps", "initBroadcastListener");
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m4209a(long j) {
        if (!this.f4001M) {
            this.f4001M = true;
            return false;
        }
        if (C1087j.m4727b() - j < 800) {
            if ((C1087j.m4717a(this.f4015j) ? C1087j.m4706a() - this.f4015j.getTime() : 0L) <= 10000) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: c */
    private String m4212c(C1050a c1050a) {
        C1061e c1061e = this.f4009d;
        String string = "";
        if (c1061e == null || this.f4008c == null) {
            return "";
        }
        int iM4393h = c1061e.m4393h();
        C1060d c1060dM4390e = this.f4009d.m4390e();
        C1060d c1060dM4391f = this.f4009d.m4391f();
        ArrayList<C0862ns> arrayList = this.f4012g;
        boolean z = arrayList == null || arrayList.isEmpty();
        if (c1060dM4390e == null && c1060dM4391f == null && z) {
            if (this.f4007b == null) {
                this.f4007b = (ConnectivityManager) C1087j.m4707a(this.f4006a, "connectivity");
            }
            if (C1087j.m4736c() >= 31) {
                if (C1087j.m4713a(this.f4006a) && !this.f4008c.m4458m()) {
                    this.f4029x = 18;
                    this.f4020o.append("飞行模式下关闭了WIFI开关，请关闭飞行模式或者打开WIFI开关#1802");
                    C1085h.m4675a((String) null, 2132);
                    c1050a.m4201f("#1802");
                    return "";
                }
            } else if (C1087j.m4713a(this.f4006a) && !this.f4008c.m4457l()) {
                this.f4029x = 18;
                this.f4020o.append("飞行模式下关闭了WIFI开关，请关闭飞行模式或者打开WIFI开关#1801");
                C1085h.m4675a((String) null, 2132);
                c1050a.m4201f("#1801");
                return "";
            }
            if (C1087j.m4736c() >= 28) {
                if (this.f3997H == null) {
                    this.f3997H = (LocationManager) this.f4006a.getApplicationContext().getSystemService("location");
                }
                if (!((Boolean) C1083f.m4650a(this.f3997H, "isLocationEnabled", new Object[0])).booleanValue()) {
                    this.f4029x = 12;
                    this.f4020o.append("定位服务没有开启，请在设置中打开定位服务开关#1206");
                    c1050a.m4201f("#1206");
                    C1085h.m4675a((String) null, 2121);
                    return "";
                }
            }
            if (!C1087j.m4746e(this.f4006a)) {
                this.f4029x = 12;
                this.f4020o.append("定位权限被禁用,请授予应用定位权限#1201");
                c1050a.m4201f("#1201");
                C1085h.m4675a((String) null, 2121);
                return "";
            }
            if (C1087j.m4736c() >= 24 && C1087j.m4736c() < 28 && Settings.Secure.getInt(this.f4006a.getContentResolver(), "location_mode", 0) == 0) {
                this.f4029x = 12;
                c1050a.m4201f("#1206");
                this.f4020o.append("定位服务没有开启，请在设置中打开定位服务开关#1206");
                C1085h.m4675a((String) null, 2121);
                return "";
            }
            String strM4396k = this.f4009d.m4396k();
            String strM4449d = this.f4008c.m4449d();
            if (this.f4008c.m4445a(this.f4007b) && strM4449d != null) {
                this.f4029x = 12;
                c1050a.m4201f("#1202");
                this.f4020o.append("获取基站与获取WIFI的权限都被禁用，请在安全软件中打开应用的定位权限#1202");
                C1085h.m4675a((String) null, 2121);
                return "";
            }
            if (strM4396k != null) {
                this.f4029x = 12;
                if (!this.f4008c.m4457l()) {
                    c1050a.m4201f("#1204");
                    this.f4020o.append("WIFI开关关闭，并且获取基站权限被禁用，请在安全软件中打开应用的定位权限或者打开WIFI开关#1204");
                } else {
                    c1050a.m4201f("#1205");
                    this.f4020o.append("获取的WIFI列表为空，并且获取基站权限被禁用，请在安全软件中打开应用的定位权限#1205");
                }
                C1085h.m4675a((String) null, 2121);
                return "";
            }
            if (!this.f4008c.m4457l() && !this.f4009d.m4399n()) {
                this.f4029x = 19;
                c1050a.m4201f("#1901");
                this.f4020o.append("没有检查到SIM卡，并且WIFI开关关闭，请打开WIFI开关或者插入SIM卡#1901");
                C1085h.m4675a((String) null, 2133);
                return "";
            }
            if (!this.f4008c.m4457l()) {
                c1050a.m4201f("#1301");
                this.f4020o.append("获取到的基站为空，并且关闭了WIFI开关，请您打开WIFI开关再发起定位#1301");
            } else {
                c1050a.m4201f("#1302");
                if (this.f4008c.m4447c() != null) {
                    this.f4020o.append("获取到的基站和WIFI信息均为空，请检查是否授予APP定位权限");
                    if (!C1087j.m4748f(this.f4006a)) {
                        this.f4020o.append("或后台运行没有后台定位权限");
                    }
                    this.f4020o.append("#1302");
                } else {
                    this.f4020o.append("获取到的基站和WIFI信息均为空，请移动到有WIFI的区域，若确定当前区域有WIFI，请检查是否授予APP定位权限");
                    if (!C1087j.m4748f(this.f4006a)) {
                        this.f4020o.append("或后台运行没有后台定位权限");
                    }
                    this.f4020o.append("#1302");
                }
            }
            this.f4029x = 13;
            C1085h.m4675a((String) null, 2131);
            return "";
        }
        boolean zM4429a = C1067k.m4429a(this.f4008c.m4459n());
        if (iM4393h == 0) {
            boolean z2 = !this.f4012g.isEmpty() || zM4429a;
            boolean z3 = c1060dM4391f != null;
            if (!z3) {
                if (zM4429a && this.f4012g.isEmpty()) {
                    this.f4029x = 2;
                    c1050a.m4201f("#0201");
                    this.f4020o.append("当前基站为伪基站，并且WIFI权限被禁用，请在安全软件中打开应用的定位权限#0201");
                    C1085h.m4675a((String) null, 2021);
                    return "";
                }
                if (this.f4012g.size() == 1) {
                    this.f4029x = 2;
                    if (!zM4429a) {
                        c1050a.m4201f("#0202");
                        this.f4020o.append("当前基站为伪基站，并且搜到的WIFI数量不足，请移动到WIFI比较丰富的区域#0202");
                        C1085h.m4675a((String) null, GLMapStaticValue.MAP_PARAMETERNAME_CLEAR_INDOORBUILDING_LAST);
                        return "";
                    }
                    if (this.f4012g.get(0).f2620h) {
                        c1050a.m4201f("#0202");
                        this.f4020o.append("当前基站为伪基站，并且搜到的WIFI数量不足，请移动到WIFI比较丰富的区域#0202");
                        C1085h.m4675a((String) null, 2021);
                        return "";
                    }
                }
            }
            String str = String.format(Locale.US, "#%s#", "network");
            if (z3) {
                StringBuilder sb = new StringBuilder();
                sb.append(c1060dM4391f.m4349b());
                String str2 = (!this.f4012g.isEmpty() || zM4429a) ? "cgiwifi" : "cgi";
                sb.append("network#");
                sb.append(str2);
                string = sb.toString();
            } else if (z2) {
                string = str + "wifi";
            } else {
                this.f4029x = 2;
                if (!this.f4008c.m4457l()) {
                    c1050a.m4201f("#0203");
                    this.f4020o.append("当前基站为伪基站,并且关闭了WIFI开关，请在设置中打开WIFI开关#0203");
                } else {
                    c1050a.m4201f("#0204");
                    this.f4020o.append("当前基站为伪基站,并且没有搜索到WIFI，请移动到WIFI比较丰富的区域#0204");
                }
                C1085h.m4675a((String) null, GLMapStaticValue.MAP_PARAMETERNAME_CLEAR_INDOORBUILDING_LAST);
            }
        } else if (iM4393h != 1) {
            if (iM4393h != 2) {
                this.f4029x = 11;
                C1085h.m4675a((String) null, 2111);
                c1050a.m4201f("#1101");
                this.f4020o.append("get cgi failure#1101");
            } else if (c1060dM4390e != null) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append(c1060dM4390e.f4118a);
                sb2.append("#");
                sb2.append(c1060dM4390e.f4119b);
                sb2.append("#");
                sb2.append(c1060dM4390e.f4125h);
                sb2.append("#");
                sb2.append(c1060dM4390e.f4126i);
                sb2.append("#");
                sb2.append(c1060dM4390e.f4127j);
                sb2.append("#network#");
                sb2.append((!this.f4012g.isEmpty() || zM4429a) ? "cgiwifi" : "cgi");
                string = sb2.toString();
            }
        } else if (c1060dM4390e != null) {
            StringBuilder sb3 = new StringBuilder();
            sb3.append(c1060dM4390e.f4118a);
            sb3.append("#");
            sb3.append(c1060dM4390e.f4119b);
            sb3.append("#");
            sb3.append(c1060dM4390e.f4120c);
            sb3.append("#");
            sb3.append(c1060dM4390e.f4121d);
            sb3.append("#network#");
            sb3.append((!this.f4012g.isEmpty() || zM4429a) ? "cgiwifi" : "cgi");
            string = sb3.toString();
        }
        if (TextUtils.isEmpty(string)) {
            return string;
        }
        if (!string.startsWith("#")) {
            string = "#" + string;
        }
        return C1087j.m4745e() + string;
    }

    /* JADX INFO: renamed from: a */
    private StringBuilder m4208a(StringBuilder sb) {
        if (sb == null) {
            sb = new StringBuilder(FontStyle.WEIGHT_BOLD);
        } else {
            sb.delete(0, sb.length());
        }
        C1061e c1061e = this.f4009d;
        if (c1061e != null && this.f4008c != null) {
            sb.append(c1061e.m4398m());
            sb.append(this.f4008c.m4461p());
        }
        return sb;
    }

    /* JADX INFO: renamed from: n */
    private byte[] m4220n() throws Throwable {
        if (this.f4017l == null) {
            this.f4017l = new C1077f();
        }
        if (this.f4014i == null) {
            this.f4014i = new AMapLocationClientOption();
        }
        if (this.f4009d != null && this.f4008c != null) {
            this.f4017l.m4560a(this.f4006a, this.f4014i.isNeedAddress(), this.f4014i.isOffset(), this.f4009d, this.f4008c, this.f4007b, this.f3994C, this.f4003O);
        }
        return this.f4017l.m4561a();
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.b$a */
    /* JADX INFO: compiled from: Aps.java */
    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if (context == null || intent == null) {
                return;
            }
            try {
                String action = intent.getAction();
                if (TextUtils.isEmpty(action)) {
                    return;
                }
                if (action.equals("android.net.wifi.SCAN_RESULTS")) {
                    if (C1051b.this.f4008c != null) {
                        C1051b.this.f4008c.m4455j();
                    }
                    try {
                        if (intent.getExtras() == null || !intent.getExtras().getBoolean("resultsUpdated", true) || C1051b.this.f4008c == null) {
                            return;
                        }
                        C1051b.this.f4008c.m4454i();
                        return;
                    } catch (Throwable unused) {
                        return;
                    }
                }
                if (action.equals("android.net.wifi.WIFI_STATE_CHANGED")) {
                    if (C1051b.this.f4008c != null) {
                        C1051b.this.f4008c.m4456k();
                    }
                } else {
                    if (!action.equals("android.net.wifi.STATE_CHANGE") || C1051b.this.f4008c == null) {
                        return;
                    }
                    C1051b.this.f4008c.m4453h();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "Aps", "onReceive");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private C1056a m4207a(C1056a c1056a, C0793ld c0793ld, C1050a c1050a) {
        if (c0793ld != null) {
            try {
                if (c0793ld.f2185a != null && c0793ld.f2185a.length != 0) {
                    C1076e c1076e = new C1076e();
                    String str = new String(c0793ld.f2185a, "UTF-8");
                    if (str.contains("\"status\":\"0\"")) {
                        C1056a c1056aM4553a = c1076e.m4553a(str, this.f4006a, c0793ld, c1050a);
                        c1056aM4553a.m4308h(this.f4026u.toString());
                        return c1056aM4553a;
                    }
                    if (!str.contains("</body></html>")) {
                        return null;
                    }
                    c1056a.setErrorCode(5);
                    C1067k c1067k = this.f4008c;
                    if (c1067k != null && c1067k.m4445a(this.f4007b)) {
                        c1050a.m4201f("#0501");
                        this.f4020o.append("您连接的是一个需要登录的网络，请确认已经登入网络#0501");
                        C1085h.m4675a((String) null, 2051);
                    } else {
                        c1050a.m4201f("#0502");
                        this.f4020o.append("请求可能被劫持了#0502");
                        C1085h.m4675a((String) null, 2052);
                    }
                    c1056a.setLocationDetail(this.f4020o.toString());
                    return c1056a;
                }
            } catch (Throwable th) {
                c1056a.setErrorCode(4);
                C1079b.m4607a(th, "Aps", "checkResponseEntity");
                c1050a.m4201f("#0403");
                this.f4020o.append("check response exception ex is" + th.getMessage() + "#0403");
                c1056a.setLocationDetail(this.f4020o.toString());
                return c1056a;
            }
        }
        c1056a.setErrorCode(4);
        this.f4020o.append("网络异常,请求异常#0403");
        c1050a.m4201f("#0403");
        c1056a.m4308h(this.f4026u.toString());
        c1056a.setLocationDetail(this.f4020o.toString());
        if (c0793ld != null) {
            C1085h.m4675a(c0793ld.f2188d, 2041);
        }
        return c1056a;
    }

    /* JADX INFO: renamed from: c */
    private static void m4213c(C1056a c1056a) {
        if (c1056a.getErrorCode() == 0 && c1056a.getLocationType() == 0) {
            if ("-5".equals(c1056a.m4299d()) || "1".equals(c1056a.m4299d()) || ExifInterface.GPS_MEASUREMENT_2D.equals(c1056a.m4299d()) || "14".equals(c1056a.m4299d()) || "24".equals(c1056a.m4299d()) || "-1".equals(c1056a.m4299d())) {
                c1056a.setLocationType(5);
            } else {
                c1056a.setLocationType(6);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private C1056a m4210b(boolean z, C1050a c1050a) {
        String str;
        try {
            if (TextUtils.isEmpty(this.f4004P)) {
                this.f4004P = C0729iu.m2666b(C0720il.m2507a(this.f4006a) + "," + C0720il.m2524f(this.f4006a));
            }
            StringBuilder sb = this.f4020o;
            sb.append("#id:");
            sb.append(this.f4004P);
        } catch (Throwable unused) {
        }
        C1056a c1056a = new C1056a("");
        try {
            byte[] bArrM4220n = m4220n();
            long jM4727b = C1087j.m4727b();
            this.f4016k = jM4727b;
            c1050a.m4187a(jM4727b);
            try {
                C1079b.m4617c(this.f4006a);
                C1075d c1075dM4533a = this.f4019n.m4533a(this.f4006a, bArrM4220n, C1079b.m4603a(), C1079b.m4613b(), z);
                c1075dM4533a.getURL();
                String ipv6url = c1075dM4533a.getIPV6URL();
                C0717ii.m2424a(this.f4006a);
                boolean z2 = !TextUtils.isEmpty(ipv6url) && ipv6url.contains("dualstack");
                int i = C1072a.f4239a;
                if (C0717ii.m2439a() && C0717ii.m2454c() && z2) {
                    i = C1072a.f4240b;
                }
                String strM4523a = C0717ii.m2450b() ? null : C1072a.m4510a(this.f4006a).m4523a(c1075dM4533a, i);
                c1050a.m4188a(i == C1072a.f4240b ? "v6" : "v4");
                C0793ld c0793ldM4532a = this.f4019n.m4532a(c1075dM4533a);
                long jM4727b2 = C1087j.m4727b();
                if (!TextUtils.isEmpty(strM4523a)) {
                    if (!c0793ldM4532a.f2190f) {
                        C1072a.m4510a(this.f4006a).m4525a(true, i);
                    } else {
                        C1072a.m4510a(this.f4006a).m4525a(false, i);
                        C1072a.m4510a(this.f4006a).m4524a(i);
                    }
                }
                if (c0793ldM4532a != null && !TextUtils.isEmpty(strM4523a)) {
                    if (!c0793ldM4532a.f2190f) {
                        c1050a.m4191b(strM4523a);
                        c1050a.m4194c("SUCCESS");
                    } else {
                        c1050a.m4191b(strM4523a);
                        c1050a.m4194c("FAIL");
                        c1050a.m4197d("SUCCESS");
                    }
                } else {
                    c1050a.m4197d("SUCCESS");
                }
                C1052c c1052c = this.f4005R;
                if (c1052c != null) {
                    c1052c.m4266d();
                }
                c1050a.m4190b(jM4727b2);
                if (c0793ldM4532a != null) {
                    if (!TextUtils.isEmpty(c0793ldM4532a.f2187c)) {
                        this.f4020o.append("#csid:" + c0793ldM4532a.f2187c);
                    }
                    str = c0793ldM4532a.f2188d;
                    c1056a.m4308h(this.f4026u.toString());
                } else {
                    str = "";
                }
                C1056a c1056aM4207a = m4207a(c1056a, c0793ldM4532a, c1050a);
                if (c1056aM4207a != null) {
                    return c1056aM4207a;
                }
                byte[] bArrM4469b = C1068a.m4469b(c0793ldM4532a.f2185a);
                if (bArrM4469b == null) {
                    c1056a.setErrorCode(5);
                    c1050a.m4201f("#0503");
                    this.f4020o.append("解密数据失败#0503");
                    c1056a.setLocationDetail(this.f4020o.toString());
                    C1085h.m4675a(str, 2053);
                    return c1056a;
                }
                C1056a c1056aM4551a = this.f4011f.m4551a(c1056a, bArrM4469b, c1050a);
                if (!C1087j.m4717a(c1056aM4551a)) {
                    String strM4294b = c1056aM4551a.m4294b();
                    this.f3999J = strM4294b;
                    if (!TextUtils.isEmpty(strM4294b)) {
                        C1085h.m4675a(str, 2062);
                    } else {
                        C1085h.m4675a(str, 2061);
                    }
                    c1056aM4551a.setErrorCode(6);
                    c1050a.m4201f("#0601");
                    StringBuilder sb2 = this.f4020o;
                    StringBuilder sb3 = new StringBuilder("location faile retype:");
                    sb3.append(c1056aM4551a.m4299d());
                    sb3.append(" rdesc:");
                    sb3.append(TextUtils.isEmpty(this.f3999J) ? "" : this.f3999J);
                    sb3.append("#0601");
                    sb2.append(sb3.toString());
                    c1056aM4551a.m4308h(this.f4026u.toString());
                    c1056aM4551a.setLocationDetail(this.f4020o.toString());
                    return c1056aM4551a;
                }
                m4213c(c1056aM4551a);
                c1056aM4551a.setOffset(this.f4022q);
                c1056aM4551a.m4293a(this.f4021p);
                c1056aM4551a.m4304f(String.valueOf(this.f4023r));
                c1056aM4551a.m4302e("new");
                c1056aM4551a.setLocationDetail(this.f4020o.toString());
                this.f3994C = c1056aM4551a.m4289a();
                return c1056aM4551a;
            } catch (Throwable th) {
                C1087j.m4727b();
                c1050a.m4197d("FAIL");
                C1072a.m4510a(this.f4006a).m4525a(false, C1072a.f4239a);
                C1079b.m4607a(th, "Aps", "getApsLoc req");
                C1085h.m4678a("/mobile/binary", th);
                if (!C1087j.m4742d(this.f4006a)) {
                    c1050a.m4201f("#0401");
                    this.f4020o.append("网络异常，未连接到网络，请连接网络#0401");
                } else if (th instanceof C0715ig) {
                    C0715ig c0715ig = th;
                    if (c0715ig.m2392a().contains("网络异常状态码")) {
                        c1050a.m4201f("#0404");
                        StringBuilder sb4 = this.f4020o;
                        sb4.append("网络异常，状态码错误#0404");
                        sb4.append(c0715ig.m2400f());
                    } else if (c0715ig.m2400f() == 23 || Math.abs((C1087j.m4727b() - this.f4016k) - this.f4014i.getHttpTimeOut()) < 500) {
                        c1050a.m4201f("#0402");
                        this.f4020o.append("网络异常，连接超时#0402");
                    } else {
                        c1050a.m4201f("#0403," + th.getMessage());
                        this.f4020o.append("网络异常,请求异常#0403");
                    }
                } else {
                    c1050a.m4201f("#0403," + th.getMessage());
                    this.f4020o.append("网络异常,请求异常#0403");
                }
                C1056a c1056aM4206a = m4206a(4, this.f4020o.toString());
                c1056aM4206a.m4308h(this.f4026u.toString());
                return c1056aM4206a;
            }
        } catch (Throwable th2) {
            c1050a.m4201f("#0301");
            this.f4020o.append("get parames error:" + th2.getMessage() + "#0301");
            C1085h.m4675a((String) null, 2031);
            C1056a c1056aM4206a2 = m4206a(3, this.f4020o.toString());
            c1056aM4206a2.m4308h(this.f4026u.toString());
            return c1056aM4206a2;
        }
    }

    /* JADX INFO: renamed from: o */
    private boolean m4221o() {
        return this.f4016k == 0 || C1087j.m4727b() - this.f4016k > 20000;
    }

    /* JADX INFO: renamed from: b */
    private void m4211b(Context context) {
        try {
            if (context.checkCallingOrSelfPermission(C0729iu.m2670c("EYW5kcm9pZC5wZXJtaXNzaW9uLldSSVRFX1NFQ1VSRV9TRVRUSU5HUw==")) == 0) {
                this.f4018m = true;
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: p */
    private void m4222p() {
        C1067k c1067k = this.f4008c;
        if (c1067k == null) {
            return;
        }
        c1067k.m4443a(this.f4018m);
    }

    /* JADX INFO: renamed from: f */
    public final void m4244f() {
        C1052c c1052c = this.f4005R;
        if (c1052c != null) {
            c1052c.m4266d();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4239b(C1050a c1050a) {
        try {
            if (this.f4027v) {
                return;
            }
            m4224r();
            if (this.f4025t) {
                m4219m();
            }
            C1067k c1067k = this.f4008c;
            if (c1067k != null) {
                c1067k.m4446b(this.f4025t);
                this.f4012g = this.f4008c.m4450e();
            }
            C1061e c1061e = this.f4009d;
            if (c1061e != null) {
                c1061e.m4384a(true, m4223q());
            }
            String strM4212c = m4212c(c1050a);
            this.f4000L = strM4212c;
            if (!TextUtils.isEmpty(strM4212c)) {
                this.f4026u = m4208a(this.f4026u);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "Aps", "initFirstLocateParam");
        }
        this.f4027v = true;
    }

    /* JADX INFO: renamed from: q */
    private boolean m4223q() {
        C1067k c1067k = this.f4008c;
        if (c1067k != null) {
            this.f4012g = c1067k.m4450e();
        }
        ArrayList<C0862ns> arrayList = this.f4012g;
        return arrayList == null || arrayList.size() <= 0;
    }

    /* JADX INFO: renamed from: r */
    private void m4224r() {
        if (this.f4000L != null) {
            this.f4000L = null;
        }
        StringBuilder sb = this.f4026u;
        if (sb != null) {
            sb.delete(0, sb.length());
        }
    }

    /* JADX INFO: renamed from: b */
    public final C1056a m4237b(boolean z) {
        C1067k c1067k = this.f4008c;
        if (c1067k != null && c1067k.m4460o()) {
            return m4206a(15, "networkLocation has been mocked!#1502");
        }
        if (TextUtils.isEmpty(this.f4000L)) {
            return m4206a(this.f4029x, this.f4020o.toString());
        }
        C1056a c1056aM4486a = this.f4010e.m4486a(this.f4006a, this.f4000L, this.f4026u, true, z);
        if (C1087j.m4717a(c1056aM4486a)) {
            m4214d(c1056aM4486a);
        }
        return c1056aM4486a;
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4229a(boolean z, C1050a c1050a) {
        if (z) {
            c1050a.m4199e("statics");
        } else {
            c1050a.m4199e("first");
        }
        if (this.f4006a == null) {
            c1050a.m4201f("#0101");
            this.f4020o.append("context is null#0101");
            C1085h.m4675a((String) null, GLMapStaticValue.MAP_PARAMETERNAME_SATELLITE);
            return m4206a(1, this.f4020o.toString());
        }
        C1067k c1067k = this.f4008c;
        if (c1067k != null && c1067k.m4460o()) {
            c1050a.m4201f("#1502");
            return m4206a(15, "networkLocation has been mocked!#1502");
        }
        m4238b();
        if (TextUtils.isEmpty(this.f4000L)) {
            return m4206a(this.f4029x, this.f4020o.toString());
        }
        C1056a c1056aM4210b = m4210b(z, c1050a);
        if (C1087j.m4717a(c1056aM4210b) && !f3992Q) {
            this.f4010e.m4492a(this.f4026u.toString());
            C1061e c1061e = this.f4009d;
            if (c1061e != null) {
                this.f4010e.m4491a(c1061e.m4390e());
            }
            m4214d(c1056aM4210b);
        }
        f3992Q = true;
        return c1056aM4210b;
    }

    /* JADX INFO: renamed from: b */
    public final void m4240b(C1056a c1056a) {
        if (C1087j.m4717a(c1056a)) {
            this.f4010e.m4493a(this.f4000L, this.f4026u, c1056a, this.f4006a, true);
        }
    }

    /* JADX INFO: renamed from: g */
    public final void m4245g() {
        C1067k c1067k;
        try {
            if (this.f4006a == null) {
                return;
            }
            if (this.f4005R == null) {
                this.f4005R = new C1052c(this.f4006a);
            }
            C1061e c1061e = this.f4009d;
            if (c1061e == null || (c1067k = this.f4008c) == null) {
                return;
            }
            this.f4005R.m4263a(c1061e, c1067k, this.f4002N);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "as", "stc");
        }
    }

    /* JADX INFO: renamed from: h */
    public final void m4246h() {
        C1052c c1052c = this.f4005R;
        if (c1052c != null) {
            c1052c.m4261a();
        }
    }

    /* JADX INFO: renamed from: s */
    private void m4225s() {
        try {
            C1069a c1069a = this.f4010e;
            if (c1069a != null) {
                c1069a.m4488a();
            }
            m4214d(null);
            this.f4001M = false;
            C1055a c1055a = this.f3993B;
            if (c1055a != null) {
                c1055a.m4285a();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "Aps", "cleanCache");
        }
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4226a(double d, double d2) {
        try {
            String strM4534a = this.f4019n.m4534a(this.f4006a, d, d2);
            if (!strM4534a.contains("\"status\":\"1\"")) {
                return null;
            }
            C1056a c1056aM4552a = this.f4011f.m4552a(strM4534a);
            c1056aM4552a.setLatitude(d);
            c1056aM4552a.setLongitude(d2);
            return c1056aM4552a;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4233a(AMapLocation aMapLocation) {
        if (aMapLocation != null && aMapLocation.getErrorCode() == 0) {
            C1062f c1062f = new C1062f();
            c1062f.f4164a = aMapLocation.getLocationType();
            c1062f.f4167d = aMapLocation.getTime();
            c1062f.f4168e = (int) aMapLocation.getAccuracy();
            c1062f.f4165b = aMapLocation.getLatitude();
            c1062f.f4166c = aMapLocation.getLongitude();
            if (aMapLocation.getLocationType() == 1) {
                this.f4003O.m4413a(c1062f);
            }
            if (aMapLocation.getLocationType() == 12) {
                this.f4003O.m4415b(c1062f);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4235a(C1056a c1056a, int i) {
        if (c1056a != null && c1056a.getErrorCode() == 0) {
            C1062f c1062f = new C1062f();
            c1062f.f4167d = c1056a.getTime();
            c1062f.f4168e = (int) c1056a.getAccuracy();
            c1062f.f4165b = c1056a.getLatitude();
            c1062f.f4166c = c1056a.getLongitude();
            c1062f.f4164a = i;
            c1062f.f4170g = Integer.parseInt(c1056a.m4299d());
            c1062f.f4171h = c1056a.m4312l();
            this.f4003O.m4416c(c1062f);
        }
    }

    /* JADX INFO: renamed from: a */
    private static C1056a m4206a(int i, String str) {
        C1056a c1056a = new C1056a("");
        c1056a.setErrorCode(i);
        c1056a.setLocationDetail(str);
        if (i == 15) {
            C1085h.m4675a((String) null, 2151);
        }
        return c1056a;
    }
}
