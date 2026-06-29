package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class hz implements iu<hz, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public int f1022a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1023a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1024a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public im f1025a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1026a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f1028a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public short f1029a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1031b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public short f1032b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1033c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1034d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1035e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1036f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1037g;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    public String f1038h;

    /* JADX INFO: renamed from: i, reason: collision with other field name */
    public String f1039i;

    /* JADX INFO: renamed from: j, reason: collision with other field name */
    public String f1040j;

    /* JADX INFO: renamed from: k, reason: collision with other field name */
    public String f1041k;

    /* JADX INFO: renamed from: l, reason: collision with other field name */
    public String f1042l;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1021a = new jk("XmPushActionAckMessage");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 10, 5);
    private static final jc f = new jc("", (byte) 11, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", (byte) 12, 8);
    private static final jc i = new jc("", (byte) 11, 9);
    private static final jc j = new jc("", (byte) 11, 10);
    private static final jc k = new jc("", (byte) 2, 11);
    private static final jc l = new jc("", (byte) 11, 12);
    private static final jc m = new jc("", (byte) 11, 13);
    private static final jc n = new jc("", (byte) 11, 14);
    private static final jc o = new jc("", (byte) 6, 15);
    private static final jc p = new jc("", (byte) 6, 16);
    private static final jc q = new jc("", (byte) 11, 20);
    private static final jc r = new jc("", (byte) 11, 21);
    private static final jc s = new jc("", (byte) 8, 22);
    private static final jc t = new jc("", com.umeng.analytics.pro.bz.k, 23);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1027a = new BitSet(5);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1030a = false;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hz hzVar) {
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
        if (!getClass().equals(hzVar.getClass())) {
            return getClass().getName().compareTo(hzVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m650a()).compareTo(Boolean.valueOf(hzVar.m650a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m650a() && (iA20 = iv.a(this.f1026a, hzVar.f1026a)) != 0) {
            return iA20;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(hzVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA19 = iv.a(this.f1024a, hzVar.f1024a)) != 0) {
            return iA19;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(hzVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA18 = iv.a(this.f1031b, hzVar.f1031b)) != 0) {
            return iA18;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(hzVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA17 = iv.a(this.f1033c, hzVar.f1033c)) != 0) {
            return iA17;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(hzVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA16 = iv.a(this.f1023a, hzVar.f1023a)) != 0) {
            return iA16;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(hzVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA15 = iv.a(this.f1034d, hzVar.f1034d)) != 0) {
            return iA15;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(hzVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA14 = iv.a(this.f1035e, hzVar.f1035e)) != 0) {
            return iA14;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(hzVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA13 = iv.a(this.f1025a, hzVar.f1025a)) != 0) {
            return iA13;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(hzVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA12 = iv.a(this.f1036f, hzVar.f1036f)) != 0) {
            return iA12;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(hzVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA11 = iv.a(this.f1037g, hzVar.f1037g)) != 0) {
            return iA11;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(hzVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (k() && (iA10 = iv.a(this.f1030a, hzVar.f1030a)) != 0) {
            return iA10;
        }
        int iCompareTo12 = Boolean.valueOf(l()).compareTo(Boolean.valueOf(hzVar.l()));
        if (iCompareTo12 != 0) {
            return iCompareTo12;
        }
        if (l() && (iA9 = iv.a(this.f1038h, hzVar.f1038h)) != 0) {
            return iA9;
        }
        int iCompareTo13 = Boolean.valueOf(m()).compareTo(Boolean.valueOf(hzVar.m()));
        if (iCompareTo13 != 0) {
            return iCompareTo13;
        }
        if (m() && (iA8 = iv.a(this.f1039i, hzVar.f1039i)) != 0) {
            return iA8;
        }
        int iCompareTo14 = Boolean.valueOf(n()).compareTo(Boolean.valueOf(hzVar.n()));
        if (iCompareTo14 != 0) {
            return iCompareTo14;
        }
        if (n() && (iA7 = iv.a(this.f1040j, hzVar.f1040j)) != 0) {
            return iA7;
        }
        int iCompareTo15 = Boolean.valueOf(o()).compareTo(Boolean.valueOf(hzVar.o()));
        if (iCompareTo15 != 0) {
            return iCompareTo15;
        }
        if (o() && (iA6 = iv.a(this.f1029a, hzVar.f1029a)) != 0) {
            return iA6;
        }
        int iCompareTo16 = Boolean.valueOf(p()).compareTo(Boolean.valueOf(hzVar.p()));
        if (iCompareTo16 != 0) {
            return iCompareTo16;
        }
        if (p() && (iA5 = iv.a(this.f1032b, hzVar.f1032b)) != 0) {
            return iA5;
        }
        int iCompareTo17 = Boolean.valueOf(q()).compareTo(Boolean.valueOf(hzVar.q()));
        if (iCompareTo17 != 0) {
            return iCompareTo17;
        }
        if (q() && (iA4 = iv.a(this.f1041k, hzVar.f1041k)) != 0) {
            return iA4;
        }
        int iCompareTo18 = Boolean.valueOf(r()).compareTo(Boolean.valueOf(hzVar.r()));
        if (iCompareTo18 != 0) {
            return iCompareTo18;
        }
        if (r() && (iA3 = iv.a(this.f1042l, hzVar.f1042l)) != 0) {
            return iA3;
        }
        int iCompareTo19 = Boolean.valueOf(s()).compareTo(Boolean.valueOf(hzVar.s()));
        if (iCompareTo19 != 0) {
            return iCompareTo19;
        }
        if (s() && (iA2 = iv.a(this.f1022a, hzVar.f1022a)) != 0) {
            return iA2;
        }
        int iCompareTo20 = Boolean.valueOf(t()).compareTo(Boolean.valueOf(hzVar.t()));
        if (iCompareTo20 != 0) {
            return iCompareTo20;
        }
        if (!t() || (iA = iv.a(this.f1028a, hzVar.f1028a)) == 0) {
            return 0;
        }
        return iA;
    }

    public hz a(long j2) {
        this.f1023a = j2;
        a(true);
        return this;
    }

    public hz a(String str) {
        this.f1031b = str;
        return this;
    }

    public hz a(short s2) {
        this.f1029a = s2;
        c(true);
        return this;
    }

    public void a() throws jg {
        if (this.f1031b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1033c != null) {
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
    public void a(com.xiaomi.push.jf r8) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 418
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.hz.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1027a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m650a() {
        return this.f1026a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m651a(hz hzVar) {
        if (hzVar == null) {
            return false;
        }
        boolean zM650a = m650a();
        boolean zM650a2 = hzVar.m650a();
        if ((zM650a || zM650a2) && !(zM650a && zM650a2 && this.f1026a.equals(hzVar.f1026a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = hzVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f1024a.m649a(hzVar.f1024a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = hzVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1031b.equals(hzVar.f1031b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = hzVar.d();
        if (((zD || zD2) && !(zD && zD2 && this.f1033c.equals(hzVar.f1033c))) || this.f1023a != hzVar.f1023a) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = hzVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1034d.equals(hzVar.f1034d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = hzVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1035e.equals(hzVar.f1035e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = hzVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1025a.m712a(hzVar.f1025a))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = hzVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1036f.equals(hzVar.f1036f))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = hzVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f1037g.equals(hzVar.f1037g))) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = hzVar.k();
        if ((zK || zK2) && !(zK && zK2 && this.f1030a == hzVar.f1030a)) {
            return false;
        }
        boolean zL = l();
        boolean zL2 = hzVar.l();
        if ((zL || zL2) && !(zL && zL2 && this.f1038h.equals(hzVar.f1038h))) {
            return false;
        }
        boolean zM = m();
        boolean zM2 = hzVar.m();
        if ((zM || zM2) && !(zM && zM2 && this.f1039i.equals(hzVar.f1039i))) {
            return false;
        }
        boolean zN = n();
        boolean zN2 = hzVar.n();
        if ((zN || zN2) && !(zN && zN2 && this.f1040j.equals(hzVar.f1040j))) {
            return false;
        }
        boolean zO = o();
        boolean zO2 = hzVar.o();
        if ((zO || zO2) && !(zO && zO2 && this.f1029a == hzVar.f1029a)) {
            return false;
        }
        boolean zP = p();
        boolean zP2 = hzVar.p();
        if ((zP || zP2) && !(zP && zP2 && this.f1032b == hzVar.f1032b)) {
            return false;
        }
        boolean zQ = q();
        boolean zQ2 = hzVar.q();
        if ((zQ || zQ2) && !(zQ && zQ2 && this.f1041k.equals(hzVar.f1041k))) {
            return false;
        }
        boolean zR = r();
        boolean zR2 = hzVar.r();
        if ((zR || zR2) && !(zR && zR2 && this.f1042l.equals(hzVar.f1042l))) {
            return false;
        }
        boolean zS = s();
        boolean zS2 = hzVar.s();
        if ((zS || zS2) && !(zS && zS2 && this.f1022a == hzVar.f1022a)) {
            return false;
        }
        boolean zT = t();
        boolean zT2 = hzVar.t();
        if (zT || zT2) {
            return zT && zT2 && this.f1028a.equals(hzVar.f1028a);
        }
        return true;
    }

    public hz b(String str) {
        this.f1033c = str;
        return this;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        a();
        jfVar.a(f1021a);
        if (this.f1026a != null && m650a()) {
            jfVar.a(a);
            jfVar.a(this.f1026a);
            jfVar.b();
        }
        if (this.f1024a != null && b()) {
            jfVar.a(b);
            this.f1024a.b(jfVar);
            jfVar.b();
        }
        if (this.f1031b != null) {
            jfVar.a(c);
            jfVar.a(this.f1031b);
            jfVar.b();
        }
        if (this.f1033c != null) {
            jfVar.a(d);
            jfVar.a(this.f1033c);
            jfVar.b();
        }
        jfVar.a(e);
        jfVar.a(this.f1023a);
        jfVar.b();
        if (this.f1034d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1034d);
            jfVar.b();
        }
        if (this.f1035e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1035e);
            jfVar.b();
        }
        if (this.f1025a != null && h()) {
            jfVar.a(h);
            this.f1025a.b(jfVar);
            jfVar.b();
        }
        if (this.f1036f != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1036f);
            jfVar.b();
        }
        if (this.f1037g != null && j()) {
            jfVar.a(j);
            jfVar.a(this.f1037g);
            jfVar.b();
        }
        if (k()) {
            jfVar.a(k);
            jfVar.a(this.f1030a);
            jfVar.b();
        }
        if (this.f1038h != null && l()) {
            jfVar.a(l);
            jfVar.a(this.f1038h);
            jfVar.b();
        }
        if (this.f1039i != null && m()) {
            jfVar.a(m);
            jfVar.a(this.f1039i);
            jfVar.b();
        }
        if (this.f1040j != null && n()) {
            jfVar.a(n);
            jfVar.a(this.f1040j);
            jfVar.b();
        }
        if (o()) {
            jfVar.a(o);
            jfVar.a(this.f1029a);
            jfVar.b();
        }
        if (p()) {
            jfVar.a(p);
            jfVar.a(this.f1032b);
            jfVar.b();
        }
        if (this.f1041k != null && q()) {
            jfVar.a(q);
            jfVar.a(this.f1041k);
            jfVar.b();
        }
        if (this.f1042l != null && r()) {
            jfVar.a(r);
            jfVar.a(this.f1042l);
            jfVar.b();
        }
        if (s()) {
            jfVar.a(s);
            jfVar.mo760a(this.f1022a);
            jfVar.b();
        }
        if (this.f1028a != null && t()) {
            jfVar.a(t);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1028a.size()));
            for (Map.Entry<String, String> entry : this.f1028a.entrySet()) {
                jfVar.a(entry.getKey());
                jfVar.a(entry.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f1027a.set(1, z);
    }

    public boolean b() {
        return this.f1024a != null;
    }

    public hz c(String str) {
        this.f1034d = str;
        return this;
    }

    public void c(boolean z) {
        this.f1027a.set(2, z);
    }

    public boolean c() {
        return this.f1031b != null;
    }

    public hz d(String str) {
        this.f1035e = str;
        return this;
    }

    public void d(boolean z) {
        this.f1027a.set(3, z);
    }

    public boolean d() {
        return this.f1033c != null;
    }

    public void e(boolean z) {
        this.f1027a.set(4, z);
    }

    public boolean e() {
        return this.f1027a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof hz)) {
            return m651a((hz) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1034d != null;
    }

    public boolean g() {
        return this.f1035e != null;
    }

    public boolean h() {
        return this.f1025a != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1036f != null;
    }

    public boolean j() {
        return this.f1037g != null;
    }

    public boolean k() {
        return this.f1027a.get(1);
    }

    public boolean l() {
        return this.f1038h != null;
    }

    public boolean m() {
        return this.f1039i != null;
    }

    public boolean n() {
        return this.f1040j != null;
    }

    public boolean o() {
        return this.f1027a.get(2);
    }

    public boolean p() {
        return this.f1027a.get(3);
    }

    public boolean q() {
        return this.f1041k != null;
    }

    public boolean r() {
        return this.f1042l != null;
    }

    public boolean s() {
        return this.f1027a.get(4);
    }

    public boolean t() {
        return this.f1028a != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionAckMessage(");
        boolean z2 = false;
        if (m650a()) {
            sb.append("debug:");
            String str = this.f1026a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1024a;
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
        String str2 = this.f1031b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1033c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("messageTs:");
        sb.append(this.f1023a);
        if (f()) {
            sb.append(", ");
            sb.append("topic:");
            String str4 = this.f1034d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("aliasName:");
            String str5 = this.f1035e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("request:");
            im imVar = this.f1025a;
            if (imVar == null) {
                sb.append("null");
            } else {
                sb.append(imVar);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("packageName:");
            String str6 = this.f1036f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (j()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f1037g;
            if (str7 == null) {
                sb.append("null");
            } else {
                sb.append(str7);
            }
        }
        if (k()) {
            sb.append(", ");
            sb.append("isOnline:");
            sb.append(this.f1030a);
        }
        if (l()) {
            sb.append(", ");
            sb.append("regId:");
            String str8 = this.f1038h;
            if (str8 == null) {
                sb.append("null");
            } else {
                sb.append(str8);
            }
        }
        if (m()) {
            sb.append(", ");
            sb.append("callbackUrl:");
            String str9 = this.f1039i;
            if (str9 == null) {
                sb.append("null");
            } else {
                sb.append(str9);
            }
        }
        if (n()) {
            sb.append(", ");
            sb.append("userAccount:");
            String str10 = this.f1040j;
            if (str10 == null) {
                sb.append("null");
            } else {
                sb.append(str10);
            }
        }
        if (o()) {
            sb.append(", ");
            sb.append("deviceStatus:");
            sb.append((int) this.f1029a);
        }
        if (p()) {
            sb.append(", ");
            sb.append("geoMsgStatus:");
            sb.append((int) this.f1032b);
        }
        if (q()) {
            sb.append(", ");
            sb.append("imeiMd5:");
            String str11 = this.f1041k;
            if (str11 == null) {
                sb.append("null");
            } else {
                sb.append(str11);
            }
        }
        if (r()) {
            sb.append(", ");
            sb.append("deviceId:");
            String str12 = this.f1042l;
            if (str12 == null) {
                sb.append("null");
            } else {
                sb.append(str12);
            }
        }
        if (s()) {
            sb.append(", ");
            sb.append("passThrough:");
            sb.append(this.f1022a);
        }
        if (t()) {
            sb.append(", ");
            sb.append("extra:");
            Map<String, String> map = this.f1028a;
            if (map == null) {
                sb.append("null");
            } else {
                sb.append(map);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
