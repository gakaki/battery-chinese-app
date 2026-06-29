package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class is implements iu<is, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1247a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1248a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1249a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1250a = new BitSet(1);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1251b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1252c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1253d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1254e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1255f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1256g;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1246a = new jk("XmPushActionUnSubscriptionResult");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 10, 6);
    private static final jc f = new jc("", (byte) 11, 7);
    private static final jc g = new jc("", (byte) 11, 8);
    private static final jc h = new jc("", (byte) 11, 9);
    private static final jc i = new jc("", (byte) 11, 10);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(is isVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        int iA9;
        if (!getClass().equals(isVar.getClass())) {
            return getClass().getName().compareTo(isVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m733a()).compareTo(Boolean.valueOf(isVar.m733a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m733a() && (iA9 = iv.a(this.f1249a, isVar.f1249a)) != 0) {
            return iA9;
        }
        int iCompareTo2 = Boolean.valueOf(m735b()).compareTo(Boolean.valueOf(isVar.m735b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m735b() && (iA8 = iv.a(this.f1248a, isVar.f1248a)) != 0) {
            return iA8;
        }
        int iCompareTo3 = Boolean.valueOf(m736c()).compareTo(Boolean.valueOf(isVar.m736c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m736c() && (iA7 = iv.a(this.f1251b, isVar.f1251b)) != 0) {
            return iA7;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(isVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA6 = iv.a(this.f1252c, isVar.f1252c)) != 0) {
            return iA6;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(isVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA5 = iv.a(this.f1247a, isVar.f1247a)) != 0) {
            return iA5;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(isVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA4 = iv.a(this.f1253d, isVar.f1253d)) != 0) {
            return iA4;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(isVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA3 = iv.a(this.f1254e, isVar.f1254e)) != 0) {
            return iA3;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(isVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA2 = iv.a(this.f1255f, isVar.f1255f)) != 0) {
            return iA2;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(isVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (!i() || (iA = iv.a(this.f1256g, isVar.f1256g)) == 0) {
            return 0;
        }
        return iA;
    }

    public String a() {
        return this.f1251b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m732a() throws jg {
        if (this.f1251b != null) {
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
    public void a(com.xiaomi.push.jf r4) throws com.xiaomi.push.jg {
        /*
            r3 = this;
            r4.mo755a()
        L3:
            com.xiaomi.push.jc r0 = r4.mo751a()
            byte r1 = r0.a
            if (r1 != 0) goto L12
            r4.f()
            r3.m732a()
            return
        L12:
            short r1 = r0.f1270a
            r2 = 11
            switch(r1) {
                case 1: goto L84;
                case 2: goto L73;
                case 3: goto L68;
                case 4: goto L5d;
                case 5: goto L19;
                case 6: goto L4c;
                case 7: goto L41;
                case 8: goto L36;
                case 9: goto L2b;
                case 10: goto L20;
                default: goto L19;
            }
        L19:
            byte r0 = r0.a
            com.xiaomi.push.ji.a(r4, r0)
            goto L8e
        L20:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1256g = r0
            goto L8e
        L2b:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1255f = r0
            goto L8e
        L36:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1254e = r0
            goto L8e
        L41:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1253d = r0
            goto L8e
        L4c:
            byte r1 = r0.a
            r2 = 10
            if (r1 != r2) goto L19
            long r0 = r4.mo750a()
            r3.f1247a = r0
            r0 = 1
            r3.a(r0)
            goto L8e
        L5d:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1252c = r0
            goto L8e
        L68:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1251b = r0
            goto L8e
        L73:
            byte r1 = r0.a
            r2 = 12
            if (r1 != r2) goto L19
            com.xiaomi.push.hy r0 = new com.xiaomi.push.hy
            r0.<init>()
            r3.f1248a = r0
            r0.a(r4)
            goto L8e
        L84:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1249a = r0
        L8e:
            r4.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.is.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1250a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m733a() {
        return this.f1249a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m734a(is isVar) {
        if (isVar == null) {
            return false;
        }
        boolean zM733a = m733a();
        boolean zM733a2 = isVar.m733a();
        if ((zM733a || zM733a2) && !(zM733a && zM733a2 && this.f1249a.equals(isVar.f1249a))) {
            return false;
        }
        boolean zM735b = m735b();
        boolean zM735b2 = isVar.m735b();
        if ((zM735b || zM735b2) && !(zM735b && zM735b2 && this.f1248a.m649a(isVar.f1248a))) {
            return false;
        }
        boolean zM736c = m736c();
        boolean zM736c2 = isVar.m736c();
        if ((zM736c || zM736c2) && !(zM736c && zM736c2 && this.f1251b.equals(isVar.f1251b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = isVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1252c.equals(isVar.f1252c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = isVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1247a == isVar.f1247a)) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = isVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1253d.equals(isVar.f1253d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = isVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1254e.equals(isVar.f1254e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = isVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1255f.equals(isVar.f1255f))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = isVar.i();
        if (zI || zI2) {
            return zI && zI2 && this.f1256g.equals(isVar.f1256g);
        }
        return true;
    }

    public String b() {
        return this.f1254e;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m732a();
        jfVar.a(f1246a);
        if (this.f1249a != null && m733a()) {
            jfVar.a(a);
            jfVar.a(this.f1249a);
            jfVar.b();
        }
        if (this.f1248a != null && m735b()) {
            jfVar.a(b);
            this.f1248a.b(jfVar);
            jfVar.b();
        }
        if (this.f1251b != null) {
            jfVar.a(c);
            jfVar.a(this.f1251b);
            jfVar.b();
        }
        if (this.f1252c != null && d()) {
            jfVar.a(d);
            jfVar.a(this.f1252c);
            jfVar.b();
        }
        if (e()) {
            jfVar.a(e);
            jfVar.a(this.f1247a);
            jfVar.b();
        }
        if (this.f1253d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1253d);
            jfVar.b();
        }
        if (this.f1254e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1254e);
            jfVar.b();
        }
        if (this.f1255f != null && h()) {
            jfVar.a(h);
            jfVar.a(this.f1255f);
            jfVar.b();
        }
        if (this.f1256g != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1256g);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m735b() {
        return this.f1248a != null;
    }

    public String c() {
        return this.f1256g;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m736c() {
        return this.f1251b != null;
    }

    public boolean d() {
        return this.f1252c != null;
    }

    public boolean e() {
        return this.f1250a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof is)) {
            return m734a((is) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1253d != null;
    }

    public boolean g() {
        return this.f1254e != null;
    }

    public boolean h() {
        return this.f1255f != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1256g != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionUnSubscriptionResult(");
        boolean z2 = false;
        if (m733a()) {
            sb.append("debug:");
            String str = this.f1249a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m735b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1248a;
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
        String str2 = this.f1251b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        if (d()) {
            sb.append(", ");
            sb.append("appId:");
            String str3 = this.f1252c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
        }
        if (e()) {
            sb.append(", ");
            sb.append("errorCode:");
            sb.append(this.f1247a);
        }
        if (f()) {
            sb.append(", ");
            sb.append("reason:");
            String str4 = this.f1253d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("topic:");
            String str5 = this.f1254e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("packageName:");
            String str6 = this.f1255f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f1256g;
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
