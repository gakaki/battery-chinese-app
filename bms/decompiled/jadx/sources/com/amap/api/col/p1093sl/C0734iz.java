package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.iz */
/* JADX INFO: compiled from: AAIDManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0734iz {

    /* JADX INFO: renamed from: a */
    private static C0734iz f1734a = null;

    /* JADX INFO: renamed from: b */
    private static boolean f1735b = false;

    /* JADX INFO: renamed from: c */
    private static boolean f1736c = false;

    /* JADX INFO: renamed from: d */
    private Context f1737d;

    private C0734iz(Context context) {
        this.f1737d = context;
    }

    /* JADX INFO: renamed from: a */
    public static C0734iz m2724a(Context context) {
        if (f1734a == null) {
            synchronized (C0734iz.class) {
                if (f1734a == null) {
                    f1734a = new C0734iz(context);
                }
            }
        }
        return f1734a;
    }

    /* JADX INFO: renamed from: a */
    public final String m2729a() {
        String strM2688c = "";
        try {
            if (C0731iw.f1723d) {
                strM2688c = C0730iv.m2688c(this.f1737d);
                long jM2690d = C0730iv.m2690d(this.f1737d);
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                if (TextUtils.isEmpty(strM2688c)) {
                    C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.iz.1
                        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                        public final void runTask() {
                            C0734iz.this.m2726b();
                        }
                    });
                } else if (jElapsedRealtime - jM2690d > C0731iw.f1721b) {
                    C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.iz.2
                        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                        public final void runTask() {
                            C0734iz.this.m2728c();
                        }
                    });
                }
            }
        } catch (Throwable unused) {
        }
        return strM2688c;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m2726b() {
        try {
            if (f1735b) {
                f1735b = false;
                return;
            }
            f1735b = true;
            C0732ix c0732ix = new C0732ix(this.f1737d);
            new C0784kv();
            C0793ld c0793ldM3057a = C0784kv.m3057a(c0732ix);
            if (c0793ldM3057a != null) {
                JSONObject jSONObject = new JSONObject(C0729iu.m2657a(C0733iy.m2714a(c0793ldM3057a.f2185a, C0729iu.m2670c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes())));
                if (jSONObject.optBoolean("suc")) {
                    C0730iv.m2695f(this.f1737d, c0732ix.f1724a);
                    C0730iv.m2697g(this.f1737d, c0732ix.f1725b);
                    C0730iv.m2699h(this.f1737d, c0732ix.f1726c);
                    C0730iv.m2701i(this.f1737d, c0732ix.f1727d);
                    C0730iv.m2703j(this.f1737d, c0732ix.f1728e);
                    C0730iv.m2705k(this.f1737d, c0732ix.f1729f);
                    C0730iv.m2707l(this.f1737d, c0732ix.f1730g);
                    C0730iv.m2687b(this.f1737d, c0732ix.f1732i);
                    C0730iv.m2709m(this.f1737d, c0732ix.f1731h);
                    C0730iv.m2684a(this.f1737d, SystemClock.elapsedRealtime());
                    String strOptString = jSONObject.optString("aaid", "");
                    String strOptString2 = jSONObject.optString("resetToken", "");
                    String strOptString3 = jSONObject.optString("uabc", "");
                    if (!TextUtils.isEmpty(strOptString)) {
                        C0730iv.m2689c(this.f1737d, strOptString);
                    }
                    if (!TextUtils.isEmpty(strOptString2)) {
                        C0730iv.m2693e(this.f1737d, strOptString2);
                    }
                    if (!TextUtils.isEmpty(strOptString3)) {
                        C0730iv.m2691d(this.f1737d, strOptString3);
                    }
                }
            }
            f1735b = false;
        } catch (Throwable unused) {
            f1735b = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m2728c() {
        try {
            if (f1736c) {
                f1736c = false;
                return;
            }
            f1736c = true;
            C0736ja c0736ja = new C0736ja(this.f1737d);
            new C0784kv();
            C0793ld c0793ldM3057a = C0784kv.m3057a(c0736ja);
            if (c0793ldM3057a != null) {
                JSONObject jSONObject = new JSONObject(C0729iu.m2657a(C0733iy.m2714a(c0793ldM3057a.f2185a, C0729iu.m2670c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes())));
                if (jSONObject.optBoolean("suc")) {
                    C0730iv.m2695f(this.f1737d, c0736ja.f1749a);
                    C0730iv.m2697g(this.f1737d, c0736ja.f1750b);
                    C0730iv.m2699h(this.f1737d, c0736ja.f1751c);
                    C0730iv.m2701i(this.f1737d, c0736ja.f1752d);
                    C0730iv.m2703j(this.f1737d, c0736ja.f1753e);
                    C0730iv.m2705k(this.f1737d, c0736ja.f1754f);
                    C0730iv.m2707l(this.f1737d, c0736ja.f1755g);
                    C0730iv.m2687b(this.f1737d, c0736ja.f1757i);
                    C0730iv.m2709m(this.f1737d, c0736ja.f1756h);
                    C0730iv.m2684a(this.f1737d, SystemClock.elapsedRealtime());
                    String strOptString = jSONObject.optString("aaid", "");
                    String strOptString2 = jSONObject.optString("resetToken", "");
                    String strOptString3 = jSONObject.optString("uabc", "");
                    if (!TextUtils.isEmpty(strOptString)) {
                        C0730iv.m2689c(this.f1737d, strOptString);
                    }
                    if (!TextUtils.isEmpty(strOptString2)) {
                        C0730iv.m2693e(this.f1737d, strOptString2);
                    }
                    if (!TextUtils.isEmpty(strOptString3)) {
                        C0730iv.m2691d(this.f1737d, strOptString3);
                    }
                }
            }
            f1736c = false;
        } catch (Throwable unused) {
            f1736c = false;
        }
    }
}
