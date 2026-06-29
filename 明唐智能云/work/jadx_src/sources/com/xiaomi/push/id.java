package com.xiaomi.push;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class id implements iu<id, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1062a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1063a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1064a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<String> f1066a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1068b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1070c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1071d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1072e;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1061a = new jk("XmPushActionCommand");
    private static final jc a = new jc("", (byte) 12, 2);
    private static final jc b = new jc("", (byte) 11, 3);
    private static final jc c = new jc("", (byte) 11, 4);
    private static final jc d = new jc("", (byte) 11, 5);
    private static final jc e = new jc("", com.umeng.analytics.pro.bz.m, 6);
    private static final jc f = new jc("", (byte) 11, 7);
    private static final jc g = new jc("", (byte) 11, 9);
    private static final jc h = new jc("", (byte) 2, 10);
    private static final jc i = new jc("", (byte) 2, 11);
    private static final jc j = new jc("", (byte) 10, 12);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1065a = new BitSet(3);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1067a = false;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public boolean f1069b = true;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(id idVar) {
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
        if (!getClass().equals(idVar.getClass())) {
            return getClass().getName().compareTo(idVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m663a()).compareTo(Boolean.valueOf(idVar.m663a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m663a() && (iA10 = iv.a(this.f1063a, idVar.f1063a)) != 0) {
            return iA10;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(idVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA9 = iv.a(this.f1064a, idVar.f1064a)) != 0) {
            return iA9;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(idVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA8 = iv.a(this.f1068b, idVar.f1068b)) != 0) {
            return iA8;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(idVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA7 = iv.a(this.f1070c, idVar.f1070c)) != 0) {
            return iA7;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(idVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA6 = iv.a(this.f1066a, idVar.f1066a)) != 0) {
            return iA6;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(idVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA5 = iv.a(this.f1071d, idVar.f1071d)) != 0) {
            return iA5;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(idVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA4 = iv.a(this.f1072e, idVar.f1072e)) != 0) {
            return iA4;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(idVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA3 = iv.a(this.f1067a, idVar.f1067a)) != 0) {
            return iA3;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(idVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA2 = iv.a(this.f1069b, idVar.f1069b)) != 0) {
            return iA2;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(idVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (!j() || (iA = iv.a(this.f1062a, idVar.f1062a)) == 0) {
            return 0;
        }
        return iA;
    }

    public id a(String str) {
        this.f1064a = str;
        return this;
    }

    public String a() {
        return this.f1070c;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m661a() throws jg {
        if (this.f1064a == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1068b == null) {
            throw new jg("Required field 'appId' was not present! Struct: " + toString());
        }
        if (this.f1070c != null) {
            return;
        }
        throw new jg("Required field 'cmdName' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:9:0x001b  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 224
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.id.a(com.xiaomi.push.jf):void");
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m662a(String str) {
        if (this.f1066a == null) {
            this.f1066a = new ArrayList();
        }
        this.f1066a.add(str);
    }

    public void a(boolean z) {
        this.f1065a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m663a() {
        return this.f1063a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m664a(id idVar) {
        if (idVar == null) {
            return false;
        }
        boolean zM663a = m663a();
        boolean zM663a2 = idVar.m663a();
        if ((zM663a || zM663a2) && !(zM663a && zM663a2 && this.f1063a.m649a(idVar.f1063a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = idVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f1064a.equals(idVar.f1064a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = idVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1068b.equals(idVar.f1068b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = idVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1070c.equals(idVar.f1070c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = idVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1066a.equals(idVar.f1066a))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = idVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1071d.equals(idVar.f1071d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = idVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1072e.equals(idVar.f1072e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = idVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1067a == idVar.f1067a)) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = idVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1069b == idVar.f1069b)) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = idVar.j();
        if (zJ || zJ2) {
            return zJ && zJ2 && this.f1062a == idVar.f1062a;
        }
        return true;
    }

    public id b(String str) {
        this.f1068b = str;
        return this;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m661a();
        jfVar.a(f1061a);
        if (this.f1063a != null && m663a()) {
            jfVar.a(a);
            this.f1063a.b(jfVar);
            jfVar.b();
        }
        if (this.f1064a != null) {
            jfVar.a(b);
            jfVar.a(this.f1064a);
            jfVar.b();
        }
        if (this.f1068b != null) {
            jfVar.a(c);
            jfVar.a(this.f1068b);
            jfVar.b();
        }
        if (this.f1070c != null) {
            jfVar.a(d);
            jfVar.a(this.f1070c);
            jfVar.b();
        }
        if (this.f1066a != null && e()) {
            jfVar.a(e);
            jfVar.a(new jd((byte) 11, this.f1066a.size()));
            Iterator<String> it = this.f1066a.iterator();
            while (it.hasNext()) {
                jfVar.a(it.next());
            }
            jfVar.e();
            jfVar.b();
        }
        if (this.f1071d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1071d);
            jfVar.b();
        }
        if (this.f1072e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1072e);
            jfVar.b();
        }
        if (h()) {
            jfVar.a(h);
            jfVar.a(this.f1067a);
            jfVar.b();
        }
        if (i()) {
            jfVar.a(i);
            jfVar.a(this.f1069b);
            jfVar.b();
        }
        if (j()) {
            jfVar.a(j);
            jfVar.a(this.f1062a);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f1065a.set(1, z);
    }

    public boolean b() {
        return this.f1064a != null;
    }

    public id c(String str) {
        this.f1070c = str;
        return this;
    }

    public void c(boolean z) {
        this.f1065a.set(2, z);
    }

    public boolean c() {
        return this.f1068b != null;
    }

    public id d(String str) {
        this.f1071d = str;
        return this;
    }

    public boolean d() {
        return this.f1070c != null;
    }

    public id e(String str) {
        this.f1072e = str;
        return this;
    }

    public boolean e() {
        return this.f1066a != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof id)) {
            return m664a((id) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1071d != null;
    }

    public boolean g() {
        return this.f1072e != null;
    }

    public boolean h() {
        return this.f1065a.get(0);
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1065a.get(1);
    }

    public boolean j() {
        return this.f1065a.get(2);
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionCommand(");
        if (m663a()) {
            sb.append("target:");
            hy hyVar = this.f1063a;
            if (hyVar == null) {
                sb.append("null");
            } else {
                sb.append(hyVar);
            }
            z = false;
        } else {
            z = true;
        }
        if (!z) {
            sb.append(", ");
        }
        sb.append("id:");
        String str = this.f1064a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        sb.append(", ");
        sb.append("appId:");
        String str2 = this.f1068b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("cmdName:");
        String str3 = this.f1070c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        if (e()) {
            sb.append(", ");
            sb.append("cmdArgs:");
            List<String> list = this.f1066a;
            if (list == null) {
                sb.append("null");
            } else {
                sb.append(list);
            }
        }
        if (f()) {
            sb.append(", ");
            sb.append("packageName:");
            String str4 = this.f1071d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("category:");
            String str5 = this.f1072e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("updateCache:");
            sb.append(this.f1067a);
        }
        if (i()) {
            sb.append(", ");
            sb.append("response2Client:");
            sb.append(this.f1069b);
        }
        if (j()) {
            sb.append(", ");
            sb.append("createdTs:");
            sb.append(this.f1062a);
        }
        sb.append(")");
        return sb.toString();
    }
}
