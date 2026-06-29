package io.dcloud.p093js.geolocation.system;

import android.content.Context;
import android.location.Location;
import android.location.LocationManager;
import android.util.Log;
import com.amap.api.services.geocoder.GeocodeSearch;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: renamed from: io.dcloud.js.geolocation.system.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2564a {

    /* JADX INFO: renamed from: a */
    public static int f6832a = 2;

    /* JADX INFO: renamed from: b */
    public static int f6833b = 0;

    /* JADX INFO: renamed from: c */
    public static int f6834c = 1;

    /* JADX INFO: renamed from: d */
    public static int f6835d = 0;

    /* JADX INFO: renamed from: e */
    public static int f6836e = 1;

    /* JADX INFO: renamed from: f */
    public static int f6837f = 2;

    /* JADX INFO: renamed from: h */
    private Timer f6839h;

    /* JADX INFO: renamed from: i */
    private b f6840i;

    /* JADX INFO: renamed from: j */
    private TimerTask f6841j;

    /* JADX INFO: renamed from: k */
    String f6842k;

    /* JADX INFO: renamed from: n */
    String f6845n;

    /* JADX INFO: renamed from: o */
    IWebview f6846o;

    /* JADX INFO: renamed from: p */
    private Context f6847p;

    /* JADX INFO: renamed from: q */
    LocationManager f6848q;

    /* JADX INFO: renamed from: g */
    public int f6838g = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: r */
    String f6849r = null;

    /* JADX INFO: renamed from: s */
    String f6850s = null;

    /* JADX INFO: renamed from: t */
    IWebview f6851t = null;

    /* JADX INFO: renamed from: u */
    int f6852u = 0;

    /* JADX INFO: renamed from: l */
    C2565b f6843l = null;

    /* JADX INFO: renamed from: m */
    C2566c f6844m = null;

    /* JADX INFO: renamed from: io.dcloud.js.geolocation.system.a$a */
    class a extends TimerTask {
        a() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            C2564a c2564a = C2564a.this;
            if (c2564a.f6846o == null || c2564a.f6845n == null || PdrUtil.isEmpty(c2564a.f6849r)) {
                return;
            }
            C2564a c2564a2 = C2564a.this;
            Deprecated_JSUtil.excCallbackSuccess(c2564a2.f6846o, c2564a2.f6845n, c2564a2.f6849r, true, true);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.geolocation.system.a$b */
    class b extends TimerTask {
        b() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            C2564a c2564a = C2564a.this;
            if (c2564a.f6843l == null && c2564a.f6844m == null) {
                return;
            }
            c2564a.m7189a(C2564a.f6832a, "get location fail.", C2564a.f6837f);
        }
    }

    C2564a(Context context, String str) {
        this.f6842k = str;
        this.f6847p = context;
        this.f6848q = (LocationManager) context.getSystemService("location");
        if (this.f6839h == null) {
            this.f6839h = new Timer();
        }
    }

    /* JADX INFO: renamed from: a */
    public void m7188a() {
        m7193c(f6837f);
    }

    /* JADX INFO: renamed from: c */
    void m7193c(int i) {
        m7185a(-1);
        if (this.f6852u <= 0) {
            if (i == f6835d) {
                C2565b c2565b = this.f6843l;
                if (c2565b != null) {
                    c2565b.m7197b();
                    this.f6843l = null;
                }
            } else if (i == f6836e) {
                C2566c c2566c = this.f6844m;
                if (c2566c != null) {
                    c2566c.m7198a();
                    this.f6844m = null;
                }
            } else {
                C2565b c2565b2 = this.f6843l;
                if (c2565b2 != null) {
                    c2565b2.m7197b();
                    this.f6843l = null;
                }
                C2566c c2566c2 = this.f6844m;
                if (c2566c2 != null) {
                    c2566c2.m7198a();
                    this.f6844m = null;
                }
            }
            if (this.f6839h != null) {
                b bVar = this.f6840i;
                if (bVar != null) {
                    bVar.cancel();
                    this.f6840i = null;
                }
                TimerTask timerTask = this.f6841j;
                if (timerTask != null) {
                    timerTask.cancel();
                    this.f6841j = null;
                }
            }
            this.f6849r = null;
            this.f6852u = 0;
        }
        Logger.m5244d("GeoListener", "mUseCount=" + this.f6852u);
    }

    /* JADX INFO: renamed from: a */
    private String m7184a(Location location, String str) {
        return StringUtil.format("{latitude:%f,longitude:%f,altitude:%f,accuracy:%f,heading:%f,velocity:%f,altitudeAccuracy:%d,timestamp:new Date('%s'),coordsType:'%s'}", Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Float.valueOf(location.getSpeed()), 0, Long.valueOf(location.getTime()), str);
    }

    /* JADX INFO: renamed from: b */
    boolean m7192b(IWebview iWebview, int i, String str, int i2) {
        this.f6846o = iWebview;
        this.f6845n = str;
        this.f6838g = i2;
        return m7186a(i, f6834c);
    }

    /* JADX INFO: renamed from: b */
    private void m7187b(int i) {
        if (this.f6839h != null) {
            b bVar = this.f6840i;
            if (bVar != null) {
                bVar.cancel();
            }
            b bVar2 = new b();
            this.f6840i = bVar2;
            this.f6839h.schedule(bVar2, i);
        }
    }

    /* JADX INFO: renamed from: a */
    void m7190a(Location location, int i) {
        String str;
        IWebview iWebview;
        Log.i("geoListener", "successType==" + i);
        String strM7184a = m7184a(location, "wgs84");
        String str2 = this.f6850s;
        if (str2 != null && (iWebview = this.f6851t) != null) {
            Deprecated_JSUtil.excCallbackSuccess(iWebview, str2, strM7184a, true, false);
            m7193c(f6837f);
            this.f6850s = null;
            this.f6851t = null;
        }
        IWebview iWebview2 = this.f6846o;
        if (iWebview2 == null || (str = this.f6845n) == null) {
            return;
        }
        if (this.f6849r == null) {
            Deprecated_JSUtil.excCallbackSuccess(iWebview2, str, strM7184a, true, true);
        }
        this.f6849r = strM7184a;
    }

    /* JADX INFO: renamed from: a */
    void m7189a(int i, String str, int i2) {
        String str2;
        IWebview iWebview;
        Log.i("geoListener", "failType==" + i2);
        m7193c(i2);
        String str3 = this.f6850s;
        if (str3 != null && (iWebview = this.f6851t) != null && this.f6843l == null && this.f6844m == null) {
            Deprecated_JSUtil.excCallbackError(iWebview, str3, DOMException.toJSON(i, str), true);
        }
        IWebview iWebview2 = this.f6846o;
        if (iWebview2 == null || (str2 = this.f6845n) == null || this.f6843l != null || this.f6844m != null) {
            return;
        }
        this.f6849r = null;
        Deprecated_JSUtil.excCallbackError(iWebview2, str2, DOMException.toJSON(i, str), true);
    }

    /* JADX INFO: renamed from: a */
    void m7191a(IWebview iWebview, int i, String str, int i2) {
        this.f6851t = iWebview;
        this.f6850s = str;
        this.f6838g = i2;
        m7186a(i, f6833b);
    }

    /* JADX INFO: renamed from: a */
    private void m7185a(int i) {
        this.f6852u += i;
        Logger.m5244d("GeoListener", "mUseCount=" + this.f6852u);
    }

    /* JADX INFO: renamed from: a */
    private boolean m7186a(int i, int i2) {
        b bVar;
        if (this.f6852u == 0) {
            if (this.f6843l == null && this.f6848q.isProviderEnabled(GeocodeSearch.GPS)) {
                this.f6843l = new C2565b(this.f6847p, this);
            }
            if (this.f6844m == null && this.f6848q.isProviderEnabled("network")) {
                this.f6844m = new C2566c(this.f6847p, this);
            }
            C2565b c2565b = this.f6843l;
            if (c2565b != null) {
                c2565b.m7195a(i);
            }
            C2566c c2566c = this.f6844m;
            if (c2566c != null) {
                c2566c.m7199a(i);
            }
            if (i2 == f6833b) {
                m7187b(this.f6838g);
            }
        }
        if (i2 == f6834c) {
            if (this.f6839h != null && (bVar = this.f6840i) != null) {
                bVar.cancel();
            }
            a aVar = new a();
            this.f6841j = aVar;
            long j = i;
            this.f6839h.schedule(aVar, j, j);
        }
        m7185a(1);
        if (this.f6844m != null || this.f6843l != null) {
            return true;
        }
        m7189a(f6832a, "get location fail.", f6837f);
        return false;
    }
}
