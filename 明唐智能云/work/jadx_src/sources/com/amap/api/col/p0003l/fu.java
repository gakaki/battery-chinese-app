package com.amap.api.col.p0003l;

import android.text.TextUtils;
import com.umeng.analytics.pro.ak;

/* JADX INFO: compiled from: SDKInfo.java */
/* JADX INFO: loaded from: classes.dex */
@hi(a = ak.av)
public final class fu {

    @hj(a = "a1", b = 6)
    private String a;

    @hj(a = "a2", b = 6)
    private String b;

    @hj(a = "a6", b = 2)
    private int c;

    @hj(a = "a3", b = 6)
    private String d;

    @hj(a = "a4", b = 6)
    private String e;

    @hj(a = "a5", b = 6)
    private String f;
    private String g;
    private String h;
    private String i;
    private String j;
    private String k;
    private String[] l;

    /* synthetic */ fu(a aVar, byte b) {
        this(aVar);
    }

    private fu() {
        this.c = 1;
        this.l = null;
    }

    private fu(a aVar) {
        this.c = 1;
        this.l = null;
        this.g = aVar.a;
        this.h = aVar.b;
        this.j = aVar.c;
        this.i = aVar.d;
        this.c = aVar.e ? 1 : 0;
        this.k = aVar.f;
        this.l = aVar.g;
        this.b = fv.b(this.h);
        this.a = fv.b(this.j);
        this.d = fv.b(this.i);
        this.e = fv.b(a(this.l));
        this.f = fv.b(this.k);
    }

    /* JADX INFO: compiled from: SDKInfo.java */
    public static class a {
        private String a;
        private String b;
        private String c;
        private String d;
        private boolean e = true;
        private String f = "standard";
        private String[] g = null;

        public a(String str, String str2, String str3) {
            this.a = str2;
            this.b = str2;
            this.d = str3;
            this.c = str;
        }

        public final a a(String[] strArr) {
            if (strArr != null) {
                this.g = (String[]) strArr.clone();
            }
            return this;
        }

        public final a a(String str) {
            this.b = str;
            return this;
        }

        public final fu a() throws fi {
            if (this.g == null) {
                throw new fi("sdk packages is null");
            }
            return new fu(this, (byte) 0);
        }
    }

    public final void a(boolean z) {
        this.c = z ? 1 : 0;
    }

    public final String a() {
        if (TextUtils.isEmpty(this.j) && !TextUtils.isEmpty(this.a)) {
            this.j = fv.c(this.a);
        }
        return this.j;
    }

    public final String b() {
        return this.g;
    }

    public final String c() {
        if (TextUtils.isEmpty(this.h) && !TextUtils.isEmpty(this.b)) {
            this.h = fv.c(this.b);
        }
        return this.h;
    }

    public final String d() {
        if (TextUtils.isEmpty(this.k) && !TextUtils.isEmpty(this.f)) {
            this.k = fv.c(this.f);
        }
        if (TextUtils.isEmpty(this.k)) {
            this.k = "standard";
        }
        return this.k;
    }

    public final boolean e() {
        return this.c == 1;
    }

    public final String[] f() {
        String[] strArr = this.l;
        if ((strArr == null || strArr.length == 0) && !TextUtils.isEmpty(this.e)) {
            this.l = a(fv.c(this.e));
        }
        return (String[]) this.l.clone();
    }

    private static String[] a(String str) {
        try {
            return str.split(";");
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    private static String a(String[] strArr) {
        if (strArr == null) {
            return null;
        }
        try {
            StringBuilder sb = new StringBuilder();
            for (String str : strArr) {
                sb.append(str);
                sb.append(";");
            }
            return sb.toString();
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    public final boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        if (getClass() != obj.getClass()) {
            return false;
        }
        try {
            if (this.j.equals(((fu) obj).j) && this.g.equals(((fu) obj).g)) {
                if (this.h.equals(((fu) obj).h)) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }
}
