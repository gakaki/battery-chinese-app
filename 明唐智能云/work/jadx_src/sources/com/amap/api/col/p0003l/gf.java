package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.amap.api.col.p0003l.gz;
import com.huawei.hms.framework.common.ExceptionCode;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: AMapLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class gf {
    private Context a;
    private fu b;
    private boolean c = true;
    private boolean d = false;
    private boolean e = true;
    private boolean f = false;
    private List<String> g = new ArrayList();
    private gh h = new gh((byte) 0);
    private gh i = new gh();
    private gz.a j = new gz.a() { // from class: com.amap.api.col.3l.gf.1
        @Override // com.amap.api.col.3l.gz.a
        public final void a(int i) {
            if (i > 0 && gf.a(gf.this) != null) {
                ((gg) gf.this.c().f).a(i);
                gf.a(gf.this, "error", String.valueOf(((gg) gf.this.c().f).b()));
                gf.a(gf.this).postDelayed(new Runnable() { // from class: com.amap.api.col.3l.gf.1.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        gf.this.c(false);
                    }
                }, 660000L);
            }
        }
    };
    private gz.a k = new gz.a() { // from class: com.amap.api.col.3l.gf.2
        @Override // com.amap.api.col.3l.gz.a
        public final void a(int i) {
            if (i <= 0) {
                return;
            }
            ((gg) gf.this.e().f).a(i);
            gf.a(gf.this, "info", String.valueOf(((gg) gf.this.e().f).b()));
            if (gf.a(gf.this) == null) {
                return;
            }
            gf.a(gf.this).postDelayed(new Runnable() { // from class: com.amap.api.col.3l.gf.2.1
                @Override // java.lang.Runnable
                public final void run() {
                    gf.this.d(false);
                }
            }, 660000L);
        }
    };
    private Handler l = null;
    private ig m = null;
    private ig n = null;

    /* JADX INFO: compiled from: AMapLogManager.java */
    static class a {
        public static Map<String, gf> a = new HashMap();
    }

    public static gf a(fu fuVar) {
        if (fuVar == null || TextUtils.isEmpty(fuVar.a())) {
            return null;
        }
        if (a.a.get(fuVar.a()) == null) {
            a.a.put(fuVar.a(), new gf(fuVar));
        }
        return a.a.get(fuVar.a());
    }

    private gf(fu fuVar) {
        this.b = fuVar;
    }

    public final void a(Context context) {
        this.a = context.getApplicationContext();
    }

    public final void a(boolean z, boolean z2, boolean z3, boolean z4, List<String> list) {
        this.c = z;
        this.d = z2;
        this.e = z3;
        this.f = z4;
        this.g = list;
        d();
        f();
    }

    public final void a(boolean z) {
        if (b()) {
            b(z);
        }
    }

    public final void a(ge geVar) {
        if (b() && this.c && ge.a(geVar)) {
            boolean z = true;
            if (geVar != null) {
                List<String> list = this.g;
                if (list == null || list.size() == 0) {
                    z = false;
                } else {
                    for (int i = 0; i < this.g.size(); i++) {
                        if (!TextUtils.isEmpty(this.g.get(i)) && geVar.b().contains(this.g.get(i))) {
                            break;
                        }
                    }
                    z = false;
                }
            }
            if (z) {
                return;
            }
            if (this.e || geVar.a() != ge.a) {
                gh ghVarB = b(geVar.a());
                if (ghVarB.a(geVar.b())) {
                    String strA = ge.a(ghVarB.a());
                    if (this.a == null || TextUtils.isEmpty(strA) || "[]".equals(strA)) {
                        return;
                    }
                    gz.a(this.a, this.b, geVar.c(), c(geVar.a()), strA);
                    b(false);
                    ghVarB.b();
                }
                ghVarB.a(geVar);
            }
        }
    }

    public final void a() {
        if (b()) {
            a(ge.b);
            a(ge.a);
        }
    }

    private void a(int i) {
        Context context;
        gh ghVarB = b(i);
        String strA = ge.a(ghVarB.a());
        if (TextUtils.isEmpty(strA) || "[]".equals(strA) || (context = this.a) == null) {
            return;
        }
        gz.a(context, this.b, ge.a(i), c(i), strA);
        ghVarB.b();
    }

    private boolean b() {
        return this.a != null;
    }

    private gh b(int i) {
        if (i == ge.b) {
            return this.i;
        }
        return this.h;
    }

    private void b(boolean z) {
        c(z);
        d(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(boolean z) {
        ig igVarC = c(ge.b);
        if (z) {
            ((gg) igVarC.f).a(z);
        }
        Context context = this.a;
        if (context == null) {
            return;
        }
        gz.a(context, igVarC, this.j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(boolean z) {
        ig igVarC = c(ge.a);
        if (z) {
            ((gg) igVarC.f).a(z);
        }
        Context context = this.a;
        if (context == null) {
            return;
        }
        gz.a(context, igVarC, this.k);
    }

    private ig c(int i) {
        if (i == ge.b) {
            if (this.n == null) {
                this.n = c();
            }
            return this.n;
        }
        if (this.m == null) {
            this.m = e();
        }
        return this.m;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ig c() {
        ig igVar = this.n;
        if (igVar != null) {
            return igVar;
        }
        d();
        return this.n;
    }

    private ig d() {
        if (this.a == null) {
            return null;
        }
        ig igVar = new ig();
        this.n = igVar;
        igVar.a = h();
        this.n.b = 512000000L;
        this.n.d = 12500;
        this.n.c = "1";
        this.n.h = -1;
        this.n.i = "elkey";
        long jA = a("error");
        this.n.f = new gg(true, new jb(this.a, this.d), jA, ExceptionCode.CRASH_EXCEPTION);
        this.n.g = null;
        return this.n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ig e() {
        ig igVar = this.m;
        if (igVar != null) {
            return igVar;
        }
        f();
        return this.m;
    }

    private long a(String str) {
        try {
            String str2 = new SimpleDateFormat("yyyyMMdd").format(new Date());
            return Long.parseLong(gi.a(this.b).a(this.a, "", "", str2 + str));
        } catch (Throwable unused) {
            return 0L;
        }
    }

    private ig f() {
        if (this.a == null) {
            return null;
        }
        ig igVar = new ig();
        this.m = igVar;
        igVar.a = g();
        this.m.b = 512000000L;
        this.m.d = 12500;
        this.m.c = "1";
        this.m.h = -1;
        this.m.i = "inlkey";
        long jA = a("info");
        this.m.f = new gg(this.f, new jb(this.a, this.d), jA, 30000000);
        this.m.g = null;
        return this.m;
    }

    private String g() {
        Context context = this.a;
        if (context == null) {
            return null;
        }
        return a(context, "CAF9B6B99962BF5C2264824231D7A40C", this.b);
    }

    private String h() {
        Context context = this.a;
        if (context == null) {
            return null;
        }
        return a(context, "CB5E100E5A9A3E7F6D1FD97512215282", this.b);
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0019  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String a(android.content.Context r2, java.lang.String r3, com.amap.api.col.p0003l.fu r4) {
        /*
            r0 = 0
            if (r2 != 0) goto L4
            return r0
        L4:
            if (r4 == 0) goto L19
            java.lang.String r1 = r4.a()     // Catch: java.lang.Throwable -> L4a
            boolean r1 = android.text.TextUtils.isEmpty(r1)     // Catch: java.lang.Throwable -> L4a
            if (r1 != 0) goto L19
            java.lang.String r4 = r4.a()     // Catch: java.lang.Throwable -> L4a
            java.lang.String r4 = com.amap.api.col.p0003l.fq.b(r4)     // Catch: java.lang.Throwable -> L4a
            goto L1b
        L19:
            java.lang.String r4 = "a"
        L1b:
            java.lang.StringBuilder r1 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L4a
            r1.<init>()     // Catch: java.lang.Throwable -> L4a
            java.io.File r2 = r2.getFilesDir()     // Catch: java.lang.Throwable -> L4a
            java.lang.String r2 = r2.getAbsolutePath()     // Catch: java.lang.Throwable -> L4a
            r1.append(r2)     // Catch: java.lang.Throwable -> L4a
            java.lang.String r2 = java.io.File.separator     // Catch: java.lang.Throwable -> L4a
            r1.append(r2)     // Catch: java.lang.Throwable -> L4a
            java.lang.String r2 = "EBDEC84EF205FEA2DF0719DEB822869E"
            r1.append(r2)     // Catch: java.lang.Throwable -> L4a
            java.lang.String r2 = java.io.File.separator     // Catch: java.lang.Throwable -> L4a
            r1.append(r2)     // Catch: java.lang.Throwable -> L4a
            r1.append(r3)     // Catch: java.lang.Throwable -> L4a
            java.lang.String r2 = java.io.File.separator     // Catch: java.lang.Throwable -> L4a
            r1.append(r2)     // Catch: java.lang.Throwable -> L4a
            r1.append(r4)     // Catch: java.lang.Throwable -> L4a
            java.lang.String r2 = r1.toString()     // Catch: java.lang.Throwable -> L4a
            return r2
        L4a:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.gf.a(android.content.Context, java.lang.String, com.amap.api.col.3l.fu):java.lang.String");
    }

    static /* synthetic */ Handler a(gf gfVar) {
        Context context = gfVar.a;
        if (context == null || context == null) {
            return null;
        }
        if (gfVar.l == null) {
            gfVar.l = new Handler(gfVar.a.getMainLooper());
        }
        return gfVar.l;
    }

    static /* synthetic */ void a(gf gfVar, String str, String str2) {
        try {
            String str3 = new SimpleDateFormat("yyyyMMdd").format(new Date());
            gi.a(gfVar.b).a(gfVar.a, "", "", str3 + str, str2);
        } catch (Throwable unused) {
        }
    }
}
