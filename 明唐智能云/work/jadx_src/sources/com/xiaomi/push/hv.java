package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class hv implements iu<hv, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f977a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hw f978a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f979a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f980a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f981a = new BitSet(4);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f982a = false;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public long f983b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f984b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public long f985c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f986c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f987d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f988e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f989f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f990g;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    public String f991h;

    /* JADX INFO: renamed from: i, reason: collision with other field name */
    public String f992i;

    /* JADX INFO: renamed from: j, reason: collision with other field name */
    public String f993j;

    /* JADX INFO: renamed from: k, reason: collision with other field name */
    public String f994k;

    /* JADX INFO: renamed from: l, reason: collision with other field name */
    public String f995l;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f976a = new jk("PushMessage");
    private static final jc a = new jc("", (byte) 12, 1);
    private static final jc b = new jc("", (byte) 11, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 10, 5);
    private static final jc f = new jc("", (byte) 10, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", (byte) 11, 8);
    private static final jc i = new jc("", (byte) 11, 9);
    private static final jc j = new jc("", (byte) 11, 10);
    private static final jc k = new jc("", (byte) 11, 11);
    private static final jc l = new jc("", (byte) 12, 12);
    private static final jc m = new jc("", (byte) 11, 13);
    private static final jc n = new jc("", (byte) 2, 14);
    private static final jc o = new jc("", (byte) 11, 15);
    private static final jc p = new jc("", (byte) 10, 16);
    private static final jc q = new jc("", (byte) 11, 20);
    private static final jc r = new jc("", (byte) 11, 21);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hv hvVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        int iA9;
        int iA10;
        int iA11;
        int iA12;
        int iA13;
        int iA14;
        int iA15;
        int iA16;
        int iA17;
        int iA18;
        if (!getClass().equals(hvVar.getClass())) {
            return getClass().getName().compareTo(hvVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m631a()).compareTo(Boolean.valueOf(hvVar.m631a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m631a() && (iA18 = iv.a(this.f979a, hvVar.f979a)) != 0) {
            return iA18;
        }
        int iCompareTo2 = Boolean.valueOf(m633b()).compareTo(Boolean.valueOf(hvVar.m633b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m633b() && (iA17 = iv.a(this.f980a, hvVar.f980a)) != 0) {
            return iA17;
        }
        int iCompareTo3 = Boolean.valueOf(m634c()).compareTo(Boolean.valueOf(hvVar.m634c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m634c() && (iA16 = iv.a(this.f984b, hvVar.f984b)) != 0) {
            return iA16;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(hvVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA15 = iv.a(this.f986c, hvVar.f986c)) != 0) {
            return iA15;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(hvVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA14 = iv.a(this.f977a, hvVar.f977a)) != 0) {
            return iA14;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(hvVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA13 = iv.a(this.f983b, hvVar.f983b)) != 0) {
            return iA13;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(hvVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA12 = iv.a(this.f987d, hvVar.f987d)) != 0) {
            return iA12;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(hvVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA11 = iv.a(this.f988e, hvVar.f988e)) != 0) {
            return iA11;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(hvVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA10 = iv.a(this.f989f, hvVar.f989f)) != 0) {
            return iA10;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(hvVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA9 = iv.a(this.f990g, hvVar.f990g)) != 0) {
            return iA9;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(hvVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (k() && (iA8 = iv.a(this.f991h, hvVar.f991h)) != 0) {
            return iA8;
        }
        int iCompareTo12 = Boolean.valueOf(l()).compareTo(Boolean.valueOf(hvVar.l()));
        if (iCompareTo12 != 0) {
            return iCompareTo12;
        }
        if (l() && (iA7 = iv.a(this.f978a, hvVar.f978a)) != 0) {
            return iA7;
        }
        int iCompareTo13 = Boolean.valueOf(m()).compareTo(Boolean.valueOf(hvVar.m()));
        if (iCompareTo13 != 0) {
            return iCompareTo13;
        }
        if (m() && (iA6 = iv.a(this.f992i, hvVar.f992i)) != 0) {
            return iA6;
        }
        int iCompareTo14 = Boolean.valueOf(n()).compareTo(Boolean.valueOf(hvVar.n()));
        if (iCompareTo14 != 0) {
            return iCompareTo14;
        }
        if (n() && (iA5 = iv.a(this.f982a, hvVar.f982a)) != 0) {
            return iA5;
        }
        int iCompareTo15 = Boolean.valueOf(o()).compareTo(Boolean.valueOf(hvVar.o()));
        if (iCompareTo15 != 0) {
            return iCompareTo15;
        }
        if (o() && (iA4 = iv.a(this.f993j, hvVar.f993j)) != 0) {
            return iA4;
        }
        int iCompareTo16 = Boolean.valueOf(p()).compareTo(Boolean.valueOf(hvVar.p()));
        if (iCompareTo16 != 0) {
            return iCompareTo16;
        }
        if (p() && (iA3 = iv.a(this.f985c, hvVar.f985c)) != 0) {
            return iA3;
        }
        int iCompareTo17 = Boolean.valueOf(q()).compareTo(Boolean.valueOf(hvVar.q()));
        if (iCompareTo17 != 0) {
            return iCompareTo17;
        }
        if (q() && (iA2 = iv.a(this.f994k, hvVar.f994k)) != 0) {
            return iA2;
        }
        int iCompareTo18 = Boolean.valueOf(r()).compareTo(Boolean.valueOf(hvVar.r()));
        if (iCompareTo18 != 0) {
            return iCompareTo18;
        }
        if (!r() || (iA = iv.a(this.f995l, hvVar.f995l)) == 0) {
            return 0;
        }
        return iA;
    }

    public long a() {
        return this.f977a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m629a() {
        return this.f980a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m630a() throws jg {
        if (this.f980a == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f984b == null) {
            throw new jg("Required field 'appId' was not present! Struct: " + toString());
        }
        if (this.f986c != null) {
            return;
        }
        throw new jg("Required field 'payload' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0026  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r7) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 314
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.hv.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f981a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m631a() {
        return this.f979a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m632a(hv hvVar) {
        if (hvVar == null) {
            return false;
        }
        boolean zM631a = m631a();
        boolean zM631a2 = hvVar.m631a();
        if ((zM631a || zM631a2) && !(zM631a && zM631a2 && this.f979a.m649a(hvVar.f979a))) {
            return false;
        }
        boolean zM633b = m633b();
        boolean zM633b2 = hvVar.m633b();
        if ((zM633b || zM633b2) && !(zM633b && zM633b2 && this.f980a.equals(hvVar.f980a))) {
            return false;
        }
        boolean zM634c = m634c();
        boolean zM634c2 = hvVar.m634c();
        if ((zM634c || zM634c2) && !(zM634c && zM634c2 && this.f984b.equals(hvVar.f984b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = hvVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f986c.equals(hvVar.f986c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = hvVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f977a == hvVar.f977a)) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = hvVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f983b == hvVar.f983b)) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = hvVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f987d.equals(hvVar.f987d))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = hvVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f988e.equals(hvVar.f988e))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = hvVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f989f.equals(hvVar.f989f))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = hvVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f990g.equals(hvVar.f990g))) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = hvVar.k();
        if ((zK || zK2) && !(zK && zK2 && this.f991h.equals(hvVar.f991h))) {
            return false;
        }
        boolean zL = l();
        boolean zL2 = hvVar.l();
        if ((zL || zL2) && !(zL && zL2 && this.f978a.m641a(hvVar.f978a))) {
            return false;
        }
        boolean zM = m();
        boolean zM2 = hvVar.m();
        if ((zM || zM2) && !(zM && zM2 && this.f992i.equals(hvVar.f992i))) {
            return false;
        }
        boolean zN = n();
        boolean zN2 = hvVar.n();
        if ((zN || zN2) && !(zN && zN2 && this.f982a == hvVar.f982a)) {
            return false;
        }
        boolean zO = o();
        boolean zO2 = hvVar.o();
        if ((zO || zO2) && !(zO && zO2 && this.f993j.equals(hvVar.f993j))) {
            return false;
        }
        boolean zP = p();
        boolean zP2 = hvVar.p();
        if ((zP || zP2) && !(zP && zP2 && this.f985c == hvVar.f985c)) {
            return false;
        }
        boolean zQ = q();
        boolean zQ2 = hvVar.q();
        if ((zQ || zQ2) && !(zQ && zQ2 && this.f994k.equals(hvVar.f994k))) {
            return false;
        }
        boolean zR = r();
        boolean zR2 = hvVar.r();
        if (zR || zR2) {
            return zR && zR2 && this.f995l.equals(hvVar.f995l);
        }
        return true;
    }

    public String b() {
        return this.f984b;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m630a();
        jfVar.a(f976a);
        if (this.f979a != null && m631a()) {
            jfVar.a(a);
            this.f979a.b(jfVar);
            jfVar.b();
        }
        if (this.f980a != null) {
            jfVar.a(b);
            jfVar.a(this.f980a);
            jfVar.b();
        }
        if (this.f984b != null) {
            jfVar.a(c);
            jfVar.a(this.f984b);
            jfVar.b();
        }
        if (this.f986c != null) {
            jfVar.a(d);
            jfVar.a(this.f986c);
            jfVar.b();
        }
        if (e()) {
            jfVar.a(e);
            jfVar.a(this.f977a);
            jfVar.b();
        }
        if (f()) {
            jfVar.a(f);
            jfVar.a(this.f983b);
            jfVar.b();
        }
        if (this.f987d != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f987d);
            jfVar.b();
        }
        if (this.f988e != null && h()) {
            jfVar.a(h);
            jfVar.a(this.f988e);
            jfVar.b();
        }
        if (this.f989f != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f989f);
            jfVar.b();
        }
        if (this.f990g != null && j()) {
            jfVar.a(j);
            jfVar.a(this.f990g);
            jfVar.b();
        }
        if (this.f991h != null && k()) {
            jfVar.a(k);
            jfVar.a(this.f991h);
            jfVar.b();
        }
        if (this.f978a != null && l()) {
            jfVar.a(l);
            this.f978a.b(jfVar);
            jfVar.b();
        }
        if (this.f992i != null && m()) {
            jfVar.a(m);
            jfVar.a(this.f992i);
            jfVar.b();
        }
        if (n()) {
            jfVar.a(n);
            jfVar.a(this.f982a);
            jfVar.b();
        }
        if (this.f993j != null && o()) {
            jfVar.a(o);
            jfVar.a(this.f993j);
            jfVar.b();
        }
        if (p()) {
            jfVar.a(p);
            jfVar.a(this.f985c);
            jfVar.b();
        }
        if (this.f994k != null && q()) {
            jfVar.a(q);
            jfVar.a(this.f994k);
            jfVar.b();
        }
        if (this.f995l != null && r()) {
            jfVar.a(r);
            jfVar.a(this.f995l);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f981a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m633b() {
        return this.f980a != null;
    }

    public String c() {
        return this.f986c;
    }

    public void c(boolean z) {
        this.f981a.set(2, z);
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m634c() {
        return this.f984b != null;
    }

    public void d(boolean z) {
        this.f981a.set(3, z);
    }

    public boolean d() {
        return this.f986c != null;
    }

    public boolean e() {
        return this.f981a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof hv)) {
            return m632a((hv) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f981a.get(1);
    }

    public boolean g() {
        return this.f987d != null;
    }

    public boolean h() {
        return this.f988e != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f989f != null;
    }

    public boolean j() {
        return this.f990g != null;
    }

    public boolean k() {
        return this.f991h != null;
    }

    public boolean l() {
        return this.f978a != null;
    }

    public boolean m() {
        return this.f992i != null;
    }

    public boolean n() {
        return this.f981a.get(2);
    }

    public boolean o() {
        return this.f993j != null;
    }

    public boolean p() {
        return this.f981a.get(3);
    }

    public boolean q() {
        return this.f994k != null;
    }

    public boolean r() {
        return this.f995l != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("PushMessage(");
        if (m631a()) {
            sb.append("to:");
            hy hyVar = this.f979a;
            if (hyVar == null) {
                sb.append("null");
            } else {
                sb.append(hyVar);
            }
            z = false;
        } else {
            z = true;
        }
        if (!z) {
            sb.append(", ");
        }
        sb.append("id:");
        String str = this.f980a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        sb.append(", ");
        sb.append("appId:");
        String str2 = this.f984b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("payload:");
        String str3 = this.f986c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        if (e()) {
            sb.append(", ");
            sb.append("createAt:");
            sb.append(this.f977a);
        }
        if (f()) {
            sb.append(", ");
            sb.append("ttl:");
            sb.append(this.f983b);
        }
        if (g()) {
            sb.append(", ");
            sb.append("collapseKey:");
            String str4 = this.f987d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("packageName:");
            String str5 = this.f988e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("regId:");
            String str6 = this.f989f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (j()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f990g;
            if (str7 == null) {
                sb.append("null");
            } else {
                sb.append(str7);
            }
        }
        if (k()) {
            sb.append(", ");
            sb.append("topic:");
            String str8 = this.f991h;
            if (str8 == null) {
                sb.append("null");
            } else {
                sb.append(str8);
            }
        }
        if (l()) {
            sb.append(", ");
            sb.append("metaInfo:");
            hw hwVar = this.f978a;
            if (hwVar == null) {
                sb.append("null");
            } else {
                sb.append(hwVar);
            }
        }
        if (m()) {
            sb.append(", ");
            sb.append("aliasName:");
            String str9 = this.f992i;
            if (str9 == null) {
                sb.append("null");
            } else {
                sb.append(str9);
            }
        }
        if (n()) {
            sb.append(", ");
            sb.append("isOnline:");
            sb.append(this.f982a);
        }
        if (o()) {
            sb.append(", ");
            sb.append("userAccount:");
            String str10 = this.f993j;
            if (str10 == null) {
                sb.append("null");
            } else {
                sb.append(str10);
            }
        }
        if (p()) {
            sb.append(", ");
            sb.append("miid:");
            sb.append(this.f985c);
        }
        if (q()) {
            sb.append(", ");
            sb.append("imeiMd5:");
            String str11 = this.f994k;
            if (str11 == null) {
                sb.append("null");
            } else {
                sb.append(str11);
            }
        }
        if (r()) {
            sb.append(", ");
            sb.append("deviceId:");
            String str12 = this.f995l;
            if (str12 == null) {
                sb.append("null");
            } else {
                sb.append(str12);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
