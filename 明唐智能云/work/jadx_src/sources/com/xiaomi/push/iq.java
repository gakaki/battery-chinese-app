package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class iq implements iu<iq, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1227a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1228a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1229a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1230a = new BitSet(3);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public long f1231b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1232b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public long f1233c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1234c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1235d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1236e;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1226a = new jk("XmPushActionUnRegistrationResult");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 10, 6);
    private static final jc f = new jc("", (byte) 11, 7);
    private static final jc g = new jc("", (byte) 11, 8);
    private static final jc h = new jc("", (byte) 10, 9);
    private static final jc i = new jc("", (byte) 10, 10);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(iq iqVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        int iA9;
        if (!getClass().equals(iqVar.getClass())) {
            return getClass().getName().compareTo(iqVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m728a()).compareTo(Boolean.valueOf(iqVar.m728a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m728a() && (iA9 = iv.a(this.f1229a, iqVar.f1229a)) != 0) {
            return iA9;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(iqVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA8 = iv.a(this.f1228a, iqVar.f1228a)) != 0) {
            return iA8;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(iqVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA7 = iv.a(this.f1232b, iqVar.f1232b)) != 0) {
            return iA7;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(iqVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA6 = iv.a(this.f1234c, iqVar.f1234c)) != 0) {
            return iA6;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(iqVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA5 = iv.a(this.f1227a, iqVar.f1227a)) != 0) {
            return iA5;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(iqVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA4 = iv.a(this.f1235d, iqVar.f1235d)) != 0) {
            return iA4;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(iqVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA3 = iv.a(this.f1236e, iqVar.f1236e)) != 0) {
            return iA3;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(iqVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA2 = iv.a(this.f1231b, iqVar.f1231b)) != 0) {
            return iA2;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(iqVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (!i() || (iA = iv.a(this.f1233c, iqVar.f1233c)) == 0) {
            return 0;
        }
        return iA;
    }

    public String a() {
        return this.f1236e;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m727a() throws jg {
        if (this.f1232b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1234c != null) {
            return;
        }
        throw new jg("Required field 'appId' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x003d  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 210
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.iq.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1230a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m728a() {
        return this.f1229a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m729a(iq iqVar) {
        if (iqVar == null) {
            return false;
        }
        boolean zM728a = m728a();
        boolean zM728a2 = iqVar.m728a();
        if ((zM728a || zM728a2) && !(zM728a && zM728a2 && this.f1229a.equals(iqVar.f1229a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = iqVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f1228a.m649a(iqVar.f1228a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = iqVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1232b.equals(iqVar.f1232b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = iqVar.d();
        if (((zD || zD2) && !(zD && zD2 && this.f1234c.equals(iqVar.f1234c))) || this.f1227a != iqVar.f1227a) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = iqVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1235d.equals(iqVar.f1235d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = iqVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1236e.equals(iqVar.f1236e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = iqVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1231b == iqVar.f1231b)) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = iqVar.i();
        if (zI || zI2) {
            return zI && zI2 && this.f1233c == iqVar.f1233c;
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m727a();
        jfVar.a(f1226a);
        if (this.f1229a != null && m728a()) {
            jfVar.a(a);
            jfVar.a(this.f1229a);
            jfVar.b();
        }
        if (this.f1228a != null && b()) {
            jfVar.a(b);
            this.f1228a.b(jfVar);
            jfVar.b();
        }
        if (this.f1232b != null) {
            jfVar.a(c);
            jfVar.a(this.f1232b);
            jfVar.b();
        }
        if (this.f1234c != null) {
            jfVar.a(d);
            jfVar.a(this.f1234c);
            jfVar.b();
        }
        jfVar.a(e);
        jfVar.a(this.f1227a);
        jfVar.b();
        if (this.f1235d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1235d);
            jfVar.b();
        }
        if (this.f1236e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1236e);
            jfVar.b();
        }
        if (h()) {
            jfVar.a(h);
            jfVar.a(this.f1231b);
            jfVar.b();
        }
        if (i()) {
            jfVar.a(i);
            jfVar.a(this.f1233c);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f1230a.set(1, z);
    }

    public boolean b() {
        return this.f1228a != null;
    }

    public void c(boolean z) {
        this.f1230a.set(2, z);
    }

    public boolean c() {
        return this.f1232b != null;
    }

    public boolean d() {
        return this.f1234c != null;
    }

    public boolean e() {
        return this.f1230a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof iq)) {
            return m729a((iq) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1235d != null;
    }

    public boolean g() {
        return this.f1236e != null;
    }

    public boolean h() {
        return this.f1230a.get(1);
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1230a.get(2);
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionUnRegistrationResult(");
        boolean z2 = false;
        if (m728a()) {
            sb.append("debug:");
            String str = this.f1229a;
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
            hy hyVar = this.f1228a;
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
        String str2 = this.f1232b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1234c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("errorCode:");
        sb.append(this.f1227a);
        if (f()) {
            sb.append(", ");
            sb.append("reason:");
            String str4 = this.f1235d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("packageName:");
            String str5 = this.f1236e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("unRegisteredAt:");
            sb.append(this.f1231b);
        }
        if (i()) {
            sb.append(", ");
            sb.append("costTime:");
            sb.append(this.f1233c);
        }
        sb.append(")");
        return sb.toString();
    }
}
