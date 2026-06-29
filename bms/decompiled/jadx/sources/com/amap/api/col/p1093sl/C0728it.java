package com.amap.api.col.p1093sl;

import android.text.TextUtils;

/* JADX INFO: renamed from: com.amap.api.col.3sl.it */
/* JADX INFO: compiled from: SDKInfo.java */
/* JADX INFO: loaded from: classes.dex */
@InterfaceC0770kh(m2973a = "a")
public final class C0728it {

    /* JADX INFO: renamed from: a */
    @InterfaceC0771ki(m2975a = "a1", m2976b = 6)
    private String f1684a;

    /* JADX INFO: renamed from: b */
    @InterfaceC0771ki(m2975a = "a2", m2976b = 6)
    private String f1685b;

    /* JADX INFO: renamed from: c */
    @InterfaceC0771ki(m2975a = "a6", m2976b = 2)
    private int f1686c;

    /* JADX INFO: renamed from: d */
    @InterfaceC0771ki(m2975a = "a3", m2976b = 6)
    private String f1687d;

    /* JADX INFO: renamed from: e */
    @InterfaceC0771ki(m2975a = "a4", m2976b = 6)
    private String f1688e;

    /* JADX INFO: renamed from: f */
    @InterfaceC0771ki(m2975a = "a5", m2976b = 6)
    private String f1689f;

    /* JADX INFO: renamed from: g */
    private String f1690g;

    /* JADX INFO: renamed from: h */
    private String f1691h;

    /* JADX INFO: renamed from: i */
    private String f1692i;

    /* JADX INFO: renamed from: j */
    private String f1693j;

    /* JADX INFO: renamed from: k */
    private String f1694k;

    /* JADX INFO: renamed from: l */
    private String[] f1695l;

    /* JADX INFO: renamed from: a */
    public final void m2634a(boolean z) {
        this.f1686c = z ? 1 : 0;
    }

    /* JADX INFO: renamed from: b */
    public final String m2635b() {
        return this.f1690g;
    }

    /* JADX INFO: renamed from: e */
    public final boolean m2638e() {
        return this.f1686c == 1;
    }

    /* synthetic */ C0728it(a aVar, byte b) {
        this(aVar);
    }

    private C0728it() {
        this.f1686c = 1;
        this.f1695l = null;
    }

    private C0728it(a aVar) {
        this.f1686c = 1;
        this.f1695l = null;
        this.f1690g = aVar.f1696a;
        this.f1691h = aVar.f1697b;
        this.f1693j = aVar.f1698c;
        this.f1692i = aVar.f1699d;
        this.f1686c = aVar.f1700e ? 1 : 0;
        this.f1694k = aVar.f1701f;
        this.f1695l = aVar.f1702g;
        this.f1685b = C0729iu.m2666b(this.f1691h);
        this.f1684a = C0729iu.m2666b(this.f1693j);
        this.f1687d = C0729iu.m2666b(this.f1692i);
        this.f1688e = C0729iu.m2666b(m2631a(this.f1695l));
        this.f1689f = C0729iu.m2666b(this.f1694k);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.it$a */
    /* JADX INFO: compiled from: SDKInfo.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        private String f1696a;

        /* JADX INFO: renamed from: b */
        private String f1697b;

        /* JADX INFO: renamed from: c */
        private String f1698c;

        /* JADX INFO: renamed from: d */
        private String f1699d;

        /* JADX INFO: renamed from: e */
        private boolean f1700e = true;

        /* JADX INFO: renamed from: f */
        private String f1701f = "standard";

        /* JADX INFO: renamed from: g */
        private String[] f1702g = null;

        /* JADX INFO: renamed from: a */
        public final a m2647a(String str) {
            this.f1697b = str;
            return this;
        }

        /* JADX INFO: renamed from: a */
        public final a m2648a(boolean z) {
            this.f1700e = z;
            return this;
        }

        public a(String str, String str2, String str3) {
            this.f1696a = str2;
            this.f1697b = str2;
            this.f1699d = str3;
            this.f1698c = str;
        }

        /* JADX INFO: renamed from: a */
        public final a m2649a(String[] strArr) {
            if (strArr != null) {
                this.f1702g = (String[]) strArr.clone();
            }
            return this;
        }

        /* JADX INFO: renamed from: a */
        public final C0728it m2650a() throws C0715ig {
            if (this.f1702g == null) {
                throw new C0715ig("sdk packages is null");
            }
            return new C0728it(this, (byte) 0);
        }
    }

    /* JADX INFO: renamed from: a */
    public final String m2633a() {
        if (TextUtils.isEmpty(this.f1693j) && !TextUtils.isEmpty(this.f1684a)) {
            this.f1693j = C0729iu.m2670c(this.f1684a);
        }
        return this.f1693j;
    }

    /* JADX INFO: renamed from: c */
    public final String m2636c() {
        if (TextUtils.isEmpty(this.f1691h) && !TextUtils.isEmpty(this.f1685b)) {
            this.f1691h = C0729iu.m2670c(this.f1685b);
        }
        return this.f1691h;
    }

    /* JADX INFO: renamed from: d */
    public final String m2637d() {
        if (TextUtils.isEmpty(this.f1694k) && !TextUtils.isEmpty(this.f1689f)) {
            this.f1694k = C0729iu.m2670c(this.f1689f);
        }
        if (TextUtils.isEmpty(this.f1694k)) {
            this.f1694k = "standard";
        }
        return this.f1694k;
    }

    /* JADX INFO: renamed from: f */
    public final String[] m2639f() {
        String[] strArr = this.f1695l;
        if ((strArr == null || strArr.length == 0) && !TextUtils.isEmpty(this.f1688e)) {
            this.f1695l = m2632a(C0729iu.m2670c(this.f1688e));
        }
        return (String[]) this.f1695l.clone();
    }

    /* JADX INFO: renamed from: a */
    private static String[] m2632a(String str) {
        try {
            return str.split(";");
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m2631a(String[] strArr) {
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
            if (this.f1693j.equals(((C0728it) obj).f1693j) && this.f1690g.equals(((C0728it) obj).f1690g)) {
                if (this.f1691h.equals(((C0728it) obj).f1691h)) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }
}
