package com.amap.api.col.s;

import android.text.TextUtils;
import com.amap.api.col.s.dt;
import com.huawei.hms.framework.common.ContainerUtils;
import java.net.Proxy;
import java.util.Map;

/* JADX INFO: compiled from: Request.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class dz {
    private String d;
    private boolean e;
    private boolean f;
    dt.a o;
    int l = 20000;
    int m = 20000;
    Proxy n = null;
    private boolean a = false;
    private int b = 20000;
    private boolean c = true;
    private a g = a.NORMAL;
    private b h = b.FIRST_NONDEGRADE;

    public abstract String b();

    public String d() {
        return "";
    }

    public abstract Map<String, String> f();

    public abstract Map<String, String> g();

    public byte[] h() {
        return null;
    }

    protected String i() {
        return "";
    }

    /* JADX INFO: compiled from: Request.java */
    public enum a {
        NORMAL(0),
        INTERRUPT_IO(1),
        NEVER(2),
        FIX(3),
        SINGLE(4);

        private int f;

        a(int i) {
            this.f = i;
        }
    }

    /* JADX INFO: compiled from: Request.java */
    public enum b {
        FIRST_NONDEGRADE(0),
        NEVER_GRADE(1),
        DEGRADE_BYERROR(2),
        DEGRADE_ONLY(3),
        FIX_NONDEGRADE(4),
        FIX_DEGRADE_BYERROR(5),
        FIX_DEGRADE_ONLY(6);

        private int h;

        b(int i2) {
            this.h = i2;
        }

        public final int a() {
            return this.h;
        }

        public final boolean b() {
            int i2 = this.h;
            return i2 == FIRST_NONDEGRADE.h || i2 == NEVER_GRADE.h || i2 == FIX_NONDEGRADE.h;
        }

        public final boolean c() {
            int i2 = this.h;
            return i2 == DEGRADE_BYERROR.h || i2 == DEGRADE_ONLY.h || i2 == FIX_DEGRADE_BYERROR.h || i2 == FIX_DEGRADE_ONLY.h;
        }

        public final boolean d() {
            int i2 = this.h;
            return i2 == DEGRADE_BYERROR.h || i2 == FIX_DEGRADE_BYERROR.h;
        }

        public final boolean e() {
            return this.h == NEVER_GRADE.h;
        }
    }

    /* JADX INFO: compiled from: Request.java */
    public enum c {
        HTTP(0),
        HTTPS(1);

        private int c;

        c(int i) {
            this.c = i;
        }
    }

    final String k() {
        return a(b());
    }

    private String a(String str) {
        byte[] bArrH = h();
        if (bArrH == null || bArrH.length == 0) {
            return str;
        }
        Map<String, String> mapF = f();
        if (dt.e != null) {
            if (mapF != null) {
                mapF.putAll(dt.e);
            } else {
                mapF = dt.e;
            }
        }
        if (mapF == null) {
            return str;
        }
        String strA = dw.a(mapF);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        stringBuffer.append("?");
        stringBuffer.append(strA);
        return stringBuffer.toString();
    }

    final String l() {
        return a(a());
    }

    public String a() {
        return b();
    }

    public final void a(int i) {
        this.l = i;
    }

    public final void b(int i) {
        this.m = i;
    }

    public final int m() {
        return this.l;
    }

    public final Proxy n() {
        return this.n;
    }

    public final void a(a aVar) {
        this.g = aVar;
    }

    protected final a o() {
        return this.g;
    }

    protected final boolean p() {
        return this.a;
    }

    public final void q() {
        this.a = true;
    }

    protected final boolean r() {
        return this.f;
    }

    public final void a(c cVar) {
        this.f = cVar == c.HTTPS;
    }

    public final dt.a s() {
        return this.o;
    }

    protected final b t() {
        return this.h;
    }

    public final void a(b bVar) {
        this.h = bVar;
    }

    protected final int u() {
        return this.b;
    }

    public final void c(int i) {
        this.b = i;
    }

    protected boolean b_() {
        return this.c;
    }

    public final void v() {
        this.c = false;
    }

    protected final String w() {
        return this.d;
    }

    public final void d(String str) {
        this.d = str;
    }

    protected final boolean x() {
        return this.e;
    }

    protected final String y() {
        String strD;
        try {
            strD = d();
            try {
                if (TextUtils.isEmpty(strD)) {
                    if (this.a) {
                        strD = b(((du) this).j());
                    } else {
                        strD = a(g());
                    }
                }
            } catch (Throwable th) {
                th = th;
                dc.a(th, "ht", "pnfr");
            }
        } catch (Throwable th2) {
            th = th2;
            strD = "";
        }
        return strD;
    }

    private static String a(Map<String, String> map) {
        if (map == null) {
            return null;
        }
        try {
            if (map.containsKey("platinfo")) {
                return b(map.get("platinfo"));
            }
            return null;
        } catch (Throwable th) {
            dc.a(th, "ht", "pnfh");
            return null;
        }
    }

    private static String b(String str) {
        String str2;
        String strTrim = "";
        try {
            if (!TextUtils.isEmpty(str)) {
                String[] strArrSplit = str.split("&");
                if (strArrSplit.length > 1) {
                    int length = strArrSplit.length;
                    int i = 0;
                    String str3 = "";
                    while (true) {
                        if (i >= length) {
                            str2 = "";
                            break;
                        }
                        str2 = strArrSplit[i];
                        if (str2.contains("sdkversion")) {
                            str3 = str2;
                        }
                        if (str2.contains("product")) {
                            break;
                        }
                        i++;
                    }
                    if (!TextUtils.isEmpty(str2)) {
                        String[] strArrSplit2 = str2.split(ContainerUtils.KEY_VALUE_DELIMITER);
                        if (strArrSplit2.length > 1) {
                            strTrim = strArrSplit2[1].trim();
                            if (!TextUtils.isEmpty(str3) && TextUtils.isEmpty(cr.a(strTrim))) {
                                String[] strArrSplit3 = str3.split(ContainerUtils.KEY_VALUE_DELIMITER);
                                if (strArrSplit3.length > 1) {
                                    cr.a(strTrim, strArrSplit3[1].trim());
                                }
                            }
                        }
                    }
                }
            }
        } catch (Throwable th) {
            dc.a(th, "ht", "pnfp");
        }
        return strTrim;
    }
}
