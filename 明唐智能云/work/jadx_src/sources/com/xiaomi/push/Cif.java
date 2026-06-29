package com.xiaomi.push;

import java.io.Serializable;
import java.nio.ByteBuffer;
import java.util.BitSet;

/* JADX INFO: renamed from: com.xiaomi.push.if, reason: invalid class name */
/* JADX INFO: loaded from: classes2.dex */
public class Cif implements iu<Cif, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hj f1086a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hw f1087a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1088a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1089a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public ByteBuffer f1090a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1093b;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1085a = new jk("XmPushActionContainer");
    private static final jc a = new jc("", (byte) 8, 1);
    private static final jc b = new jc("", (byte) 2, 2);
    private static final jc c = new jc("", (byte) 2, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 11, 6);
    private static final jc g = new jc("", (byte) 12, 7);
    private static final jc h = new jc("", (byte) 12, 8);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1091a = new BitSet(2);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1092a = true;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public boolean f1094b = true;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(Cif cif) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        if (!getClass().equals(cif.getClass())) {
            return getClass().getName().compareTo(cif.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m675a()).compareTo(Boolean.valueOf(cif.m675a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m675a() && (iA8 = iv.a(this.f1086a, cif.f1086a)) != 0) {
            return iA8;
        }
        int iCompareTo2 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(cif.c()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (c() && (iA7 = iv.a(this.f1092a, cif.f1092a)) != 0) {
            return iA7;
        }
        int iCompareTo3 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(cif.d()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (d() && (iA6 = iv.a(this.f1094b, cif.f1094b)) != 0) {
            return iA6;
        }
        int iCompareTo4 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(cif.e()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (e() && (iA5 = iv.a(this.f1090a, cif.f1090a)) != 0) {
            return iA5;
        }
        int iCompareTo5 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(cif.f()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (f() && (iA4 = iv.a(this.f1089a, cif.f1089a)) != 0) {
            return iA4;
        }
        int iCompareTo6 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(cif.g()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (g() && (iA3 = iv.a(this.f1093b, cif.f1093b)) != 0) {
            return iA3;
        }
        int iCompareTo7 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(cif.h()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (h() && (iA2 = iv.a(this.f1088a, cif.f1088a)) != 0) {
            return iA2;
        }
        int iCompareTo8 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(cif.i()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (!i() || (iA = iv.a(this.f1087a, cif.f1087a)) == 0) {
            return 0;
        }
        return iA;
    }

    public hj a() {
        return this.f1086a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public hw m671a() {
        return this.f1087a;
    }

    public Cif a(hj hjVar) {
        this.f1086a = hjVar;
        return this;
    }

    public Cif a(hw hwVar) {
        this.f1087a = hwVar;
        return this;
    }

    public Cif a(hy hyVar) {
        this.f1088a = hyVar;
        return this;
    }

    public Cif a(String str) {
        this.f1089a = str;
        return this;
    }

    public Cif a(ByteBuffer byteBuffer) {
        this.f1090a = byteBuffer;
        return this;
    }

    public Cif a(boolean z) {
        this.f1092a = z;
        m674a(true);
        return this;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m672a() {
        return this.f1089a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m673a() throws jg {
        if (this.f1086a == null) {
            throw new jg("Required field 'action' was not present! Struct: " + toString());
        }
        if (this.f1090a == null) {
            throw new jg("Required field 'pushAction' was not present! Struct: " + toString());
        }
        if (this.f1088a != null) {
            return;
        }
        throw new jg("Required field 'target' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:17:0x005f  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r7) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 234
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.Cif.a(com.xiaomi.push.jf):void");
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m674a(boolean z) {
        this.f1091a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m675a() {
        return this.f1086a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m676a(Cif cif) {
        if (cif == null) {
            return false;
        }
        boolean zM675a = m675a();
        boolean zM675a2 = cif.m675a();
        if (((zM675a || zM675a2) && (!zM675a || !zM675a2 || !this.f1086a.equals(cif.f1086a))) || this.f1092a != cif.f1092a || this.f1094b != cif.f1094b) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = cif.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1090a.equals(cif.f1090a))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = cif.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1089a.equals(cif.f1089a))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = cif.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1093b.equals(cif.f1093b))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = cif.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1088a.m649a(cif.f1088a))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = cif.i();
        if (zI || zI2) {
            return zI && zI2 && this.f1087a.m641a(cif.f1087a);
        }
        return true;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public byte[] m677a() {
        a(iv.a(this.f1090a));
        return this.f1090a.array();
    }

    public Cif b(String str) {
        this.f1093b = str;
        return this;
    }

    public Cif b(boolean z) {
        this.f1094b = z;
        m678b(true);
        return this;
    }

    public String b() {
        return this.f1093b;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m673a();
        jfVar.a(f1085a);
        if (this.f1086a != null) {
            jfVar.a(a);
            jfVar.mo760a(this.f1086a.a());
            jfVar.b();
        }
        jfVar.a(b);
        jfVar.a(this.f1092a);
        jfVar.b();
        jfVar.a(c);
        jfVar.a(this.f1094b);
        jfVar.b();
        if (this.f1090a != null) {
            jfVar.a(d);
            jfVar.a(this.f1090a);
            jfVar.b();
        }
        if (this.f1089a != null && f()) {
            jfVar.a(e);
            jfVar.a(this.f1089a);
            jfVar.b();
        }
        if (this.f1093b != null && g()) {
            jfVar.a(f);
            jfVar.a(this.f1093b);
            jfVar.b();
        }
        if (this.f1088a != null) {
            jfVar.a(g);
            this.f1088a.b(jfVar);
            jfVar.b();
        }
        if (this.f1087a != null && i()) {
            jfVar.a(h);
            this.f1087a.b(jfVar);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public void m678b(boolean z) {
        this.f1091a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m679b() {
        return this.f1092a;
    }

    public boolean c() {
        return this.f1091a.get(0);
    }

    public boolean d() {
        return this.f1091a.get(1);
    }

    public boolean e() {
        return this.f1090a != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof Cif)) {
            return m676a((Cif) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1089a != null;
    }

    public boolean g() {
        return this.f1093b != null;
    }

    public boolean h() {
        return this.f1088a != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1087a != null;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("XmPushActionContainer(");
        sb.append("action:");
        hj hjVar = this.f1086a;
        if (hjVar == null) {
            sb.append("null");
        } else {
            sb.append(hjVar);
        }
        sb.append(", ");
        sb.append("encryptAction:");
        sb.append(this.f1092a);
        sb.append(", ");
        sb.append("isRequest:");
        sb.append(this.f1094b);
        if (f()) {
            sb.append(", ");
            sb.append("appid:");
            String str = this.f1089a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("packageName:");
            String str2 = this.f1093b;
            if (str2 == null) {
                sb.append("null");
            } else {
                sb.append(str2);
            }
        }
        sb.append(", ");
        sb.append("target:");
        hy hyVar = this.f1088a;
        if (hyVar == null) {
            sb.append("null");
        } else {
            sb.append(hyVar);
        }
        if (i()) {
            sb.append(", ");
            sb.append("metaInfo:");
            hw hwVar = this.f1087a;
            if (hwVar == null) {
                sb.append("null");
            } else {
                sb.append(hwVar);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
