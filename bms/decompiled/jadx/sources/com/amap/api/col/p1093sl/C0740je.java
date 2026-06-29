package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0760jy;
import io.dcloud.common.adapter.util.Logger;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.je */
/* JADX INFO: compiled from: AMapLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0740je {

    /* JADX INFO: renamed from: a */
    private Context f1771a;

    /* JADX INFO: renamed from: b */
    private C0728it f1772b;

    /* JADX INFO: renamed from: c */
    private boolean f1773c = true;

    /* JADX INFO: renamed from: d */
    private boolean f1774d = false;

    /* JADX INFO: renamed from: e */
    private boolean f1775e = true;

    /* JADX INFO: renamed from: f */
    private boolean f1776f = false;

    /* JADX INFO: renamed from: g */
    private List<String> f1777g = new ArrayList();

    /* JADX INFO: renamed from: h */
    private C0742jg f1778h = new C0742jg((byte) 0);

    /* JADX INFO: renamed from: i */
    private C0742jg f1779i = new C0742jg();

    /* JADX INFO: renamed from: j */
    private C0760jy.a f1780j = new C0760jy.a() { // from class: com.amap.api.col.3sl.je.1
        @Override // com.amap.api.col.p1093sl.C0760jy.a
        /* JADX INFO: renamed from: a */
        public final void mo2782a(int i) {
            if (i > 0 && C0740je.m2756a(C0740je.this) != null) {
                ((C0741jf) C0740je.this.m2765c().f2204f).m2784a(i);
                C0740je.m2760a(C0740je.this, "error", String.valueOf(((C0741jf) C0740je.this.m2765c().f2204f).m2786b()));
                C0740je.m2756a(C0740je.this).postDelayed(new Runnable() { // from class: com.amap.api.col.3sl.je.1.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        C0740je.this.m2768c(false);
                    }
                }, 660000L);
            }
        }
    };

    /* JADX INFO: renamed from: k */
    private C0760jy.a f1781k = new C0760jy.a() { // from class: com.amap.api.col.3sl.je.2
        @Override // com.amap.api.col.p1093sl.C0760jy.a
        /* JADX INFO: renamed from: a */
        public final void mo2782a(int i) {
            if (i <= 0) {
                return;
            }
            ((C0741jf) C0740je.this.m2772e().f2204f).m2784a(i);
            C0740je.m2760a(C0740je.this, "info", String.valueOf(((C0741jf) C0740je.this.m2772e().f2204f).m2786b()));
            if (C0740je.m2756a(C0740je.this) == null) {
                return;
            }
            C0740je.m2756a(C0740je.this).postDelayed(new Runnable() { // from class: com.amap.api.col.3sl.je.2.1
                @Override // java.lang.Runnable
                public final void run() {
                    C0740je.this.m2771d(false);
                }
            }, 660000L);
        }
    };

    /* JADX INFO: renamed from: l */
    private Handler f1782l = null;

    /* JADX INFO: renamed from: m */
    private C0796lg f1783m = null;

    /* JADX INFO: renamed from: n */
    private C0796lg f1784n = null;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.je$a */
    /* JADX INFO: compiled from: AMapLogManager.java */
    static class a {

        /* JADX INFO: renamed from: a */
        public static Map<String, C0740je> f1789a = new HashMap();
    }

    /* JADX INFO: renamed from: b */
    private boolean m2764b() {
        return this.f1771a != null;
    }

    /* JADX INFO: renamed from: a */
    public static C0740je m2757a(C0728it c0728it) {
        if (c0728it == null || TextUtils.isEmpty(c0728it.m2633a())) {
            return null;
        }
        if (a.f1789a.get(c0728it.m2633a()) == null) {
            a.f1789a.put(c0728it.m2633a(), new C0740je(c0728it));
        }
        return a.f1789a.get(c0728it.m2633a());
    }

    private C0740je(C0728it c0728it) {
        this.f1772b = c0728it;
    }

    /* JADX INFO: renamed from: a */
    public final void m2778a(Context context) {
        this.f1771a = context.getApplicationContext();
    }

    /* JADX INFO: renamed from: a */
    public final void m2781a(boolean z, boolean z2, boolean z3, boolean z4, List<String> list) {
        this.f1773c = z;
        this.f1774d = z2;
        this.f1775e = z3;
        this.f1776f = z4;
        this.f1777g = list;
        m2769d();
        m2774f();
    }

    /* JADX INFO: renamed from: a */
    public final void m2780a(boolean z) {
        if (m2764b()) {
            m2763b(z);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2779a(C0739jd c0739jd) {
        if (m2764b() && this.f1773c && C0739jd.m2748a(c0739jd) && c0739jd != null) {
            List<String> list = this.f1777g;
            if (list != null && list.size() != 0) {
                for (int i = 0; i < this.f1777g.size(); i++) {
                    if (!TextUtils.isEmpty(this.f1777g.get(i)) && c0739jd.m2753b().contains(this.f1777g.get(i))) {
                        return;
                    }
                }
            }
            if (this.f1775e || c0739jd.m2752a() != C0739jd.f1765a) {
                C0742jg c0742jgM2761b = m2761b(c0739jd.m2752a());
                if (c0742jgM2761b.m2790a(c0739jd.m2753b())) {
                    String strM2747a = C0739jd.m2747a(c0742jgM2761b.m2788a());
                    if (this.f1771a == null || TextUtils.isEmpty(strM2747a) || "[]".equals(strM2747a)) {
                        return;
                    }
                    C0760jy.m2906a(this.f1771a, this.f1772b, c0739jd.m2754c(), m2766c(c0739jd.m2752a()), strM2747a);
                    m2763b(false);
                    c0742jgM2761b.m2791b();
                }
                c0742jgM2761b.m2789a(c0739jd);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2777a() {
        if (m2764b()) {
            m2759a(C0739jd.f1766b);
            m2759a(C0739jd.f1765a);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2759a(int i) {
        Context context;
        C0742jg c0742jgM2761b = m2761b(i);
        String strM2747a = C0739jd.m2747a(c0742jgM2761b.m2788a());
        if (TextUtils.isEmpty(strM2747a) || "[]".equals(strM2747a) || (context = this.f1771a) == null) {
            return;
        }
        C0760jy.m2906a(context, this.f1772b, C0739jd.m2746a(i), m2766c(i), strM2747a);
        c0742jgM2761b.m2791b();
    }

    /* JADX INFO: renamed from: b */
    private C0742jg m2761b(int i) {
        return i == C0739jd.f1766b ? this.f1779i : this.f1778h;
    }

    /* JADX INFO: renamed from: b */
    private void m2763b(boolean z) {
        m2768c(z);
        m2771d(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m2768c(boolean z) {
        C0796lg c0796lgM2766c = m2766c(C0739jd.f1766b);
        if (z) {
            ((C0741jf) c0796lgM2766c.f2204f).m2785a(z);
        }
        Context context = this.f1771a;
        if (context == null) {
            return;
        }
        C0760jy.m2907a(context, c0796lgM2766c, this.f1780j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public void m2771d(boolean z) {
        C0796lg c0796lgM2766c = m2766c(C0739jd.f1765a);
        if (z) {
            ((C0741jf) c0796lgM2766c.f2204f).m2785a(z);
        }
        Context context = this.f1771a;
        if (context == null) {
            return;
        }
        C0760jy.m2907a(context, c0796lgM2766c, this.f1781k);
    }

    /* JADX INFO: renamed from: c */
    private C0796lg m2766c(int i) {
        if (i == C0739jd.f1766b) {
            if (this.f1784n == null) {
                this.f1784n = m2765c();
            }
            return this.f1784n;
        }
        if (this.f1783m == null) {
            this.f1783m = m2772e();
        }
        return this.f1783m;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public C0796lg m2765c() {
        C0796lg c0796lg = this.f1784n;
        if (c0796lg != null) {
            return c0796lg;
        }
        m2769d();
        return this.f1784n;
    }

    /* JADX INFO: renamed from: d */
    private C0796lg m2769d() {
        if (this.f1771a == null) {
            return null;
        }
        C0796lg c0796lg = new C0796lg();
        this.f1784n = c0796lg;
        c0796lg.f2199a = m2776h();
        this.f1784n.f2200b = 512000000L;
        this.f1784n.f2202d = 12500;
        this.f1784n.f2201c = "1";
        this.f1784n.f2206h = -1;
        this.f1784n.f2207i = "elkey";
        long jM2755a = m2755a("error");
        this.f1784n.f2204f = new C0741jf(true, new C0818mb(this.f1771a, this.f1774d), jM2755a, 10000000);
        this.f1784n.f2205g = null;
        return this.f1784n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public C0796lg m2772e() {
        C0796lg c0796lg = this.f1783m;
        if (c0796lg != null) {
            return c0796lg;
        }
        m2774f();
        return this.f1783m;
    }

    /* JADX INFO: renamed from: a */
    private long m2755a(String str) {
        try {
            String str2 = new SimpleDateFormat(Logger.TIMESTAMP_YYYY_MM_DD).format(new Date());
            return Long.parseLong(C0743jh.m2792a(this.f1772b).m2797a(this.f1771a, "", "", str2 + str));
        } catch (Throwable unused) {
            return 0L;
        }
    }

    /* JADX INFO: renamed from: f */
    private C0796lg m2774f() {
        if (this.f1771a == null) {
            return null;
        }
        C0796lg c0796lg = new C0796lg();
        this.f1783m = c0796lg;
        c0796lg.f2199a = m2775g();
        this.f1783m.f2200b = 512000000L;
        this.f1783m.f2202d = 12500;
        this.f1783m.f2201c = "1";
        this.f1783m.f2206h = -1;
        this.f1783m.f2207i = "inlkey";
        long jM2755a = m2755a("info");
        this.f1783m.f2204f = new C0741jf(this.f1776f, new C0818mb(this.f1771a, this.f1774d), jM2755a, 30000000);
        this.f1783m.f2205g = null;
        return this.f1783m;
    }

    /* JADX INFO: renamed from: g */
    private String m2775g() {
        Context context = this.f1771a;
        if (context == null) {
            return null;
        }
        return m2758a(context, "CAF9B6B99962BF5C2264824231D7A40C", this.f1772b);
    }

    /* JADX INFO: renamed from: h */
    private String m2776h() {
        Context context = this.f1771a;
        if (context == null) {
            return null;
        }
        return m2758a(context, "CB5E100E5A9A3E7F6D1FD97512215282", this.f1772b);
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0019  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static String m2758a(Context context, String str, C0728it c0728it) {
        String strM2591b;
        if (context == null) {
            return null;
        }
        if (c0728it != null) {
            try {
                strM2591b = !TextUtils.isEmpty(c0728it.m2633a()) ? C0724ip.m2591b(c0728it.m2633a()) : "a";
            } catch (Throwable unused) {
                return null;
            }
        }
        return context.getFilesDir().getAbsolutePath() + File.separator + "EBDEC84EF205FEA2DF0719DEB822869E" + File.separator + str + File.separator + strM2591b;
    }

    /* JADX INFO: renamed from: a */
    static /* synthetic */ Handler m2756a(C0740je c0740je) {
        Context context = c0740je.f1771a;
        if (context == null || context == null) {
            return null;
        }
        if (c0740je.f1782l == null) {
            c0740je.f1782l = new Handler(c0740je.f1771a.getMainLooper());
        }
        return c0740je.f1782l;
    }

    /* JADX INFO: renamed from: a */
    static /* synthetic */ void m2760a(C0740je c0740je, String str, String str2) {
        try {
            String str3 = new SimpleDateFormat(Logger.TIMESTAMP_YYYY_MM_DD).format(new Date());
            C0743jh.m2792a(c0740je.f1772b).m2798a(c0740je.f1771a, "", "", str3 + str, str2);
        } catch (Throwable unused) {
        }
    }
}
