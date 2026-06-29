package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class ia implements iu<ia, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1045a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1046a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f1048a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1049b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1050c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1051d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1052e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1053f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1054g;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1043a = new jk("XmPushActionAckNotification");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 10, 7);
    private static final jc g = new jc("", (byte) 11, 8);
    private static final jc h = new jc("", com.umeng.analytics.pro.bz.k, 9);
    private static final jc i = new jc("", (byte) 11, 10);
    private static final jc j = new jc("", (byte) 11, 11);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1047a = new BitSet(1);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1044a = 0;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ia iaVar) {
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
        if (!getClass().equals(iaVar.getClass())) {
            return getClass().getName().compareTo(iaVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m654a()).compareTo(Boolean.valueOf(iaVar.m654a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m654a() && (iA10 = iv.a(this.f1046a, iaVar.f1046a)) != 0) {
            return iA10;
        }
        int iCompareTo2 = Boolean.valueOf(m656b()).compareTo(Boolean.valueOf(iaVar.m656b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m656b() && (iA9 = iv.a(this.f1045a, iaVar.f1045a)) != 0) {
            return iA9;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(iaVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA8 = iv.a(this.f1049b, iaVar.f1049b)) != 0) {
            return iA8;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(iaVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA7 = iv.a(this.f1050c, iaVar.f1050c)) != 0) {
            return iA7;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(iaVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA6 = iv.a(this.f1051d, iaVar.f1051d)) != 0) {
            return iA6;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(iaVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA5 = iv.a(this.f1044a, iaVar.f1044a)) != 0) {
            return iA5;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(iaVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA4 = iv.a(this.f1052e, iaVar.f1052e)) != 0) {
            return iA4;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(iaVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA3 = iv.a(this.f1048a, iaVar.f1048a)) != 0) {
            return iA3;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(iaVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA2 = iv.a(this.f1053f, iaVar.f1053f)) != 0) {
            return iA2;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(iaVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (!j() || (iA = iv.a(this.f1054g, iaVar.f1054g)) == 0) {
            return 0;
        }
        return iA;
    }

    public ia a(long j2) {
        this.f1044a = j2;
        a(true);
        return this;
    }

    public ia a(hy hyVar) {
        this.f1045a = hyVar;
        return this;
    }

    public ia a(String str) {
        this.f1049b = str;
        return this;
    }

    public String a() {
        return this.f1049b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Map<String, String> m652a() {
        return this.f1048a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m653a() throws jg {
        if (this.f1049b != null) {
            return;
        }
        throw new jg("Required field 'id' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0019  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 222
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.ia.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1047a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m654a() {
        return this.f1046a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m655a(ia iaVar) {
        if (iaVar == null) {
            return false;
        }
        boolean zM654a = m654a();
        boolean zM654a2 = iaVar.m654a();
        if ((zM654a || zM654a2) && !(zM654a && zM654a2 && this.f1046a.equals(iaVar.f1046a))) {
            return false;
        }
        boolean zM656b = m656b();
        boolean zM656b2 = iaVar.m656b();
        if ((zM656b || zM656b2) && !(zM656b && zM656b2 && this.f1045a.m649a(iaVar.f1045a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = iaVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1049b.equals(iaVar.f1049b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = iaVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1050c.equals(iaVar.f1050c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = iaVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1051d.equals(iaVar.f1051d))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = iaVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1044a == iaVar.f1044a)) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = iaVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1052e.equals(iaVar.f1052e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = iaVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1048a.equals(iaVar.f1048a))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = iaVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1053f.equals(iaVar.f1053f))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = iaVar.j();
        if (zJ || zJ2) {
            return zJ && zJ2 && this.f1054g.equals(iaVar.f1054g);
        }
        return true;
    }

    public ia b(String str) {
        this.f1050c = str;
        return this;
    }

    public String b() {
        return this.f1051d;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m653a();
        jfVar.a(f1043a);
        if (this.f1046a != null && m654a()) {
            jfVar.a(a);
            jfVar.a(this.f1046a);
            jfVar.b();
        }
        if (this.f1045a != null && m656b()) {
            jfVar.a(b);
            this.f1045a.b(jfVar);
            jfVar.b();
        }
        if (this.f1049b != null) {
            jfVar.a(c);
            jfVar.a(this.f1049b);
            jfVar.b();
        }
        if (this.f1050c != null && d()) {
            jfVar.a(d);
            jfVar.a(this.f1050c);
            jfVar.b();
        }
        if (this.f1051d != null && e()) {
            jfVar.a(e);
            jfVar.a(this.f1051d);
            jfVar.b();
        }
        if (f()) {
            jfVar.a(f);
            jfVar.a(this.f1044a);
            jfVar.b();
        }
        if (this.f1052e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1052e);
            jfVar.b();
        }
        if (this.f1048a != null && h()) {
            jfVar.a(h);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1048a.size()));
            for (Map.Entry<String, String> entry : this.f1048a.entrySet()) {
                jfVar.a(entry.getKey());
                jfVar.a(entry.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        if (this.f1053f != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1053f);
            jfVar.b();
        }
        if (this.f1054g != null && j()) {
            jfVar.a(j);
            jfVar.a(this.f1054g);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m656b() {
        return this.f1045a != null;
    }

    public ia c(String str) {
        this.f1051d = str;
        return this;
    }

    public boolean c() {
        return this.f1049b != null;
    }

    public ia d(String str) {
        this.f1052e = str;
        return this;
    }

    public boolean d() {
        return this.f1050c != null;
    }

    public ia e(String str) {
        this.f1053f = str;
        return this;
    }

    public boolean e() {
        return this.f1051d != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof ia)) {
            return m655a((ia) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1047a.get(0);
    }

    public boolean g() {
        return this.f1052e != null;
    }

    public boolean h() {
        return this.f1048a != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1053f != null;
    }

    public boolean j() {
        return this.f1054g != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionAckNotification(");
        boolean z2 = false;
        if (m654a()) {
            sb.append("debug:");
            String str = this.f1046a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m656b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1045a;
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
        String str2 = this.f1049b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        if (d()) {
            sb.append(", ");
            sb.append("appId:");
            String str3 = this.f1050c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
        }
        if (e()) {
            sb.append(", ");
            sb.append("type:");
            String str4 = this.f1051d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (f()) {
            sb.append(", ");
            sb.append("errorCode:");
            sb.append(this.f1044a);
        }
        if (g()) {
            sb.append(", ");
            sb.append("reason:");
            String str5 = this.f1052e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("extra:");
            Map<String, String> map = this.f1048a;
            if (map == null) {
                sb.append("null");
            } else {
                sb.append(map);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("packageName:");
            String str6 = this.f1053f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (j()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f1054g;
            if (str7 == null) {
                sb.append("null");
            } else {
                sb.append(str7);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
