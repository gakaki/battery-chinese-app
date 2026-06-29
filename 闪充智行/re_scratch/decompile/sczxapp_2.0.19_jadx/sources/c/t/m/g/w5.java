package c.t.m.g;

import android.os.Build;
import android.text.TextUtils;
import c.t.m.g.p6;
import io.dcloud.WebAppActivity;
import java.util.HashMap;
import net.lingala.zip4j.crypto.PBKDF2.BinTools;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class w5 {
    public int a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f203c;
    public String d;
    public String e;
    public String f;
    public String g;
    public String h;
    public String i;
    public long j;
    public p6.d l;
    public String q;
    public String k = "";
    public volatile long m = 0;
    public volatile long n = 0;
    public volatile long o = 0;
    public volatile long p = 0;

    static {
        String str = Build.BRAND;
    }

    public void a(int i) {
        this.a = i;
    }

    public void a(boolean z) {
    }

    public void b(int i) {
    }

    public void b(String str) {
        this.b = str;
    }

    public void b(boolean z) {
    }

    public String c() {
        return this.i;
    }

    public void c(String str) {
    }

    public void c(boolean z) {
    }

    public String d() {
        return BinTools.hex;
    }

    public void d(String str) {
        this.e = str;
    }

    public String e() {
        return this.b;
    }

    public String f() {
        HashMap map = new HashMap();
        map.put("imei", "");
        map.put("imsi", "");
        map.put("qq", p());
        map.put("mac", "");
        map.put("qimei", c6.a);
        map.put("q16", c6.b);
        map.put("q36", c6.f90c);
        map.put("idfa", com.alipay.sdk.m.y.j.b + n());
        map.put("idfv", TextUtils.isEmpty(n()) ? b() : "");
        map.put("simOp", s());
        map.put("networkOp", m());
        map.put("sid", r());
        map.put("lid", g5.k());
        return new JSONObject(map).toString();
    }

    public void f(String str) {
    }

    public void g(String str) {
        this.f = str;
    }

    public void h(String str) {
        this.f203c = str;
    }

    public void i(String str) {
        this.g = str;
    }

    public void j(String str) {
        this.d = str;
    }

    public String k() {
        return this.k;
    }

    public void k(String str) {
    }

    public void l(String str) {
        this.h = str;
    }

    public String m() {
        return this.f;
    }

    public String n() {
        return b1.b();
    }

    public int o() {
        return this.a;
    }

    public String p() {
        return (TextUtils.isEmpty(this.f203c) || BinTools.hex.equals(this.f203c)) ? "" : this.f203c;
    }

    public p6.d q() {
        p6.d dVar = this.l;
        return dVar == null ? p6.d.Stop : dVar;
    }

    public String r() {
        return k8.a("LocationSDK", "location_device_id", "");
    }

    public String s() {
        return this.g;
    }

    public String t() {
        return i8.a(this.d);
    }

    public long u() {
        return this.m;
    }

    public String v() {
        return this.h;
    }

    public long w() {
        return this.j;
    }

    public static String g() {
        String strB = b1.b();
        return strB.isEmpty() ? "" : h4.a(strB);
    }

    public void a(p6.d dVar) {
        this.l = dVar;
    }

    public String b() {
        return g5.b();
    }

    public void c(long j) {
        this.p = j;
    }

    public void d(long j) {
        this.m = j;
    }

    public void e(String str) {
        this.k = str;
    }

    public long h() {
        return this.o;
    }

    public long i() {
        return this.n;
    }

    public String j() {
        return i8.a(this.e);
    }

    public long l() {
        return this.p;
    }

    public void a(String str) {
        this.i = str;
    }

    public void b(long j) {
        this.n = j;
    }

    public void a(long j) {
        this.o = j;
    }

    public void a(long j, boolean z, boolean z2) {
        this.j = Math.max(r0.b().d("min_wifi_scan_interval"), j);
        if (z) {
            this.j = WebAppActivity.SPLASH_SECOND;
        } else if (z2) {
            this.j = 8000L;
        }
        if (f8.d()) {
            f8.c("WifiInterval", "setInterval:" + this.j + ",indoor:" + z + ",noLimit:" + z2);
        }
    }

    public String a() {
        if (TextUtils.isEmpty(this.q)) {
            StringBuilder sb = new StringBuilder();
            if (TextUtils.isEmpty(c6.a)) {
                sb.append(b1.b());
            } else {
                sb.append(c6.a);
                sb.append("_");
                sb.append(b1.b());
            }
            this.q = n8.a(sb.toString());
        } else if (f8.d()) {
            f8.b("AppStatus", "getAccessToken token is null");
        }
        return this.q;
    }
}
