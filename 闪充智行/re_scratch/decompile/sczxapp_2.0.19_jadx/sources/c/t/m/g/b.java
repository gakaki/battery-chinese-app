package c.t.m.g;

import android.content.Context;
import android.location.Location;
import android.net.wifi.ScanResult;
import android.os.HandlerThread;
import android.os.Looper;
import android.text.TextUtils;
import android.util.LruCache;
import android.util.Pair;
import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.ui.component.WXComponent;
import io.dcloud.WebAppActivity;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b {
    public static volatile b o;
    public Context b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g f77c;
    public HandlerThread d;
    public volatile Location e;
    public volatile Location f;
    public volatile List<d> g;
    public volatile d h;
    public volatile List<ScanResult> i;
    public LruCache<String, Pair<Double, Double>> j;
    public byte[] a = new byte[0];
    public long k = 180000;
    public long l = 0;
    public long m = 0;
    public long n = 0;

    public b(Context context) {
        StringBuilder sb;
        Context applicationContext = context == null ? null : context.getApplicationContext();
        this.b = applicationContext;
        if (applicationContext == null) {
            throw new IllegalArgumentException("context cannot be null!");
        }
        x3.a(context);
        this.j = new LruCache<>(100);
        String string = "";
        try {
            try {
                if (!l.f136c && !l.d) {
                    string = k4.b(this.b, "data").getAbsolutePath();
                }
            } catch (Throwable unused) {
                if (TextUtils.isEmpty("")) {
                    sb = new StringBuilder();
                    sb.append(this.b.getFilesDir().getAbsolutePath());
                    sb.append("/data/");
                }
            }
            if (TextUtils.isEmpty(string)) {
                sb = new StringBuilder();
                sb.append(this.b.getFilesDir().getAbsolutePath());
                sb.append("/data/");
                string = sb.toString();
            }
            if (!TextUtils.isEmpty(string)) {
                this.f77c = new g(this.b, string);
                e();
            }
            o = this;
        } catch (Throwable unused2) {
            this.f77c = null;
        }
    }

    public static b a() {
        return o;
    }

    public static String b() {
        return "1.7.6_220414";
    }

    public boolean c() {
        g gVar = this.f77c;
        if (gVar == null) {
            return false;
        }
        return gVar.b();
    }

    public final void d() {
        this.e = null;
        this.f = null;
        this.g = null;
        this.h = null;
        this.i = null;
        this.l = 0L;
        this.m = 0L;
        this.n = 0L;
        this.j.evictAll();
    }

    public final void e() {
        for (Map.Entry<String, String> entry : l.a().entrySet()) {
            a(entry.getKey(), entry.getValue());
        }
    }

    public void f() {
        synchronized (this.a) {
            g gVar = this.f77c;
            if (gVar != null && gVar.b()) {
                this.f77c.c();
            }
            if (this.d != null) {
                l4.a("th_loc_extra", 300L);
                this.d = null;
            }
            d();
            u4.a("TxCoreDC", "shutdown");
        }
    }

    public final void g() {
        if (!b5.b(this.f77c, this.e) || b5.a((Collection) this.g)) {
            return;
        }
        if (l.h && p.a(this.b) == 3) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.l < this.k) {
            this.n = jCurrentTimeMillis;
            this.f = a(this.f, this.e);
            this.f77c.a(this.e, (List<ScanResult>) null, this.g);
        }
    }

    public void a(Looper looper) {
        synchronized (this.a) {
            u4.a("TxCoreDC", "startup");
            d();
            if (this.f77c != null) {
                if (looper == null) {
                    HandlerThread handlerThreadC = l4.c("th_loc_extra");
                    this.d = handlerThreadC;
                    looper = handlerThreadC.getLooper();
                }
                this.f77c.a(looper);
            }
        }
    }

    public void a(c cVar) {
        synchronized (this.a) {
            l.l = cVar;
            if (u4.a()) {
                u4.a("TxCoreDC", "appInfo:" + cVar.f() + "," + cVar.b() + "_" + cVar.c() + "," + cVar.d() + "," + cVar.e());
            }
        }
    }

    @Deprecated
    public void a(Location location) {
        a(0, location);
    }

    public void a(int i, Location location) {
        synchronized (this.a) {
            if (c()) {
                if (location != null && "gps".equals(location.getProvider())) {
                    if (l.k || !location.isFromMockProvider()) {
                        u4.a("TxCoreDC", "setGpsLocation");
                        g gVar = this.f77c;
                        if (gVar != null) {
                            gVar.a(i, location);
                        }
                        if (!z4.a(location.getAltitude(), 0.0d) || !z4.a(location.getSpeed(), 0.0d)) {
                            this.e = a(this.e, location);
                            if (this.f == null || (this.e != null && this.e.distanceTo(this.f) >= 50.0f && System.currentTimeMillis() - this.n >= WebAppActivity.SPLASH_SECOND)) {
                                g();
                            }
                        }
                    }
                }
            }
        }
    }

    public void a(long j, int i, double d, double d2, double d3) {
        synchronized (this.a) {
            if (c()) {
                if (u4.a()) {
                    u4.a("TxCoreDC", "setNetLoc");
                }
                g gVar = this.f77c;
                if (gVar != null) {
                    gVar.a(j, i, d, d2, d3);
                }
            }
        }
    }

    public void a(List<ScanResult> list) {
        synchronized (this.a) {
            if (c()) {
                try {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    boolean zA = p.a(this.i, list);
                    if (u4.a()) {
                        u4.a("TxCoreDC", "setWifiResults, same pre:" + zA);
                    }
                    if (zA && jCurrentTimeMillis - this.m > 30000) {
                        return;
                    }
                    g gVar = this.f77c;
                    if (gVar != null) {
                        gVar.a(list);
                    }
                    if (this.f77c != null && this.e != null && !b5.a((Collection) list)) {
                        if (list.size() == 1) {
                            if ("123456789abc".equals(list.get(0).BSSID.toLowerCase())) {
                                return;
                            }
                        } else if (list.size() > 1 && p.a(list)) {
                            return;
                        }
                        if (l.h && jCurrentTimeMillis - this.m < WebAppActivity.SPLASH_SECOND) {
                            return;
                        }
                        if (!zA) {
                            this.m = jCurrentTimeMillis;
                            this.i = list;
                        }
                        this.f77c.a(this.e, list, jCurrentTimeMillis - this.l < this.k ? this.g : null);
                    }
                } catch (Throwable unused) {
                }
            }
        }
    }

    public void a(d dVar, List<d> list) {
        synchronized (this.a) {
            if (c()) {
                ArrayList arrayList = new ArrayList();
                for (d dVar2 : list) {
                    if (k.a(dVar2.f, dVar2.a, dVar2.b, dVar2.f92c, dVar2.e)) {
                        if (a(dVar2.f92c + "_" + dVar2.e, this.e)) {
                            arrayList.add(dVar2);
                        }
                    }
                }
                this.g = arrayList;
                this.l = System.currentTimeMillis();
                if (dVar != null && !dVar.equals(this.h)) {
                    this.h = dVar;
                    g();
                }
            }
        }
    }

    public void a(String str, String str2) {
        synchronized (this.a) {
            if (this.f77c == null || b5.a(str2)) {
                return;
            }
            try {
                if (u4.a()) {
                    u4.a("TxCoreDC", "setSetting(" + str + "," + str2 + Operators.BRACKET_END_STR);
                }
                if ("D_CH_ID".equals(str)) {
                    m.a(str2);
                } else if ("D_FC_SRC".equals(str)) {
                    m.b(str2);
                } else if ("D_POS_COLL".equals(str)) {
                    l.e = Boolean.parseBoolean(str2.toLowerCase());
                } else if ("D_WRITE_MAC".equals(str)) {
                    l.f = Boolean.parseBoolean(str2.toLowerCase());
                } else if ("D_UP_NET".equals(str)) {
                    if (WXComponent.PROP_FS_MATCH_PARENT.equals(str2.toLowerCase())) {
                        l.h = true;
                    } else if (WXComponent.PROP_FS_WRAP_CONTENT.equals(str2.toLowerCase())) {
                        l.h = false;
                        l.j = false;
                    } else if ("w_m1".equals(str2.toLowerCase())) {
                        l.h = false;
                        l.j = true;
                    } else if ("allways".equals(str2.toLowerCase())) {
                        l.i = true;
                    }
                } else if ("D_EXTRA_SET_SN".equals(str)) {
                    o.a = b5.a(str2) ? "" : str2;
                } else if ("D_SDK_VER".equals(str)) {
                    l.a = b5.a(str2) ? "1.0.0" : str2;
                } else if ("D_SETING_OAID".equals(str)) {
                    l.b = b5.a(str2) ? "" : str2;
                } else {
                    this.f77c.a(str, str2);
                }
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("TxCoreDC", "set setting data[" + str + "," + str2 + "] error.", th);
                }
            }
        }
    }

    public void a(int i, long j, Object obj) {
        synchronized (this.a) {
            try {
                this.f77c.a(i, j, obj);
            } finally {
            }
        }
    }

    public final Location a(Location location, Location location2) {
        if (location == null) {
            location = new Location("gps");
        }
        if (location2 != null) {
            location.set(location2);
        }
        return location;
    }

    public final boolean a(String str, Location location) {
        if (!b5.a(str) && location != null && location.getLatitude() != 0.0d && location.getLongitude() != 0.0d) {
            Pair<Double, Double> pair = this.j.get(str);
            if (pair == null) {
                this.j.put(str, Pair.create(Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude())));
                return true;
            }
            if (t4.a(location.getLatitude(), location.getLongitude(), ((Double) pair.first).doubleValue(), ((Double) pair.second).doubleValue()) < 6000.0d) {
                return true;
            }
        }
        return false;
    }
}
