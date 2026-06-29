package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class fa implements iu<fa, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public byte f798a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public int f799a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f800a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f801a = new BitSet(6);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public int f802b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f803b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public int f804c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f805c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public int f806d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f807d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public int f808e;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f797a = new jk("StatsEvent");
    private static final jc a = new jc("", (byte) 3, 1);
    private static final jc b = new jc("", (byte) 8, 2);
    private static final jc c = new jc("", (byte) 8, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 8, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", (byte) 11, 8);
    private static final jc i = new jc("", (byte) 8, 9);
    private static final jc j = new jc("", (byte) 8, 10);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(fa faVar) {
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
        if (!getClass().equals(faVar.getClass())) {
            return getClass().getName().compareTo(faVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m523a()).compareTo(Boolean.valueOf(faVar.m523a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m523a() && (iA10 = iv.a(this.f798a, faVar.f798a)) != 0) {
            return iA10;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(faVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA9 = iv.a(this.f799a, faVar.f799a)) != 0) {
            return iA9;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(faVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA8 = iv.a(this.f802b, faVar.f802b)) != 0) {
            return iA8;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(faVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA7 = iv.a(this.f800a, faVar.f800a)) != 0) {
            return iA7;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(faVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA6 = iv.a(this.f803b, faVar.f803b)) != 0) {
            return iA6;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(faVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA5 = iv.a(this.f804c, faVar.f804c)) != 0) {
            return iA5;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(faVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA4 = iv.a(this.f805c, faVar.f805c)) != 0) {
            return iA4;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(faVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA3 = iv.a(this.f807d, faVar.f807d)) != 0) {
            return iA3;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(faVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA2 = iv.a(this.f806d, faVar.f806d)) != 0) {
            return iA2;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(faVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (!j() || (iA = iv.a(this.f808e, faVar.f808e)) == 0) {
            return 0;
        }
        return iA;
    }

    public fa a(byte b2) {
        this.f798a = b2;
        a(true);
        return this;
    }

    public fa a(int i2) {
        this.f799a = i2;
        b(true);
        return this;
    }

    public fa a(String str) {
        this.f800a = str;
        return this;
    }

    public void a() throws jg {
        if (this.f800a != null) {
            return;
        }
        throw new jg("Required field 'connpt' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:21:0x007f  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 292
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.fa.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f801a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m523a() {
        return this.f801a.get(0);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m524a(fa faVar) {
        if (faVar == null || this.f798a != faVar.f798a || this.f799a != faVar.f799a || this.f802b != faVar.f802b) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = faVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f800a.equals(faVar.f800a))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = faVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f803b.equals(faVar.f803b))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = faVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f804c == faVar.f804c)) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = faVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f805c.equals(faVar.f805c))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = faVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f807d.equals(faVar.f807d))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = faVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f806d == faVar.f806d)) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = faVar.j();
        if (zJ || zJ2) {
            return zJ && zJ2 && this.f808e == faVar.f808e;
        }
        return true;
    }

    public fa b(int i2) {
        this.f802b = i2;
        c(true);
        return this;
    }

    public fa b(String str) {
        this.f803b = str;
        return this;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) {
        a();
        jfVar.a(f797a);
        jfVar.a(a);
        jfVar.a(this.f798a);
        jfVar.b();
        jfVar.a(b);
        jfVar.mo760a(this.f799a);
        jfVar.b();
        jfVar.a(c);
        jfVar.mo760a(this.f802b);
        jfVar.b();
        if (this.f800a != null) {
            jfVar.a(d);
            jfVar.a(this.f800a);
            jfVar.b();
        }
        if (this.f803b != null && e()) {
            jfVar.a(e);
            jfVar.a(this.f803b);
            jfVar.b();
        }
        if (f()) {
            jfVar.a(f);
            jfVar.mo760a(this.f804c);
            jfVar.b();
        }
        if (this.f805c != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f805c);
            jfVar.b();
        }
        if (this.f807d != null && h()) {
            jfVar.a(h);
            jfVar.a(this.f807d);
            jfVar.b();
        }
        if (i()) {
            jfVar.a(i);
            jfVar.mo760a(this.f806d);
            jfVar.b();
        }
        if (j()) {
            jfVar.a(j);
            jfVar.mo760a(this.f808e);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f801a.set(1, z);
    }

    public boolean b() {
        return this.f801a.get(1);
    }

    public fa c(int i2) {
        this.f804c = i2;
        d(true);
        return this;
    }

    public fa c(String str) {
        this.f805c = str;
        return this;
    }

    public void c(boolean z) {
        this.f801a.set(2, z);
    }

    public boolean c() {
        return this.f801a.get(2);
    }

    public fa d(int i2) {
        this.f806d = i2;
        e(true);
        return this;
    }

    public fa d(String str) {
        this.f807d = str;
        return this;
    }

    public void d(boolean z) {
        this.f801a.set(3, z);
    }

    public boolean d() {
        return this.f800a != null;
    }

    public void e(boolean z) {
        this.f801a.set(4, z);
    }

    public boolean e() {
        return this.f803b != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof fa)) {
            return m524a((fa) obj);
        }
        return false;
    }

    public void f(boolean z) {
        this.f801a.set(5, z);
    }

    public boolean f() {
        return this.f801a.get(3);
    }

    public boolean g() {
        return this.f805c != null;
    }

    public boolean h() {
        return this.f807d != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f801a.get(4);
    }

    public boolean j() {
        return this.f801a.get(5);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("StatsEvent(");
        sb.append("chid:");
        sb.append((int) this.f798a);
        sb.append(", ");
        sb.append("type:");
        sb.append(this.f799a);
        sb.append(", ");
        sb.append("value:");
        sb.append(this.f802b);
        sb.append(", ");
        sb.append("connpt:");
        String str = this.f800a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        if (e()) {
            sb.append(", ");
            sb.append("host:");
            String str2 = this.f803b;
            if (str2 == null) {
                sb.append("null");
            } else {
                sb.append(str2);
            }
        }
        if (f()) {
            sb.append(", ");
            sb.append("subvalue:");
            sb.append(this.f804c);
        }
        if (g()) {
            sb.append(", ");
            sb.append("annotation:");
            String str3 = this.f805c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("user:");
            String str4 = this.f807d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("time:");
            sb.append(this.f806d);
        }
        if (j()) {
            sb.append(", ");
            sb.append("clientIp:");
            sb.append(this.f808e);
        }
        sb.append(")");
        return sb.toString();
    }
}
