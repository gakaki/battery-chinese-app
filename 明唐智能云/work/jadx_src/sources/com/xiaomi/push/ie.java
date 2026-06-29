package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ie implements iu<ie, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1074a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1075a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1076a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<String> f1078a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1080b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1081c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1082d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1083e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1084f;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1073a = new jk("XmPushActionCommandResult");
    private static final jc a = new jc("", (byte) 12, 2);
    private static final jc b = new jc("", (byte) 11, 3);
    private static final jc c = new jc("", (byte) 11, 4);
    private static final jc d = new jc("", (byte) 11, 5);
    private static final jc e = new jc("", (byte) 10, 7);
    private static final jc f = new jc("", (byte) 11, 8);
    private static final jc g = new jc("", (byte) 11, 9);
    private static final jc h = new jc("", com.umeng.analytics.pro.bz.m, 10);
    private static final jc i = new jc("", (byte) 11, 12);
    private static final jc j = new jc("", (byte) 2, 13);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1077a = new BitSet(2);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1079a = true;

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ie ieVar) {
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
        if (!getClass().equals(ieVar.getClass())) {
            return getClass().getName().compareTo(ieVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m667a()).compareTo(Boolean.valueOf(ieVar.m667a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m667a() && (iA10 = iv.a(this.f1075a, ieVar.f1075a)) != 0) {
            return iA10;
        }
        int iCompareTo2 = Boolean.valueOf(m669b()).compareTo(Boolean.valueOf(ieVar.m669b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m669b() && (iA9 = iv.a(this.f1076a, ieVar.f1076a)) != 0) {
            return iA9;
        }
        int iCompareTo3 = Boolean.valueOf(m670c()).compareTo(Boolean.valueOf(ieVar.m670c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m670c() && (iA8 = iv.a(this.f1080b, ieVar.f1080b)) != 0) {
            return iA8;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(ieVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA7 = iv.a(this.f1081c, ieVar.f1081c)) != 0) {
            return iA7;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(ieVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA6 = iv.a(this.f1074a, ieVar.f1074a)) != 0) {
            return iA6;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(ieVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA5 = iv.a(this.f1082d, ieVar.f1082d)) != 0) {
            return iA5;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(ieVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA4 = iv.a(this.f1083e, ieVar.f1083e)) != 0) {
            return iA4;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(ieVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA3 = iv.a(this.f1078a, ieVar.f1078a)) != 0) {
            return iA3;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(ieVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA2 = iv.a(this.f1084f, ieVar.f1084f)) != 0) {
            return iA2;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(ieVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (!j() || (iA = iv.a(this.f1079a, ieVar.f1079a)) == 0) {
            return 0;
        }
        return iA;
    }

    public String a() {
        return this.f1076a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public List<String> m665a() {
        return this.f1078a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m666a() throws jg {
        if (this.f1076a == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1080b == null) {
            throw new jg("Required field 'appId' was not present! Struct: " + toString());
        }
        if (this.f1081c != null) {
            return;
        }
        throw new jg("Required field 'cmdName' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x003b  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r5) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 254
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.ie.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1077a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m667a() {
        return this.f1075a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m668a(ie ieVar) {
        if (ieVar == null) {
            return false;
        }
        boolean zM667a = m667a();
        boolean zM667a2 = ieVar.m667a();
        if ((zM667a || zM667a2) && !(zM667a && zM667a2 && this.f1075a.m649a(ieVar.f1075a))) {
            return false;
        }
        boolean zM669b = m669b();
        boolean zM669b2 = ieVar.m669b();
        if ((zM669b || zM669b2) && !(zM669b && zM669b2 && this.f1076a.equals(ieVar.f1076a))) {
            return false;
        }
        boolean zM670c = m670c();
        boolean zM670c2 = ieVar.m670c();
        if ((zM670c || zM670c2) && !(zM670c && zM670c2 && this.f1080b.equals(ieVar.f1080b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = ieVar.d();
        if (((zD || zD2) && !(zD && zD2 && this.f1081c.equals(ieVar.f1081c))) || this.f1074a != ieVar.f1074a) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = ieVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1082d.equals(ieVar.f1082d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = ieVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1083e.equals(ieVar.f1083e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = ieVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1078a.equals(ieVar.f1078a))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = ieVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1084f.equals(ieVar.f1084f))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = ieVar.j();
        if (zJ || zJ2) {
            return zJ && zJ2 && this.f1079a == ieVar.f1079a;
        }
        return true;
    }

    public String b() {
        return this.f1081c;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m666a();
        jfVar.a(f1073a);
        if (this.f1075a != null && m667a()) {
            jfVar.a(a);
            this.f1075a.b(jfVar);
            jfVar.b();
        }
        if (this.f1076a != null) {
            jfVar.a(b);
            jfVar.a(this.f1076a);
            jfVar.b();
        }
        if (this.f1080b != null) {
            jfVar.a(c);
            jfVar.a(this.f1080b);
            jfVar.b();
        }
        if (this.f1081c != null) {
            jfVar.a(d);
            jfVar.a(this.f1081c);
            jfVar.b();
        }
        jfVar.a(e);
        jfVar.a(this.f1074a);
        jfVar.b();
        if (this.f1082d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1082d);
            jfVar.b();
        }
        if (this.f1083e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1083e);
            jfVar.b();
        }
        if (this.f1078a != null && h()) {
            jfVar.a(h);
            jfVar.a(new jd((byte) 11, this.f1078a.size()));
            Iterator<String> it = this.f1078a.iterator();
            while (it.hasNext()) {
                jfVar.a(it.next());
            }
            jfVar.e();
            jfVar.b();
        }
        if (this.f1084f != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f1084f);
            jfVar.b();
        }
        if (j()) {
            jfVar.a(j);
            jfVar.a(this.f1079a);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f1077a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m669b() {
        return this.f1076a != null;
    }

    public String c() {
        return this.f1084f;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m670c() {
        return this.f1080b != null;
    }

    public boolean d() {
        return this.f1081c != null;
    }

    public boolean e() {
        return this.f1077a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof ie)) {
            return m668a((ie) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1082d != null;
    }

    public boolean g() {
        return this.f1083e != null;
    }

    public boolean h() {
        return this.f1078a != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1084f != null;
    }

    public boolean j() {
        return this.f1077a.get(1);
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionCommandResult(");
        if (m667a()) {
            sb.append("target:");
            hy hyVar = this.f1075a;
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
        String str = this.f1076a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        sb.append(", ");
        sb.append("appId:");
        String str2 = this.f1080b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("cmdName:");
        String str3 = this.f1081c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("errorCode:");
        sb.append(this.f1074a);
        if (f()) {
            sb.append(", ");
            sb.append("reason:");
            String str4 = this.f1082d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("packageName:");
            String str5 = this.f1083e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("cmdArgs:");
            List<String> list = this.f1078a;
            if (list == null) {
                sb.append("null");
            } else {
                sb.append(list);
            }
        }
        if (i()) {
            sb.append(", ");
            sb.append("category:");
            String str6 = this.f1084f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (j()) {
            sb.append(", ");
            sb.append("response2Client:");
            sb.append(this.f1079a);
        }
        sb.append(")");
        return sb.toString();
    }
}
