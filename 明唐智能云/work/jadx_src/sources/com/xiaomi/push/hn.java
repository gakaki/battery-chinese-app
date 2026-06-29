package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class hn implements iu<hn, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f937a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f938a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f939a = new BitSet(3);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f940a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f941a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public long f942b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f943b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f944c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f945d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f946e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f947f;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    public String f948g;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f936a = new jk("ClientUploadDataItem");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 11, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 10, 4);
    private static final jc e = new jc("", (byte) 10, 5);
    private static final jc f = new jc("", (byte) 2, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", (byte) 11, 8);
    private static final jc i = new jc("", (byte) 11, 9);
    private static final jc j = new jc("", com.umeng.analytics.pro.bz.k, 10);
    private static final jc k = new jc("", (byte) 11, 11);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hn hnVar) {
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
        if (!getClass().equals(hnVar.getClass())) {
            return getClass().getName().compareTo(hnVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m609a()).compareTo(Boolean.valueOf(hnVar.m609a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m609a() && (iA11 = iv.a(this.f938a, hnVar.f938a)) != 0) {
            return iA11;
        }
        int iCompareTo2 = Boolean.valueOf(m611b()).compareTo(Boolean.valueOf(hnVar.m611b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m611b() && (iA10 = iv.a(this.f943b, hnVar.f943b)) != 0) {
            return iA10;
        }
        int iCompareTo3 = Boolean.valueOf(m612c()).compareTo(Boolean.valueOf(hnVar.m612c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m612c() && (iA9 = iv.a(this.f944c, hnVar.f944c)) != 0) {
            return iA9;
        }
        int iCompareTo4 = Boolean.valueOf(m613d()).compareTo(Boolean.valueOf(hnVar.m613d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (m613d() && (iA8 = iv.a(this.f937a, hnVar.f937a)) != 0) {
            return iA8;
        }
        int iCompareTo5 = Boolean.valueOf(m614e()).compareTo(Boolean.valueOf(hnVar.m614e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (m614e() && (iA7 = iv.a(this.f942b, hnVar.f942b)) != 0) {
            return iA7;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(hnVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA6 = iv.a(this.f941a, hnVar.f941a)) != 0) {
            return iA6;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(hnVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA5 = iv.a(this.f945d, hnVar.f945d)) != 0) {
            return iA5;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(hnVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA4 = iv.a(this.f946e, hnVar.f946e)) != 0) {
            return iA4;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(hnVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA3 = iv.a(this.f947f, hnVar.f947f)) != 0) {
            return iA3;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(hnVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA2 = iv.a(this.f940a, hnVar.f940a)) != 0) {
            return iA2;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(hnVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (!k() || (iA = iv.a(this.f948g, hnVar.f948g)) == 0) {
            return 0;
        }
        return iA;
    }

    public long a() {
        return this.f942b;
    }

    public hn a(long j2) {
        this.f937a = j2;
        m608a(true);
        return this;
    }

    public hn a(String str) {
        this.f938a = str;
        return this;
    }

    public hn a(Map<String, String> map) {
        this.f940a = map;
        return this;
    }

    public hn a(boolean z) {
        this.f941a = z;
        c(true);
        return this;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m605a() {
        return this.f938a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Map<String, String> m606a() {
        return this.f940a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m607a() {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:9:0x001d  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r7) {
        /*
            Method dump skipped, instruction units count: 234
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.hn.a(com.xiaomi.push.jf):void");
    }

    public void a(String str, String str2) {
        if (this.f940a == null) {
            this.f940a = new HashMap();
        }
        this.f940a.put(str, str2);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m608a(boolean z) {
        this.f939a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m609a() {
        return this.f938a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m610a(hn hnVar) {
        if (hnVar == null) {
            return false;
        }
        boolean zM609a = m609a();
        boolean zM609a2 = hnVar.m609a();
        if ((zM609a || zM609a2) && !(zM609a && zM609a2 && this.f938a.equals(hnVar.f938a))) {
            return false;
        }
        boolean zM611b = m611b();
        boolean zM611b2 = hnVar.m611b();
        if ((zM611b || zM611b2) && !(zM611b && zM611b2 && this.f943b.equals(hnVar.f943b))) {
            return false;
        }
        boolean zM612c = m612c();
        boolean zM612c2 = hnVar.m612c();
        if ((zM612c || zM612c2) && !(zM612c && zM612c2 && this.f944c.equals(hnVar.f944c))) {
            return false;
        }
        boolean zM613d = m613d();
        boolean zM613d2 = hnVar.m613d();
        if ((zM613d || zM613d2) && !(zM613d && zM613d2 && this.f937a == hnVar.f937a)) {
            return false;
        }
        boolean zM614e = m614e();
        boolean zM614e2 = hnVar.m614e();
        if ((zM614e || zM614e2) && !(zM614e && zM614e2 && this.f942b == hnVar.f942b)) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = hnVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f941a == hnVar.f941a)) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = hnVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f945d.equals(hnVar.f945d))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = hnVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f946e.equals(hnVar.f946e))) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = hnVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f947f.equals(hnVar.f947f))) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = hnVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f940a.equals(hnVar.f940a))) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = hnVar.k();
        if (zK || zK2) {
            return zK && zK2 && this.f948g.equals(hnVar.f948g);
        }
        return true;
    }

    public hn b(long j2) {
        this.f942b = j2;
        b(true);
        return this;
    }

    public hn b(String str) {
        this.f943b = str;
        return this;
    }

    public String b() {
        return this.f944c;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) {
        m607a();
        jfVar.a(f936a);
        if (this.f938a != null && m609a()) {
            jfVar.a(a);
            jfVar.a(this.f938a);
            jfVar.b();
        }
        if (this.f943b != null && m611b()) {
            jfVar.a(b);
            jfVar.a(this.f943b);
            jfVar.b();
        }
        if (this.f944c != null && m612c()) {
            jfVar.a(c);
            jfVar.a(this.f944c);
            jfVar.b();
        }
        if (m613d()) {
            jfVar.a(d);
            jfVar.a(this.f937a);
            jfVar.b();
        }
        if (m614e()) {
            jfVar.a(e);
            jfVar.a(this.f942b);
            jfVar.b();
        }
        if (f()) {
            jfVar.a(f);
            jfVar.a(this.f941a);
            jfVar.b();
        }
        if (this.f945d != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f945d);
            jfVar.b();
        }
        if (this.f946e != null && h()) {
            jfVar.a(h);
            jfVar.a(this.f946e);
            jfVar.b();
        }
        if (this.f947f != null && i()) {
            jfVar.a(i);
            jfVar.a(this.f947f);
            jfVar.b();
        }
        if (this.f940a != null && j()) {
            jfVar.a(j);
            jfVar.a(new je((byte) 11, (byte) 11, this.f940a.size()));
            for (Map.Entry<String, String> entry : this.f940a.entrySet()) {
                jfVar.a(entry.getKey());
                jfVar.a(entry.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        if (this.f948g != null && k()) {
            jfVar.a(k);
            jfVar.a(this.f948g);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f939a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m611b() {
        return this.f943b != null;
    }

    public hn c(String str) {
        this.f944c = str;
        return this;
    }

    public String c() {
        return this.f946e;
    }

    public void c(boolean z) {
        this.f939a.set(2, z);
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m612c() {
        return this.f944c != null;
    }

    public hn d(String str) {
        this.f945d = str;
        return this;
    }

    public String d() {
        return this.f947f;
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public boolean m613d() {
        return this.f939a.get(0);
    }

    public hn e(String str) {
        this.f946e = str;
        return this;
    }

    public String e() {
        return this.f948g;
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    public boolean m614e() {
        return this.f939a.get(1);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof hn)) {
            return m610a((hn) obj);
        }
        return false;
    }

    public hn f(String str) {
        this.f947f = str;
        return this;
    }

    public boolean f() {
        return this.f939a.get(2);
    }

    public hn g(String str) {
        this.f948g = str;
        return this;
    }

    public boolean g() {
        return this.f945d != null;
    }

    public boolean h() {
        return this.f946e != null;
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f947f != null;
    }

    public boolean j() {
        return this.f940a != null;
    }

    public boolean k() {
        return this.f948g != null;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("ClientUploadDataItem(");
        boolean z2 = false;
        if (m609a()) {
            sb.append("channel:");
            String str = this.f938a;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            z = false;
        } else {
            z = true;
        }
        if (m611b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("data:");
            String str2 = this.f943b;
            if (str2 == null) {
                sb.append("null");
            } else {
                sb.append(str2);
            }
            z = false;
        }
        if (m612c()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("name:");
            String str3 = this.f944c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
            z = false;
        }
        if (m613d()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("counter:");
            sb.append(this.f937a);
            z = false;
        }
        if (m614e()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("timestamp:");
            sb.append(this.f942b);
            z = false;
        }
        if (f()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("fromSdk:");
            sb.append(this.f941a);
            z = false;
        }
        if (g()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("category:");
            String str4 = this.f945d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
            z = false;
        }
        if (h()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("sourcePackage:");
            String str5 = this.f946e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
            z = false;
        }
        if (i()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("id:");
            String str6 = this.f947f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
            z = false;
        }
        if (j()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("extra:");
            Map<String, String> map = this.f940a;
            if (map == null) {
                sb.append("null");
            } else {
                sb.append(map);
            }
        } else {
            z2 = z;
        }
        if (k()) {
            if (!z2) {
                sb.append(", ");
            }
            sb.append("pkgName:");
            String str7 = this.f948g;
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
