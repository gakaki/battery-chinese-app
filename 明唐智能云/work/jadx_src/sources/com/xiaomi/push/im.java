package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class im implements iu<im, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hv f1179a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1180a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1181a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f1183a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1185b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1186c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1187d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1188e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1189f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1190g;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    public String f1191h;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1178a = new jk("XmPushActionSendMessage");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 11, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", (byte) 12, 8);
    private static final jc i = new jc("", (byte) 2, 9);
    private static final jc j = new jc("", com.umeng.analytics.pro.bz.k, 10);
    private static final jc k = new jc("", (byte) 11, 11);
    private static final jc l = new jc("", (byte) 11, 12);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1182a = new BitSet(1);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1184a = true;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(im imVar) {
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
        if (!getClass().equals(imVar.getClass())) {
            return getClass().getName().compareTo(imVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m711a()).compareTo(Boolean.valueOf(imVar.m711a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m711a() && (iA12 = iv.a(this.f1181a, imVar.f1181a)) != 0) {
            return iA12;
        }
        int iCompareTo2 = Boolean.valueOf(m713b()).compareTo(Boolean.valueOf(imVar.m713b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m713b() && (iA11 = iv.a(this.f1180a, imVar.f1180a)) != 0) {
            return iA11;
        }
        int iCompareTo3 = Boolean.valueOf(m714c()).compareTo(Boolean.valueOf(imVar.m714c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m714c() && (iA10 = iv.a(this.f1185b, imVar.f1185b)) != 0) {
            return iA10;
        }
        int iCompareTo4 = Boolean.valueOf(m715d()).compareTo(Boolean.valueOf(imVar.m715d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (m715d() && (iA9 = iv.a(this.f1186c, imVar.f1186c)) != 0) {
            return iA9;
        }
        int iCompareTo5 = Boolean.valueOf(m716e()).compareTo(Boolean.valueOf(imVar.m716e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (m716e() && (iA8 = iv.a(this.f1187d, imVar.f1187d)) != 0) {
            return iA8;
        }
        int iCompareTo6 = Boolean.valueOf(m717f()).compareTo(Boolean.valueOf(imVar.m717f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (m717f() && (iA7 = iv.a(this.f1188e, imVar.f1188e)) != 0) {
            return iA7;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(imVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA6 = iv.a(this.f1189f, imVar.f1189f)) != 0) {
            return iA6;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(imVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA5 = iv.a(this.f1179a, imVar.f1179a)) != 0) {
            return iA5;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(imVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA4 = iv.a(this.f1184a, imVar.f1184a)) != 0) {
            return iA4;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(imVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA3 = iv.a(this.f1183a, imVar.f1183a)) != 0) {
            return iA3;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(imVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (k() && (iA2 = iv.a(this.f1190g, imVar.f1190g)) != 0) {
            return iA2;
        }
        int iCompareTo12 = Boolean.valueOf(l()).compareTo(Boolean.valueOf(imVar.l()));
        if (iCompareTo12 != 0) {
            return iCompareTo12;
        }
        if (!l() || (iA = iv.a(this.f1191h, imVar.f1191h)) == 0) {
            return 0;
        }
        return iA;
    }

    public hv a() {
        return this.f1179a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m709a() {
        return this.f1185b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m710a() throws jg {
        if (this.f1185b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1186c != null) {
            return;
        }
        throw new jg("Required field 'appId' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:9:0x001c  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 250
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.im.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1182a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m711a() {
        return this.f1181a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m712a(im imVar) {
        if (imVar == null) {
            return false;
        }
        boolean zM711a = m711a();
        boolean zM711a2 = imVar.m711a();
        if ((zM711a || zM711a2) && !(zM711a && zM711a2 && this.f1181a.equals(imVar.f1181a))) {
            return false;
        }
        boolean zM713b = m713b();
        boolean zM713b2 = imVar.m713b();
        if ((zM713b || zM713b2) && !(zM713b && zM713b2 && this.f1180a.m649a(imVar.f1180a))) {
            return false;
        }
        boolean zM714c = m714c();
        boolean zM714c2 = imVar.m714c();
        if ((zM714c || zM714c2) && !(zM714c && zM714c2 && this.f1185b.equals(imVar.f1185b))) {
            return false;
        }
        boolean zM715d = m715d();
        boolean zM715d2 = imVar.m715d();
        if ((zM715d || zM715d2) && !(zM715d && zM715d2 && this.f1186c.equals(imVar.f1186c))) {
            return false;
        }
        boolean zM716e = m716e();
        boolean zM716e2 = imVar.m716e();
        if ((zM716e || zM716e2) && !(zM716e && zM716e2 && this.f1187d.equals(imVar.f1187d))) {
            return false;
        }
        boolean zM717f = m717f();
        boolean zM717f2 = imVar.m717f();
        if ((zM717f || zM717f2) && !(zM717f && zM717f2 && this.f1188e.equals(imVar.f1188e))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = imVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1189f.equals(imVar.f1189f))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = imVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1179a.m632a(imVar.f1179a))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = imVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1184a == imVar.f1184a)) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = imVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f1183a.equals(imVar.f1183a))) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = imVar.k();
        if ((zK || zK2) && !(zK && zK2 && this.f1190g.equals(imVar.f1190g))) {
            return false;
        }
        boolean zL = l();
        boolean zL2 = imVar.l();
        if (zL || zL2) {
            return zL && zL2 && this.f1191h.equals(imVar.f1191h);
        }
        return true;
    }

    public String b() {
        return this.f1186c;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m710a();
        jfVar.a(f1178a);
        if (this.f1181a != null && m711a()) {
            jfVar.a(a);
            jfVar.a(this.f1181a);
            jfVar.b();
        }
        if (this.f1180a != null && m713b()) {
            jfVar.a(b);
            this.f1180a.b(jfVar);
            jfVar.b();
        }
        if (this.f1185b != null) {
            jfVar.a(c);
            jfVar.a(this.f1185b);
            jfVar.b();
        }
        if (this.f1186c != null) {
            jfVar.a(d);
            jfVar.a(this.f1186c);
            jfVar.b();
        }
        if (this.f1187d != null && m716e()) {
            jfVar.a(e);
            jfVar.a(this.f1187d);
            jfVar.b();
        }
        if (this.f1188e != null && m717f()) {
            jfVar.a(f);
            jfVar.a(this.f1188e);
            jfVar.b();
        }
        if (this.f1189f != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1189f);
            jfVar.b();
        }
        if (this.f1179a != null && h()) {
            jfVar.a(h);
            this.f1179a.b(jfVar);
            jfVar.b();
        }
        if (i()) {
            jfVar.a(i);
            jfVar.a(this.f1184a);
            jfVar.b();
        }
        if (this.f1183a != null && j()) {
            jfVar.a(j);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1183a.size()));
            for (Map.Entry<String, String> entry : this.f1183a.entrySet()) {
                jfVar.a(entry.getKey());
                jfVar.a(entry.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        if (this.f1190g != null && k()) {
            jfVar.a(k);
            jfVar.a(this.f1190g);
            jfVar.b();
        }
        if (this.f1191h != null && l()) {
            jfVar.a(l);
            jfVar.a(this.f1191h);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m713b() {
        return this.f1180a != null;
    }

    public String c() {
        return this.f1188e;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m714c() {
        return this.f1185b != null;
    }

    public String d() {
        return this.f1189f;
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public boolean m715d() {
        return this.f1186c != null;
    }

    public String e() {
        return this.f1190g;
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    public boolean m716e() {
        return this.f1187d != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof im)) {
            return m712a((im) obj);
        }
        return false;
    }

    public String f() {
        return this.f1191h;
    }

    /* JADX INFO: renamed from: f, reason: collision with other method in class */
    public boolean m717f() {
        return this.f1188e != null;
    }

    public boolean g() {
        return this.f1189f != null;
    }

    public boolean h() {
        return this.f1179a != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1182a.get(0);
    }

    public boolean j() {
        return this.f1183a != null;
    }

    public boolean k() {
        return this.f1190g != null;
    }

    public boolean l() {
        return this.f1191h != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionSendMessage(");
        boolean z2 = false;
        if (m711a()) {
            sb.append("debug:");
            String str = this.f1181a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m713b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1180a;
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
        String str2 = this.f1185b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1186c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        if (m716e()) {
            sb.append(", ");
            sb.append("packageName:");
            String str4 = this.f1187d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (m717f()) {
            sb.append(", ");
            sb.append("topic:");
            String str5 = this.f1188e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("aliasName:");
            String str6 = this.f1189f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("message:");
            hv hvVar = this.f1179a;
            if (hvVar == null) {
                sb.append("null");
            } else {
                sb.append(hvVar);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("needAck:");
            sb.append(this.f1184a);
        }
        if (j()) {
            sb.append(", ");
            sb.append("params:");
            Map<String, String> map = this.f1183a;
            if (map == null) {
                sb.append("null");
            } else {
                sb.append(map);
            }
        }
        if (k()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f1190g;
            if (str7 == null) {
                sb.append("null");
            } else {
                sb.append(str7);
            }
        }
        if (l()) {
            sb.append(", ");
            sb.append("userAccount:");
            String str8 = this.f1191h;
            if (str8 == null) {
                sb.append("null");
            } else {
                sb.append(str8);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
