package com.xiaomi.push;

import java.io.Serializable;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ir implements iu<ir, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1238a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1239a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<String> f1240a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1241b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1242c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1243d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1244e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1245f;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1237a = new jk("XmPushActionUnSubscription");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 11, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", com.umeng.analytics.pro.bz.m, 8);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ir irVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        if (!getClass().equals(irVar.getClass())) {
            return getClass().getName().compareTo(irVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m730a()).compareTo(Boolean.valueOf(irVar.m730a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m730a() && (iA8 = iv.a(this.f1239a, irVar.f1239a)) != 0) {
            return iA8;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(irVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA7 = iv.a(this.f1238a, irVar.f1238a)) != 0) {
            return iA7;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(irVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA6 = iv.a(this.f1241b, irVar.f1241b)) != 0) {
            return iA6;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(irVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA5 = iv.a(this.f1242c, irVar.f1242c)) != 0) {
            return iA5;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(irVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA4 = iv.a(this.f1243d, irVar.f1243d)) != 0) {
            return iA4;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(irVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA3 = iv.a(this.f1244e, irVar.f1244e)) != 0) {
            return iA3;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(irVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA2 = iv.a(this.f1245f, irVar.f1245f)) != 0) {
            return iA2;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(irVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (!h() || (iA = iv.a(this.f1240a, irVar.f1240a)) == 0) {
            return 0;
        }
        return iA;
    }

    public ir a(String str) {
        this.f1241b = str;
        return this;
    }

    public void a() throws jg {
        if (this.f1241b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1242c == null) {
            throw new jg("Required field 'appId' was not present! Struct: " + toString());
        }
        if (this.f1243d != null) {
            return;
        }
        throw new jg("Required field 'topic' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0019  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r5) throws com.xiaomi.push.jg {
        /*
            r4 = this;
            r5.mo755a()
        L3:
            com.xiaomi.push.jc r0 = r5.mo751a()
            byte r1 = r0.a
            if (r1 != 0) goto L12
            r5.f()
            r4.a()
            return
        L12:
            short r1 = r0.f1270a
            r2 = 11
            switch(r1) {
                case 1: goto L90;
                case 2: goto L7f;
                case 3: goto L74;
                case 4: goto L69;
                case 5: goto L5e;
                case 6: goto L53;
                case 7: goto L48;
                case 8: goto L20;
                default: goto L19;
            }
        L19:
            byte r0 = r0.a
            com.xiaomi.push.ji.a(r5, r0)
            goto L9a
        L20:
            byte r1 = r0.a
            r2 = 15
            if (r1 != r2) goto L19
            com.xiaomi.push.jd r0 = r5.mo752a()
            java.util.ArrayList r1 = new java.util.ArrayList
            int r2 = r0.f1271a
            r1.<init>(r2)
            r4.f1240a = r1
            r1 = 0
        L34:
            int r2 = r0.f1271a
            if (r1 >= r2) goto L44
            java.lang.String r2 = r5.mo756a()
            java.util.List<java.lang.String> r3 = r4.f1240a
            r3.add(r2)
            int r1 = r1 + 1
            goto L34
        L44:
            r5.i()
            goto L9a
        L48:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1245f = r0
            goto L9a
        L53:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1244e = r0
            goto L9a
        L5e:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1243d = r0
            goto L9a
        L69:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1242c = r0
            goto L9a
        L74:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1241b = r0
            goto L9a
        L7f:
            byte r1 = r0.a
            r2 = 12
            if (r1 != r2) goto L19
            com.xiaomi.push.hy r0 = new com.xiaomi.push.hy
            r0.<init>()
            r4.f1238a = r0
            r0.a(r5)
            goto L9a
        L90:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1239a = r0
        L9a:
            r5.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.ir.a(com.xiaomi.push.jf):void");
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m730a() {
        return this.f1239a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m731a(ir irVar) {
        if (irVar == null) {
            return false;
        }
        boolean zM730a = m730a();
        boolean zM730a2 = irVar.m730a();
        if ((zM730a || zM730a2) && !(zM730a && zM730a2 && this.f1239a.equals(irVar.f1239a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = irVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f1238a.m649a(irVar.f1238a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = irVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1241b.equals(irVar.f1241b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = irVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1242c.equals(irVar.f1242c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = irVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1243d.equals(irVar.f1243d))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = irVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1244e.equals(irVar.f1244e))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = irVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1245f.equals(irVar.f1245f))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = irVar.h();
        if (zH || zH2) {
            return zH && zH2 && this.f1240a.equals(irVar.f1240a);
        }
        return true;
    }

    public ir b(String str) {
        this.f1242c = str;
        return this;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        a();
        jfVar.a(f1237a);
        if (this.f1239a != null && m730a()) {
            jfVar.a(a);
            jfVar.a(this.f1239a);
            jfVar.b();
        }
        if (this.f1238a != null && b()) {
            jfVar.a(b);
            this.f1238a.b(jfVar);
            jfVar.b();
        }
        if (this.f1241b != null) {
            jfVar.a(c);
            jfVar.a(this.f1241b);
            jfVar.b();
        }
        if (this.f1242c != null) {
            jfVar.a(d);
            jfVar.a(this.f1242c);
            jfVar.b();
        }
        if (this.f1243d != null) {
            jfVar.a(e);
            jfVar.a(this.f1243d);
            jfVar.b();
        }
        if (this.f1244e != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1244e);
            jfVar.b();
        }
        if (this.f1245f != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1245f);
            jfVar.b();
        }
        if (this.f1240a != null && h()) {
            jfVar.a(h);
            jfVar.a(new jd((byte) 11, this.f1240a.size()));
            Iterator<String> it = this.f1240a.iterator();
            while (it.hasNext()) {
                jfVar.a(it.next());
            }
            jfVar.e();
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public boolean b() {
        return this.f1238a != null;
    }

    public ir c(String str) {
        this.f1243d = str;
        return this;
    }

    public boolean c() {
        return this.f1241b != null;
    }

    public ir d(String str) {
        this.f1244e = str;
        return this;
    }

    public boolean d() {
        return this.f1242c != null;
    }

    public ir e(String str) {
        this.f1245f = str;
        return this;
    }

    public boolean e() {
        return this.f1243d != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof ir)) {
            return m731a((ir) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1244e != null;
    }

    public boolean g() {
        return this.f1245f != null;
    }

    public boolean h() {
        return this.f1240a != null;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionUnSubscription(");
        boolean z2 = false;
        if (m730a()) {
            sb.append("debug:");
            String str = this.f1239a;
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
            hy hyVar = this.f1238a;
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
        String str2 = this.f1241b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1242c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("topic:");
        String str4 = this.f1243d;
        if (str4 == null) {
            sb.append("null");
        } else {
            sb.append(str4);
        }
        if (f()) {
            sb.append(", ");
            sb.append("packageName:");
            String str5 = this.f1244e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("category:");
            String str6 = this.f1245f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("aliases:");
            List<String> list = this.f1240a;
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
