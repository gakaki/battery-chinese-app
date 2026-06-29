package com.xiaomi.push;

import java.io.Serializable;
import java.nio.ByteBuffer;
import java.util.BitSet;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class ii implements iu<ii, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1100a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1101a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1102a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public ByteBuffer f1103a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1104a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f1105a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1106a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1107b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public boolean f1108b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1109c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1110d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1111e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1112f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1113g;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    public String f1114h;

    /* JADX INFO: renamed from: i, reason: collision with other field name */
    public String f1115i;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1099a = new jk("XmPushActionNotification");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 2, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", com.umeng.analytics.pro.bz.k, 8);
    private static final jc i = new jc("", (byte) 11, 9);
    private static final jc j = new jc("", (byte) 11, 10);
    private static final jc k = new jc("", (byte) 11, 12);
    private static final jc l = new jc("", (byte) 11, 13);
    private static final jc m = new jc("", (byte) 11, 14);
    private static final jc n = new jc("", (byte) 10, 15);
    private static final jc o = new jc("", (byte) 2, 20);

    public ii() {
        this.f1104a = new BitSet(3);
        this.f1106a = true;
        this.f1108b = false;
    }

    public ii(String str, boolean z) {
        this();
        this.f1107b = str;
        this.f1106a = z;
        m689a(true);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ii iiVar) {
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
        if (!getClass().equals(iiVar.getClass())) {
            return getClass().getName().compareTo(iiVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m690a()).compareTo(Boolean.valueOf(iiVar.m690a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m690a() && (iA15 = iv.a(this.f1102a, iiVar.f1102a)) != 0) {
            return iA15;
        }
        int iCompareTo2 = Boolean.valueOf(m693b()).compareTo(Boolean.valueOf(iiVar.m693b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m693b() && (iA14 = iv.a(this.f1101a, iiVar.f1101a)) != 0) {
            return iA14;
        }
        int iCompareTo3 = Boolean.valueOf(m694c()).compareTo(Boolean.valueOf(iiVar.m694c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m694c() && (iA13 = iv.a(this.f1107b, iiVar.f1107b)) != 0) {
            return iA13;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(iiVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA12 = iv.a(this.f1109c, iiVar.f1109c)) != 0) {
            return iA12;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(iiVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA11 = iv.a(this.f1110d, iiVar.f1110d)) != 0) {
            return iA11;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(iiVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA10 = iv.a(this.f1106a, iiVar.f1106a)) != 0) {
            return iA10;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(iiVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA9 = iv.a(this.f1111e, iiVar.f1111e)) != 0) {
            return iA9;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(iiVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA8 = iv.a(this.f1105a, iiVar.f1105a)) != 0) {
            return iA8;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(iiVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA7 = iv.a(this.f1112f, iiVar.f1112f)) != 0) {
            return iA7;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(iiVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA6 = iv.a(this.f1113g, iiVar.f1113g)) != 0) {
            return iA6;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(iiVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (k() && (iA5 = iv.a(this.f1114h, iiVar.f1114h)) != 0) {
            return iA5;
        }
        int iCompareTo12 = Boolean.valueOf(l()).compareTo(Boolean.valueOf(iiVar.l()));
        if (iCompareTo12 != 0) {
            return iCompareTo12;
        }
        if (l() && (iA4 = iv.a(this.f1115i, iiVar.f1115i)) != 0) {
            return iA4;
        }
        int iCompareTo13 = Boolean.valueOf(m()).compareTo(Boolean.valueOf(iiVar.m()));
        if (iCompareTo13 != 0) {
            return iCompareTo13;
        }
        if (m() && (iA3 = iv.a(this.f1103a, iiVar.f1103a)) != 0) {
            return iA3;
        }
        int iCompareTo14 = Boolean.valueOf(n()).compareTo(Boolean.valueOf(iiVar.n()));
        if (iCompareTo14 != 0) {
            return iCompareTo14;
        }
        if (n() && (iA2 = iv.a(this.f1100a, iiVar.f1100a)) != 0) {
            return iA2;
        }
        int iCompareTo15 = Boolean.valueOf(o()).compareTo(Boolean.valueOf(iiVar.o()));
        if (iCompareTo15 != 0) {
            return iCompareTo15;
        }
        if (!o() || (iA = iv.a(this.f1108b, iiVar.f1108b)) == 0) {
            return 0;
        }
        return iA;
    }

    public hy a() {
        return this.f1101a;
    }

    public ii a(String str) {
        this.f1107b = str;
        return this;
    }

    public ii a(ByteBuffer byteBuffer) {
        this.f1103a = byteBuffer;
        return this;
    }

    public ii a(Map<String, String> map) {
        this.f1105a = map;
        return this;
    }

    public ii a(boolean z) {
        this.f1106a = z;
        m689a(true);
        return this;
    }

    public ii a(byte[] bArr) {
        a(ByteBuffer.wrap(bArr));
        return this;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m686a() {
        return this.f1107b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Map<String, String> m687a() {
        return this.f1105a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m688a() throws jg {
        if (this.f1107b != null) {
            return;
        }
        throw new jg("Required field 'id' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x003c  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 340
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.ii.a(com.xiaomi.push.jf):void");
    }

    public void a(String str, String str2) {
        if (this.f1105a == null) {
            this.f1105a = new HashMap();
        }
        this.f1105a.put(str, str2);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m689a(boolean z) {
        this.f1104a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m690a() {
        return this.f1102a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m691a(ii iiVar) {
        if (iiVar == null) {
            return false;
        }
        boolean zM690a = m690a();
        boolean zM690a2 = iiVar.m690a();
        if ((zM690a || zM690a2) && !(zM690a && zM690a2 && this.f1102a.equals(iiVar.f1102a))) {
            return false;
        }
        boolean zM693b = m693b();
        boolean zM693b2 = iiVar.m693b();
        if ((zM693b || zM693b2) && !(zM693b && zM693b2 && this.f1101a.m649a(iiVar.f1101a))) {
            return false;
        }
        boolean zM694c = m694c();
        boolean zM694c2 = iiVar.m694c();
        if ((zM694c || zM694c2) && !(zM694c && zM694c2 && this.f1107b.equals(iiVar.f1107b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = iiVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1109c.equals(iiVar.f1109c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = iiVar.e();
        if (((zE || zE2) && !(zE && zE2 && this.f1110d.equals(iiVar.f1110d))) || this.f1106a != iiVar.f1106a) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = iiVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1111e.equals(iiVar.f1111e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = iiVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1105a.equals(iiVar.f1105a))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = iiVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1112f.equals(iiVar.f1112f))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = iiVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f1113g.equals(iiVar.f1113g))) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = iiVar.k();
        if ((zK || zK2) && !(zK && zK2 && this.f1114h.equals(iiVar.f1114h))) {
            return false;
        }
        boolean zL = l();
        boolean zL2 = iiVar.l();
        if ((zL || zL2) && !(zL && zL2 && this.f1115i.equals(iiVar.f1115i))) {
            return false;
        }
        boolean zM = m();
        boolean zM2 = iiVar.m();
        if ((zM || zM2) && !(zM && zM2 && this.f1103a.equals(iiVar.f1103a))) {
            return false;
        }
        boolean zN = n();
        boolean zN2 = iiVar.n();
        if ((zN || zN2) && !(zN && zN2 && this.f1100a == iiVar.f1100a)) {
            return false;
        }
        boolean zO = o();
        boolean zO2 = iiVar.o();
        if (zO || zO2) {
            return zO && zO2 && this.f1108b == iiVar.f1108b;
        }
        return true;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public byte[] m692a() {
        a(iv.a(this.f1103a));
        return this.f1103a.array();
    }

    public ii b(String str) {
        this.f1109c = str;
        return this;
    }

    public String b() {
        return this.f1109c;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m688a();
        jfVar.a(f1099a);
        if (this.f1102a != null && m690a()) {
            jfVar.a(a);
            jfVar.a(this.f1102a);
            jfVar.b();
        }
        if (this.f1101a != null && m693b()) {
            jfVar.a(b);
            this.f1101a.b(jfVar);
            jfVar.b();
        }
        if (this.f1107b != null) {
            jfVar.a(c);
            jfVar.a(this.f1107b);
            jfVar.b();
        }
        if (this.f1109c != null && d()) {
            jfVar.a(d);
            jfVar.a(this.f1109c);
            jfVar.b();
        }
        if (this.f1110d != null && e()) {
            jfVar.a(e);
            jfVar.a(this.f1110d);
            jfVar.b();
        }
        jfVar.a(f);
        jfVar.a(this.f1106a);
        jfVar.b();
        if (this.f1111e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1111e);
            jfVar.b();
        }
        if (this.f1105a != null && h()) {
            jfVar.a(h);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1105a.size()));
            for (Map.Entry<String, String> entry : this.f1105a.entrySet()) {
                jfVar.a(entry.getKey());
                jfVar.a(entry.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        if (this.f1112f != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1112f);
            jfVar.b();
        }
        if (this.f1113g != null && j()) {
            jfVar.a(j);
            jfVar.a(this.f1113g);
            jfVar.b();
        }
        if (this.f1114h != null && k()) {
            jfVar.a(k);
            jfVar.a(this.f1114h);
            jfVar.b();
        }
        if (this.f1115i != null && l()) {
            jfVar.a(l);
            jfVar.a(this.f1115i);
            jfVar.b();
        }
        if (this.f1103a != null && m()) {
            jfVar.a(m);
            jfVar.a(this.f1103a);
            jfVar.b();
        }
        if (n()) {
            jfVar.a(n);
            jfVar.a(this.f1100a);
            jfVar.b();
        }
        if (o()) {
            jfVar.a(o);
            jfVar.a(this.f1108b);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f1104a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m693b() {
        return this.f1101a != null;
    }

    public ii c(String str) {
        this.f1110d = str;
        return this;
    }

    public String c() {
        return this.f1112f;
    }

    public void c(boolean z) {
        this.f1104a.set(2, z);
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m694c() {
        return this.f1107b != null;
    }

    public ii d(String str) {
        this.f1112f = str;
        return this;
    }

    public boolean d() {
        return this.f1109c != null;
    }

    public boolean e() {
        return this.f1110d != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof ii)) {
            return m691a((ii) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1104a.get(0);
    }

    public boolean g() {
        return this.f1111e != null;
    }

    public boolean h() {
        return this.f1105a != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1112f != null;
    }

    public boolean j() {
        return this.f1113g != null;
    }

    public boolean k() {
        return this.f1114h != null;
    }

    public boolean l() {
        return this.f1115i != null;
    }

    public boolean m() {
        return this.f1103a != null;
    }

    public boolean n() {
        return this.f1104a.get(1);
    }

    public boolean o() {
        return this.f1104a.get(2);
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionNotification(");
        boolean z2 = false;
        if (m690a()) {
            sb.append("debug:");
            String str = this.f1102a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m693b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1101a;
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
        String str2 = this.f1107b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        if (d()) {
            sb.append(", ");
            sb.append("appId:");
            String str3 = this.f1109c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
        }
        if (e()) {
            sb.append(", ");
            sb.append("type:");
            String str4 = this.f1110d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        sb.append(", ");
        sb.append("requireAck:");
        sb.append(this.f1106a);
        if (g()) {
            sb.append(", ");
            sb.append("payload:");
            String str5 = this.f1111e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("extra:");
            Map<String, String> map = this.f1105a;
            if (map == null) {
                sb.append("null");
            } else {
                sb.append(map);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("packageName:");
            String str6 = this.f1112f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (j()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f1113g;
            if (str7 == null) {
                sb.append("null");
            } else {
                sb.append(str7);
            }
        }
        if (k()) {
            sb.append(", ");
            sb.append("regId:");
            String str8 = this.f1114h;
            if (str8 == null) {
                sb.append("null");
            } else {
                sb.append(str8);
            }
        }
        if (l()) {
            sb.append(", ");
            sb.append("aliasName:");
            String str9 = this.f1115i;
            if (str9 == null) {
                sb.append("null");
            } else {
                sb.append(str9);
            }
        }
        if (m()) {
            sb.append(", ");
            sb.append("binaryExtra:");
            ByteBuffer byteBuffer = this.f1103a;
            if (byteBuffer == null) {
                sb.append("null");
            } else {
                iv.a(byteBuffer, sb);
            }
        }
        if (n()) {
            sb.append(", ");
            sb.append("createdTs:");
            sb.append(this.f1100a);
        }
        if (o()) {
            sb.append(", ");
            sb.append("alreadyLogClickInXmq:");
            sb.append(this.f1108b);
        }
        sb.append(")");
        return sb.toString();
    }
}
