package com.autonavi.aps.amapapi.restruct;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.d */
/* JADX INFO: compiled from: Cgi.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1060d {

    /* JADX INFO: renamed from: l */
    public int f4129l;

    /* JADX INFO: renamed from: n */
    public boolean f4131n;

    /* JADX INFO: renamed from: a */
    public int f4118a = 0;

    /* JADX INFO: renamed from: b */
    public int f4119b = 0;

    /* JADX INFO: renamed from: c */
    public int f4120c = 0;

    /* JADX INFO: renamed from: d */
    public int f4121d = 0;

    /* JADX INFO: renamed from: e */
    public long f4122e = 0;

    /* JADX INFO: renamed from: f */
    public int f4123f = 0;

    /* JADX INFO: renamed from: g */
    public int f4124g = 0;

    /* JADX INFO: renamed from: h */
    public int f4125h = 0;

    /* JADX INFO: renamed from: i */
    public int f4126i = 0;

    /* JADX INFO: renamed from: j */
    public int f4127j = 0;

    /* JADX INFO: renamed from: k */
    public int f4128k = -113;

    /* JADX INFO: renamed from: m */
    public short f4130m = 0;

    /* JADX INFO: renamed from: o */
    public int f4132o = 32767;

    /* JADX INFO: renamed from: p */
    public int f4133p = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: q */
    public int f4134q = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: r */
    public boolean f4135r = true;

    /* JADX INFO: renamed from: s */
    public int f4136s = 99;

    /* JADX INFO: renamed from: t */
    public long f4137t = 0;

    /* JADX INFO: renamed from: a */
    public final long m4348a() {
        return this.f4129l == 5 ? this.f4122e : this.f4121d;
    }

    public C1060d(int i, boolean z) {
        this.f4129l = i;
        this.f4131n = z;
    }

    public final boolean equals(Object obj) {
        if (obj != null && (obj instanceof C1060d)) {
            C1060d c1060d = (C1060d) obj;
            int i = c1060d.f4129l;
            if (i != 1) {
                return i != 2 ? i != 3 ? i != 4 ? i == 5 && this.f4129l == 5 && c1060d.f4120c == this.f4120c && c1060d.f4122e == this.f4122e && c1060d.f4134q == this.f4134q : this.f4129l == 4 && c1060d.f4120c == this.f4120c && c1060d.f4121d == this.f4121d && c1060d.f4119b == this.f4119b : this.f4129l == 3 && c1060d.f4120c == this.f4120c && c1060d.f4121d == this.f4121d && c1060d.f4119b == this.f4119b : this.f4129l == 2 && c1060d.f4127j == this.f4127j && c1060d.f4126i == this.f4126i && c1060d.f4125h == this.f4125h;
            }
            if (this.f4129l == 1 && c1060d.f4120c == this.f4120c && c1060d.f4121d == this.f4121d && c1060d.f4119b == this.f4119b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iHashCode;
        int iHashCode2;
        int iHashCode3 = String.valueOf(this.f4129l).hashCode();
        if (this.f4129l == 2) {
            iHashCode = String.valueOf(this.f4127j).hashCode() + String.valueOf(this.f4126i).hashCode();
            iHashCode2 = String.valueOf(this.f4125h).hashCode();
        } else {
            iHashCode = String.valueOf(this.f4120c).hashCode() + String.valueOf(this.f4121d).hashCode();
            iHashCode2 = String.valueOf(this.f4119b).hashCode();
        }
        return iHashCode3 + iHashCode + iHashCode2;
    }

    /* JADX INFO: renamed from: b */
    public final String m4349b() {
        int i = this.f4129l;
        if (i != 1) {
            if (i == 2) {
                return m4347f();
            }
            if (i != 3 && i != 4 && i != 5) {
                return null;
            }
        }
        return m4346e();
    }

    /* JADX INFO: renamed from: e */
    private String m4346e() {
        return this.f4129l + "#" + this.f4118a + "#" + this.f4119b + "#0#" + m4348a();
    }

    /* JADX INFO: renamed from: f */
    private String m4347f() {
        return this.f4129l + "#" + this.f4125h + "#" + this.f4126i + "#" + this.f4127j;
    }

    /* JADX INFO: renamed from: c */
    public final String m4350c() {
        String strM4349b = m4349b();
        if (strM4349b == null || strM4349b.length() <= 0) {
            return "";
        }
        return (this.f4135r ? 1 : 0) + "#" + strM4349b;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final C1060d clone() {
        C1060d c1060d = new C1060d(this.f4129l, this.f4131n);
        c1060d.f4118a = this.f4118a;
        c1060d.f4119b = this.f4119b;
        c1060d.f4120c = this.f4120c;
        c1060d.f4121d = this.f4121d;
        c1060d.f4122e = this.f4122e;
        c1060d.f4123f = this.f4123f;
        c1060d.f4124g = this.f4124g;
        c1060d.f4125h = this.f4125h;
        c1060d.f4126i = this.f4126i;
        c1060d.f4127j = this.f4127j;
        c1060d.f4128k = this.f4128k;
        c1060d.f4130m = this.f4130m;
        c1060d.f4132o = this.f4132o;
        c1060d.f4133p = this.f4133p;
        c1060d.f4134q = this.f4134q;
        c1060d.f4135r = this.f4135r;
        c1060d.f4136s = this.f4136s;
        c1060d.f4137t = this.f4137t;
        return c1060d;
    }
}
