package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ik implements iu<ik, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public int f1148a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1149a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1150a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1151a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<String> f1153a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public int f1155b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public long f1156b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1157b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public long f1158c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1159c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1160d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1161e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1162f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1163g;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    public String f1164h;

    /* JADX INFO: renamed from: i, reason: collision with other field name */
    public String f1165i;

    /* JADX INFO: renamed from: j, reason: collision with other field name */
    public String f1166j;

    /* JADX INFO: renamed from: k, reason: collision with other field name */
    public String f1167k;

    /* JADX INFO: renamed from: l, reason: collision with other field name */
    public String f1168l;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1147a = new jk("XmPushActionRegistrationResult");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 10, 6);
    private static final jc f = new jc("", (byte) 11, 7);
    private static final jc g = new jc("", (byte) 11, 8);
    private static final jc h = new jc("", (byte) 11, 9);
    private static final jc i = new jc("", (byte) 11, 10);
    private static final jc j = new jc("", (byte) 10, 11);
    private static final jc k = new jc("", (byte) 11, 12);
    private static final jc l = new jc("", (byte) 11, 13);
    private static final jc m = new jc("", (byte) 10, 14);
    private static final jc n = new jc("", (byte) 11, 15);
    private static final jc o = new jc("", (byte) 8, 16);
    private static final jc p = new jc("", (byte) 11, 17);
    private static final jc q = new jc("", (byte) 8, 18);
    private static final jc r = new jc("", (byte) 11, 19);
    private static final jc s = new jc("", (byte) 2, 20);
    private static final jc t = new jc("", com.umeng.analytics.pro.bz.m, 21);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1152a = new BitSet(6);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1154a = false;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ik ikVar) {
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
        int iA19;
        int iA20;
        if (!getClass().equals(ikVar.getClass())) {
            return getClass().getName().compareTo(ikVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m703a()).compareTo(Boolean.valueOf(ikVar.m703a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m703a() && (iA20 = iv.a(this.f1151a, ikVar.f1151a)) != 0) {
            return iA20;
        }
        int iCompareTo2 = Boolean.valueOf(m705b()).compareTo(Boolean.valueOf(ikVar.m705b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m705b() && (iA19 = iv.a(this.f1150a, ikVar.f1150a)) != 0) {
            return iA19;
        }
        int iCompareTo3 = Boolean.valueOf(m706c()).compareTo(Boolean.valueOf(ikVar.m706c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m706c() && (iA18 = iv.a(this.f1157b, ikVar.f1157b)) != 0) {
            return iA18;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(ikVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA17 = iv.a(this.f1159c, ikVar.f1159c)) != 0) {
            return iA17;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(ikVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA16 = iv.a(this.f1149a, ikVar.f1149a)) != 0) {
            return iA16;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(ikVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA15 = iv.a(this.f1160d, ikVar.f1160d)) != 0) {
            return iA15;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(ikVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA14 = iv.a(this.f1161e, ikVar.f1161e)) != 0) {
            return iA14;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(ikVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA13 = iv.a(this.f1162f, ikVar.f1162f)) != 0) {
            return iA13;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(ikVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA12 = iv.a(this.f1163g, ikVar.f1163g)) != 0) {
            return iA12;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(ikVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA11 = iv.a(this.f1156b, ikVar.f1156b)) != 0) {
            return iA11;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(ikVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (k() && (iA10 = iv.a(this.f1164h, ikVar.f1164h)) != 0) {
            return iA10;
        }
        int iCompareTo12 = Boolean.valueOf(l()).compareTo(Boolean.valueOf(ikVar.l()));
        if (iCompareTo12 != 0) {
            return iCompareTo12;
        }
        if (l() && (iA9 = iv.a(this.f1165i, ikVar.f1165i)) != 0) {
            return iA9;
        }
        int iCompareTo13 = Boolean.valueOf(m()).compareTo(Boolean.valueOf(ikVar.m()));
        if (iCompareTo13 != 0) {
            return iCompareTo13;
        }
        if (m() && (iA8 = iv.a(this.f1158c, ikVar.f1158c)) != 0) {
            return iA8;
        }
        int iCompareTo14 = Boolean.valueOf(n()).compareTo(Boolean.valueOf(ikVar.n()));
        if (iCompareTo14 != 0) {
            return iCompareTo14;
        }
        if (n() && (iA7 = iv.a(this.f1166j, ikVar.f1166j)) != 0) {
            return iA7;
        }
        int iCompareTo15 = Boolean.valueOf(o()).compareTo(Boolean.valueOf(ikVar.o()));
        if (iCompareTo15 != 0) {
            return iCompareTo15;
        }
        if (o() && (iA6 = iv.a(this.f1148a, ikVar.f1148a)) != 0) {
            return iA6;
        }
        int iCompareTo16 = Boolean.valueOf(p()).compareTo(Boolean.valueOf(ikVar.p()));
        if (iCompareTo16 != 0) {
            return iCompareTo16;
        }
        if (p() && (iA5 = iv.a(this.f1167k, ikVar.f1167k)) != 0) {
            return iA5;
        }
        int iCompareTo17 = Boolean.valueOf(q()).compareTo(Boolean.valueOf(ikVar.q()));
        if (iCompareTo17 != 0) {
            return iCompareTo17;
        }
        if (q() && (iA4 = iv.a(this.f1155b, ikVar.f1155b)) != 0) {
            return iA4;
        }
        int iCompareTo18 = Boolean.valueOf(r()).compareTo(Boolean.valueOf(ikVar.r()));
        if (iCompareTo18 != 0) {
            return iCompareTo18;
        }
        if (r() && (iA3 = iv.a(this.f1168l, ikVar.f1168l)) != 0) {
            return iA3;
        }
        int iCompareTo19 = Boolean.valueOf(s()).compareTo(Boolean.valueOf(ikVar.s()));
        if (iCompareTo19 != 0) {
            return iCompareTo19;
        }
        if (s() && (iA2 = iv.a(this.f1154a, ikVar.f1154a)) != 0) {
            return iA2;
        }
        int iCompareTo20 = Boolean.valueOf(t()).compareTo(Boolean.valueOf(ikVar.t()));
        if (iCompareTo20 != 0) {
            return iCompareTo20;
        }
        if (!t() || (iA = iv.a(this.f1153a, ikVar.f1153a)) == 0) {
            return 0;
        }
        return iA;
    }

    public long a() {
        return this.f1149a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m700a() {
        return this.f1157b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public List<String> m701a() {
        return this.f1153a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m702a() throws jg {
        if (this.f1157b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1159c != null) {
            return;
        }
        throw new jg("Required field 'appId' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x003f  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r7) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 406
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.ik.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1152a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m703a() {
        return this.f1151a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m704a(ik ikVar) {
        if (ikVar == null) {
            return false;
        }
        boolean zM703a = m703a();
        boolean zM703a2 = ikVar.m703a();
        if ((zM703a || zM703a2) && !(zM703a && zM703a2 && this.f1151a.equals(ikVar.f1151a))) {
            return false;
        }
        boolean zM705b = m705b();
        boolean zM705b2 = ikVar.m705b();
        if ((zM705b || zM705b2) && !(zM705b && zM705b2 && this.f1150a.m649a(ikVar.f1150a))) {
            return false;
        }
        boolean zM706c = m706c();
        boolean zM706c2 = ikVar.m706c();
        if ((zM706c || zM706c2) && !(zM706c && zM706c2 && this.f1157b.equals(ikVar.f1157b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = ikVar.d();
        if (((zD || zD2) && !(zD && zD2 && this.f1159c.equals(ikVar.f1159c))) || this.f1149a != ikVar.f1149a) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = ikVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1160d.equals(ikVar.f1160d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = ikVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1161e.equals(ikVar.f1161e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = ikVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1162f.equals(ikVar.f1162f))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = ikVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1163g.equals(ikVar.f1163g))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = ikVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f1156b == ikVar.f1156b)) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = ikVar.k();
        if ((zK || zK2) && !(zK && zK2 && this.f1164h.equals(ikVar.f1164h))) {
            return false;
        }
        boolean zL = l();
        boolean zL2 = ikVar.l();
        if ((zL || zL2) && !(zL && zL2 && this.f1165i.equals(ikVar.f1165i))) {
            return false;
        }
        boolean zM = m();
        boolean zM2 = ikVar.m();
        if ((zM || zM2) && !(zM && zM2 && this.f1158c == ikVar.f1158c)) {
            return false;
        }
        boolean zN = n();
        boolean zN2 = ikVar.n();
        if ((zN || zN2) && !(zN && zN2 && this.f1166j.equals(ikVar.f1166j))) {
            return false;
        }
        boolean zO = o();
        boolean zO2 = ikVar.o();
        if ((zO || zO2) && !(zO && zO2 && this.f1148a == ikVar.f1148a)) {
            return false;
        }
        boolean zP = p();
        boolean zP2 = ikVar.p();
        if ((zP || zP2) && !(zP && zP2 && this.f1167k.equals(ikVar.f1167k))) {
            return false;
        }
        boolean zQ = q();
        boolean zQ2 = ikVar.q();
        if ((zQ || zQ2) && !(zQ && zQ2 && this.f1155b == ikVar.f1155b)) {
            return false;
        }
        boolean zR = r();
        boolean zR2 = ikVar.r();
        if ((zR || zR2) && !(zR && zR2 && this.f1168l.equals(ikVar.f1168l))) {
            return false;
        }
        boolean zS = s();
        boolean zS2 = ikVar.s();
        if ((zS || zS2) && !(zS && zS2 && this.f1154a == ikVar.f1154a)) {
            return false;
        }
        boolean zT = t();
        boolean zT2 = ikVar.t();
        if (zT || zT2) {
            return zT && zT2 && this.f1153a.equals(ikVar.f1153a);
        }
        return true;
    }

    public String b() {
        return this.f1162f;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m702a();
        jfVar.a(f1147a);
        if (this.f1151a != null && m703a()) {
            jfVar.a(a);
            jfVar.a(this.f1151a);
            jfVar.b();
        }
        if (this.f1150a != null && m705b()) {
            jfVar.a(b);
            this.f1150a.b(jfVar);
            jfVar.b();
        }
        if (this.f1157b != null) {
            jfVar.a(c);
            jfVar.a(this.f1157b);
            jfVar.b();
        }
        if (this.f1159c != null) {
            jfVar.a(d);
            jfVar.a(this.f1159c);
            jfVar.b();
        }
        jfVar.a(e);
        jfVar.a(this.f1149a);
        jfVar.b();
        if (this.f1160d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1160d);
            jfVar.b();
        }
        if (this.f1161e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1161e);
            jfVar.b();
        }
        if (this.f1162f != null && h()) {
            jfVar.a(h);
            jfVar.a(this.f1162f);
            jfVar.b();
        }
        if (this.f1163g != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1163g);
            jfVar.b();
        }
        if (j()) {
            jfVar.a(j);
            jfVar.a(this.f1156b);
            jfVar.b();
        }
        if (this.f1164h != null && k()) {
            jfVar.a(k);
            jfVar.a(this.f1164h);
            jfVar.b();
        }
        if (this.f1165i != null && l()) {
            jfVar.a(l);
            jfVar.a(this.f1165i);
            jfVar.b();
        }
        if (m()) {
            jfVar.a(m);
            jfVar.a(this.f1158c);
            jfVar.b();
        }
        if (this.f1166j != null && n()) {
            jfVar.a(n);
            jfVar.a(this.f1166j);
            jfVar.b();
        }
        if (o()) {
            jfVar.a(o);
            jfVar.mo760a(this.f1148a);
            jfVar.b();
        }
        if (this.f1167k != null && p()) {
            jfVar.a(p);
            jfVar.a(this.f1167k);
            jfVar.b();
        }
        if (q()) {
            jfVar.a(q);
            jfVar.mo760a(this.f1155b);
            jfVar.b();
        }
        if (this.f1168l != null && r()) {
            jfVar.a(r);
            jfVar.a(this.f1168l);
            jfVar.b();
        }
        if (s()) {
            jfVar.a(s);
            jfVar.a(this.f1154a);
            jfVar.b();
        }
        if (this.f1153a != null && t()) {
            jfVar.a(t);
            jfVar.a(new jd((byte) 11, this.f1153a.size()));
            Iterator<String> it = this.f1153a.iterator();
            while (it.hasNext()) {
                jfVar.a(it.next());
            }
            jfVar.e();
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f1152a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m705b() {
        return this.f1150a != null;
    }

    public String c() {
        return this.f1163g;
    }

    public void c(boolean z) {
        this.f1152a.set(2, z);
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m706c() {
        return this.f1157b != null;
    }

    public void d(boolean z) {
        this.f1152a.set(3, z);
    }

    public boolean d() {
        return this.f1159c != null;
    }

    public void e(boolean z) {
        this.f1152a.set(4, z);
    }

    public boolean e() {
        return this.f1152a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof ik)) {
            return m704a((ik) obj);
        }
        return false;
    }

    public void f(boolean z) {
        this.f1152a.set(5, z);
    }

    public boolean f() {
        return this.f1160d != null;
    }

    public boolean g() {
        return this.f1161e != null;
    }

    public boolean h() {
        return this.f1162f != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1163g != null;
    }

    public boolean j() {
        return this.f1152a.get(1);
    }

    public boolean k() {
        return this.f1164h != null;
    }

    public boolean l() {
        return this.f1165i != null;
    }

    public boolean m() {
        return this.f1152a.get(2);
    }

    public boolean n() {
        return this.f1166j != null;
    }

    public boolean o() {
        return this.f1152a.get(3);
    }

    public boolean p() {
        return this.f1167k != null;
    }

    public boolean q() {
        return this.f1152a.get(4);
    }

    public boolean r() {
        return this.f1168l != null;
    }

    public boolean s() {
        return this.f1152a.get(5);
    }

    public boolean t() {
        return this.f1153a != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionRegistrationResult(");
        boolean z2 = false;
        if (m703a()) {
            sb.append("debug:");
            String str = this.f1151a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m705b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1150a;
            if (hyVar == null) {
                sb.append("null");
            } else {
                sb.append(hyVar);
            }
        } else {
            z2 = z;
        }
        if (!z2) {
            sb.append(", ");
        }
        sb.append("id:");
        String str2 = this.f1157b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(com.xiaomi.push.service.bd.a(str2));
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1159c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("errorCode:");
        sb.append(this.f1149a);
        if (f()) {
            sb.append(", ");
            sb.append("reason:");
            String str4 = this.f1160d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("regId:");
            String str5 = this.f1161e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("packageName:");
            String str6 = this.f1163g;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (j()) {
            sb.append(", ");
            sb.append("registeredAt:");
            sb.append(this.f1156b);
        }
        if (k()) {
            sb.append(", ");
            sb.append("aliasName:");
            String str7 = this.f1164h;
            if (str7 == null) {
                sb.append("null");
            } else {
                sb.append(str7);
            }
        }
        if (l()) {
            sb.append(", ");
            sb.append("clientId:");
            String str8 = this.f1165i;
            if (str8 == null) {
                sb.append("null");
            } else {
                sb.append(str8);
            }
        }
        if (m()) {
            sb.append(", ");
            sb.append("costTime:");
            sb.append(this.f1158c);
        }
        if (n()) {
            sb.append(", ");
            sb.append("appVersion:");
            String str9 = this.f1166j;
            if (str9 == null) {
                sb.append("null");
            } else {
                sb.append(str9);
            }
        }
        if (o()) {
            sb.append(", ");
            sb.append("pushSdkVersionCode:");
            sb.append(this.f1148a);
        }
        if (p()) {
            sb.append(", ");
            sb.append("hybridPushEndpoint:");
            String str10 = this.f1167k;
            if (str10 == null) {
                sb.append("null");
            } else {
                sb.append(str10);
            }
        }
        if (q()) {
            sb.append(", ");
            sb.append("appVersionCode:");
            sb.append(this.f1155b);
        }
        if (r()) {
            sb.append(", ");
            sb.append("region:");
            String str11 = this.f1168l;
            if (str11 == null) {
                sb.append("null");
            } else {
                sb.append(str11);
            }
        }
        if (s()) {
            sb.append(", ");
            sb.append("isHybridFrame:");
            sb.append(this.f1154a);
        }
        if (t()) {
            sb.append(", ");
            sb.append("autoMarkPkgs:");
            List<String> list = this.f1153a;
            if (list == null) {
                sb.append("null");
            } else {
                sb.append(list);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
