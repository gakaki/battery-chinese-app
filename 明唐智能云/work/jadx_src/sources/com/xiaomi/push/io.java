package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class io implements iu<io, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1202a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1203a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1204a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1205a = new BitSet(1);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1206b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1207c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1208d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1209e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1210f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f1211g;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1201a = new jk("XmPushActionSubscriptionResult");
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
    public int compareTo(io ioVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        int iA9;
        if (!getClass().equals(ioVar.getClass())) {
            return getClass().getName().compareTo(ioVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m721a()).compareTo(Boolean.valueOf(ioVar.m721a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m721a() && (iA9 = iv.a(this.f1204a, ioVar.f1204a)) != 0) {
            return iA9;
        }
        int iCompareTo2 = Boolean.valueOf(m723b()).compareTo(Boolean.valueOf(ioVar.m723b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m723b() && (iA8 = iv.a(this.f1203a, ioVar.f1203a)) != 0) {
            return iA8;
        }
        int iCompareTo3 = Boolean.valueOf(m724c()).compareTo(Boolean.valueOf(ioVar.m724c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m724c() && (iA7 = iv.a(this.f1206b, ioVar.f1206b)) != 0) {
            return iA7;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(ioVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA6 = iv.a(this.f1207c, ioVar.f1207c)) != 0) {
            return iA6;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(ioVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA5 = iv.a(this.f1202a, ioVar.f1202a)) != 0) {
            return iA5;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(ioVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA4 = iv.a(this.f1208d, ioVar.f1208d)) != 0) {
            return iA4;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(ioVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA3 = iv.a(this.f1209e, ioVar.f1209e)) != 0) {
            return iA3;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(ioVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA2 = iv.a(this.f1210f, ioVar.f1210f)) != 0) {
            return iA2;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(ioVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (!i() || (iA = iv.a(this.f1211g, ioVar.f1211g)) == 0) {
            return 0;
        }
        return iA;
    }

    public String a() {
        return this.f1206b;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m720a() throws jg {
        if (this.f1206b != null) {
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
            r3.m720a()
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
            r3.f1211g = r0
            goto L8e
        L2b:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1210f = r0
            goto L8e
        L36:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1209e = r0
            goto L8e
        L41:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1208d = r0
            goto L8e
        L4c:
            byte r1 = r0.a
            r2 = 10
            if (r1 != r2) goto L19
            long r0 = r4.mo750a()
            r3.f1202a = r0
            r0 = 1
            r3.a(r0)
            goto L8e
        L5d:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1207c = r0
            goto L8e
        L68:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1206b = r0
            goto L8e
        L73:
            byte r1 = r0.a
            r2 = 12
            if (r1 != r2) goto L19
            com.xiaomi.push.hy r0 = new com.xiaomi.push.hy
            r0.<init>()
            r3.f1203a = r0
            r0.a(r4)
            goto L8e
        L84:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r4.mo756a()
            r3.f1204a = r0
        L8e:
            r4.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.io.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1205a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m721a() {
        return this.f1204a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m722a(io ioVar) {
        if (ioVar == null) {
            return false;
        }
        boolean zM721a = m721a();
        boolean zM721a2 = ioVar.m721a();
        if ((zM721a || zM721a2) && !(zM721a && zM721a2 && this.f1204a.equals(ioVar.f1204a))) {
            return false;
        }
        boolean zM723b = m723b();
        boolean zM723b2 = ioVar.m723b();
        if ((zM723b || zM723b2) && !(zM723b && zM723b2 && this.f1203a.m649a(ioVar.f1203a))) {
            return false;
        }
        boolean zM724c = m724c();
        boolean zM724c2 = ioVar.m724c();
        if ((zM724c || zM724c2) && !(zM724c && zM724c2 && this.f1206b.equals(ioVar.f1206b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = ioVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1207c.equals(ioVar.f1207c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = ioVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1202a == ioVar.f1202a)) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = ioVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1208d.equals(ioVar.f1208d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = ioVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1209e.equals(ioVar.f1209e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = ioVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1210f.equals(ioVar.f1210f))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = ioVar.i();
        if (zI || zI2) {
            return zI && zI2 && this.f1211g.equals(ioVar.f1211g);
        }
        return true;
    }

    public String b() {
        return this.f1209e;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m720a();
        jfVar.a(f1201a);
        if (this.f1204a != null && m721a()) {
            jfVar.a(a);
            jfVar.a(this.f1204a);
            jfVar.b();
        }
        if (this.f1203a != null && m723b()) {
            jfVar.a(b);
            this.f1203a.b(jfVar);
            jfVar.b();
        }
        if (this.f1206b != null) {
            jfVar.a(c);
            jfVar.a(this.f1206b);
            jfVar.b();
        }
        if (this.f1207c != null && d()) {
            jfVar.a(d);
            jfVar.a(this.f1207c);
            jfVar.b();
        }
        if (e()) {
            jfVar.a(e);
            jfVar.a(this.f1202a);
            jfVar.b();
        }
        if (this.f1208d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1208d);
            jfVar.b();
        }
        if (this.f1209e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1209e);
            jfVar.b();
        }
        if (this.f1210f != null && h()) {
            jfVar.a(h);
            jfVar.a(this.f1210f);
            jfVar.b();
        }
        if (this.f1211g != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1211g);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m723b() {
        return this.f1203a != null;
    }

    public String c() {
        return this.f1211g;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m724c() {
        return this.f1206b != null;
    }

    public boolean d() {
        return this.f1207c != null;
    }

    public boolean e() {
        return this.f1205a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof io)) {
            return m722a((io) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1208d != null;
    }

    public boolean g() {
        return this.f1209e != null;
    }

    public boolean h() {
        return this.f1210f != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1211g != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionSubscriptionResult(");
        boolean z2 = false;
        if (m721a()) {
            sb.append("debug:");
            String str = this.f1204a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m723b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("target:");
            hy hyVar = this.f1203a;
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
        String str2 = this.f1206b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        if (d()) {
            sb.append(", ");
            sb.append("appId:");
            String str3 = this.f1207c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
        }
        if (e()) {
            sb.append(", ");
            sb.append("errorCode:");
            sb.append(this.f1202a);
        }
        if (f()) {
            sb.append(", ");
            sb.append("reason:");
            String str4 = this.f1208d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("topic:");
            String str5 = this.f1209e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("packageName:");
            String str6 = this.f1210f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("category:");
            String str7 = this.f1211g;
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
