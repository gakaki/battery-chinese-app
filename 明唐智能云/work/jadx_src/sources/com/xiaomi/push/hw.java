package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class hw implements iu<hw, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public int f997a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f998a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f999a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1000a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public Map<String, String> f1001a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f1002a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public int f1003b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1004b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public Map<String, String> f1005b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public int f1006c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1007c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public Map<String, String> f1008c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1009d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1010e;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f996a = new jk("PushMetaInfo");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 10, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 11, 5);
    private static final jc f = new jc("", (byte) 8, 6);
    private static final jc g = new jc("", (byte) 11, 7);
    private static final jc h = new jc("", (byte) 8, 8);
    private static final jc i = new jc("", (byte) 8, 9);
    private static final jc j = new jc("", com.umeng.analytics.pro.bz.k, 10);
    private static final jc k = new jc("", com.umeng.analytics.pro.bz.k, 11);
    private static final jc l = new jc("", (byte) 2, 12);
    private static final jc m = new jc("", com.umeng.analytics.pro.bz.k, 13);

    public hw() {
        this.f1000a = new BitSet(5);
        this.f1002a = false;
    }

    public hw(hw hwVar) {
        BitSet bitSet = new BitSet(5);
        this.f1000a = bitSet;
        bitSet.clear();
        this.f1000a.or(hwVar.f1000a);
        if (hwVar.m640a()) {
            this.f999a = hwVar.f999a;
        }
        this.f998a = hwVar.f998a;
        if (hwVar.m646c()) {
            this.f1004b = hwVar.f1004b;
        }
        if (hwVar.m647d()) {
            this.f1007c = hwVar.f1007c;
        }
        if (hwVar.e()) {
            this.f1009d = hwVar.f1009d;
        }
        this.f997a = hwVar.f997a;
        if (hwVar.g()) {
            this.f1010e = hwVar.f1010e;
        }
        this.f1003b = hwVar.f1003b;
        this.f1006c = hwVar.f1006c;
        if (hwVar.j()) {
            HashMap map = new HashMap();
            for (Map.Entry<String, String> entry : hwVar.f1001a.entrySet()) {
                map.put(entry.getKey(), entry.getValue());
            }
            this.f1001a = map;
        }
        if (hwVar.k()) {
            HashMap map2 = new HashMap();
            for (Map.Entry<String, String> entry2 : hwVar.f1005b.entrySet()) {
                map2.put(entry2.getKey(), entry2.getValue());
            }
            this.f1005b = map2;
        }
        this.f1002a = hwVar.f1002a;
        if (hwVar.n()) {
            HashMap map3 = new HashMap();
            for (Map.Entry<String, String> entry3 : hwVar.f1008c.entrySet()) {
                map3.put(entry3.getKey(), entry3.getValue());
            }
            this.f1008c = map3;
        }
    }

    public int a() {
        return this.f997a;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hw hwVar) {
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
        int iA12;
        int iA13;
        if (!getClass().equals(hwVar.getClass())) {
            return getClass().getName().compareTo(hwVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m640a()).compareTo(Boolean.valueOf(hwVar.m640a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m640a() && (iA13 = iv.a(this.f999a, hwVar.f999a)) != 0) {
            return iA13;
        }
        int iCompareTo2 = Boolean.valueOf(m644b()).compareTo(Boolean.valueOf(hwVar.m644b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m644b() && (iA12 = iv.a(this.f998a, hwVar.f998a)) != 0) {
            return iA12;
        }
        int iCompareTo3 = Boolean.valueOf(m646c()).compareTo(Boolean.valueOf(hwVar.m646c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m646c() && (iA11 = iv.a(this.f1004b, hwVar.f1004b)) != 0) {
            return iA11;
        }
        int iCompareTo4 = Boolean.valueOf(m647d()).compareTo(Boolean.valueOf(hwVar.m647d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (m647d() && (iA10 = iv.a(this.f1007c, hwVar.f1007c)) != 0) {
            return iA10;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(hwVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA9 = iv.a(this.f1009d, hwVar.f1009d)) != 0) {
            return iA9;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(hwVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA8 = iv.a(this.f997a, hwVar.f997a)) != 0) {
            return iA8;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(hwVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA7 = iv.a(this.f1010e, hwVar.f1010e)) != 0) {
            return iA7;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(hwVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (h() && (iA6 = iv.a(this.f1003b, hwVar.f1003b)) != 0) {
            return iA6;
        }
        int iCompareTo9 = Boolean.valueOf(i()).compareTo(Boolean.valueOf(hwVar.i()));
        if (iCompareTo9 != 0) {
            return iCompareTo9;
        }
        if (i() && (iA5 = iv.a(this.f1006c, hwVar.f1006c)) != 0) {
            return iA5;
        }
        int iCompareTo10 = Boolean.valueOf(j()).compareTo(Boolean.valueOf(hwVar.j()));
        if (iCompareTo10 != 0) {
            return iCompareTo10;
        }
        if (j() && (iA4 = iv.a(this.f1001a, hwVar.f1001a)) != 0) {
            return iA4;
        }
        int iCompareTo11 = Boolean.valueOf(k()).compareTo(Boolean.valueOf(hwVar.k()));
        if (iCompareTo11 != 0) {
            return iCompareTo11;
        }
        if (k() && (iA3 = iv.a(this.f1005b, hwVar.f1005b)) != 0) {
            return iA3;
        }
        int iCompareTo12 = Boolean.valueOf(m()).compareTo(Boolean.valueOf(hwVar.m()));
        if (iCompareTo12 != 0) {
            return iCompareTo12;
        }
        if (m() && (iA2 = iv.a(this.f1002a, hwVar.f1002a)) != 0) {
            return iA2;
        }
        int iCompareTo13 = Boolean.valueOf(n()).compareTo(Boolean.valueOf(hwVar.n()));
        if (iCompareTo13 != 0) {
            return iCompareTo13;
        }
        if (!n() || (iA = iv.a(this.f1008c, hwVar.f1008c)) == 0) {
            return 0;
        }
        return iA;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public long m635a() {
        return this.f998a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public hw m636a() {
        return new hw(this);
    }

    public hw a(int i2) {
        this.f997a = i2;
        b(true);
        return this;
    }

    public hw a(String str) {
        this.f999a = str;
        return this;
    }

    public hw a(Map<String, String> map) {
        this.f1001a = map;
        return this;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m637a() {
        return this.f999a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Map<String, String> m638a() {
        return this.f1001a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m639a() throws jg {
        if (this.f999a != null) {
            return;
        }
        throw new jg("Required field 'id' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0041  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r9) throws com.xiaomi.push.jg {
        /*
            Method dump skipped, instruction units count: 356
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.hw.a(com.xiaomi.push.jf):void");
    }

    public void a(String str, String str2) {
        if (this.f1001a == null) {
            this.f1001a = new HashMap();
        }
        this.f1001a.put(str, str2);
    }

    public void a(boolean z) {
        this.f1000a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m640a() {
        return this.f999a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m641a(hw hwVar) {
        if (hwVar == null) {
            return false;
        }
        boolean zM640a = m640a();
        boolean zM640a2 = hwVar.m640a();
        if (((zM640a || zM640a2) && !(zM640a && zM640a2 && this.f999a.equals(hwVar.f999a))) || this.f998a != hwVar.f998a) {
            return false;
        }
        boolean zM646c = m646c();
        boolean zM646c2 = hwVar.m646c();
        if ((zM646c || zM646c2) && !(zM646c && zM646c2 && this.f1004b.equals(hwVar.f1004b))) {
            return false;
        }
        boolean zM647d = m647d();
        boolean zM647d2 = hwVar.m647d();
        if ((zM647d || zM647d2) && !(zM647d && zM647d2 && this.f1007c.equals(hwVar.f1007c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = hwVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1009d.equals(hwVar.f1009d))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = hwVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f997a == hwVar.f997a)) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = hwVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1010e.equals(hwVar.f1010e))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = hwVar.h();
        if ((zH || zH2) && !(zH && zH2 && this.f1003b == hwVar.f1003b)) {
            return false;
        }
        boolean zI = i();
        boolean zI2 = hwVar.i();
        if ((zI || zI2) && !(zI && zI2 && this.f1006c == hwVar.f1006c)) {
            return false;
        }
        boolean zJ = j();
        boolean zJ2 = hwVar.j();
        if ((zJ || zJ2) && !(zJ && zJ2 && this.f1001a.equals(hwVar.f1001a))) {
            return false;
        }
        boolean zK = k();
        boolean zK2 = hwVar.k();
        if ((zK || zK2) && !(zK && zK2 && this.f1005b.equals(hwVar.f1005b))) {
            return false;
        }
        boolean zM = m();
        boolean zM2 = hwVar.m();
        if ((zM || zM2) && !(zM && zM2 && this.f1002a == hwVar.f1002a)) {
            return false;
        }
        boolean zN = n();
        boolean zN2 = hwVar.n();
        if (zN || zN2) {
            return zN && zN2 && this.f1008c.equals(hwVar.f1008c);
        }
        return true;
    }

    public int b() {
        return this.f1003b;
    }

    public hw b(int i2) {
        this.f1003b = i2;
        c(true);
        return this;
    }

    public hw b(String str) {
        this.f1004b = str;
        return this;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public String m642b() {
        return this.f1004b;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public Map<String, String> m643b() {
        return this.f1005b;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m639a();
        jfVar.a(f996a);
        if (this.f999a != null) {
            jfVar.a(a);
            jfVar.a(this.f999a);
            jfVar.b();
        }
        jfVar.a(b);
        jfVar.a(this.f998a);
        jfVar.b();
        if (this.f1004b != null && m646c()) {
            jfVar.a(c);
            jfVar.a(this.f1004b);
            jfVar.b();
        }
        if (this.f1007c != null && m647d()) {
            jfVar.a(d);
            jfVar.a(this.f1007c);
            jfVar.b();
        }
        if (this.f1009d != null && e()) {
            jfVar.a(e);
            jfVar.a(this.f1009d);
            jfVar.b();
        }
        if (f()) {
            jfVar.a(f);
            jfVar.mo760a(this.f997a);
            jfVar.b();
        }
        if (this.f1010e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1010e);
            jfVar.b();
        }
        if (h()) {
            jfVar.a(h);
            jfVar.mo760a(this.f1003b);
            jfVar.b();
        }
        if (i()) {
            jfVar.a(i);
            jfVar.mo760a(this.f1006c);
            jfVar.b();
        }
        if (this.f1001a != null && j()) {
            jfVar.a(j);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1001a.size()));
            for (Map.Entry<String, String> entry : this.f1001a.entrySet()) {
                jfVar.a(entry.getKey());
                jfVar.a(entry.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        if (this.f1005b != null && k()) {
            jfVar.a(k);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1005b.size()));
            for (Map.Entry<String, String> entry2 : this.f1005b.entrySet()) {
                jfVar.a(entry2.getKey());
                jfVar.a(entry2.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        if (m()) {
            jfVar.a(l);
            jfVar.a(this.f1002a);
            jfVar.b();
        }
        if (this.f1008c != null && n()) {
            jfVar.a(m);
            jfVar.a(new je((byte) 11, (byte) 11, this.f1008c.size()));
            for (Map.Entry<String, String> entry3 : this.f1008c.entrySet()) {
                jfVar.a(entry3.getKey());
                jfVar.a(entry3.getValue());
            }
            jfVar.d();
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(String str, String str2) {
        if (this.f1005b == null) {
            this.f1005b = new HashMap();
        }
        this.f1005b.put(str, str2);
    }

    public void b(boolean z) {
        this.f1000a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m644b() {
        return this.f1000a.get(0);
    }

    public int c() {
        return this.f1006c;
    }

    public hw c(int i2) {
        this.f1006c = i2;
        d(true);
        return this;
    }

    public hw c(String str) {
        this.f1007c = str;
        return this;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public String m645c() {
        return this.f1007c;
    }

    public void c(boolean z) {
        this.f1000a.set(2, z);
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m646c() {
        return this.f1004b != null;
    }

    public hw d(String str) {
        this.f1009d = str;
        return this;
    }

    public String d() {
        return this.f1009d;
    }

    public void d(boolean z) {
        this.f1000a.set(3, z);
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public boolean m647d() {
        return this.f1007c != null;
    }

    public void e(boolean z) {
        this.f1000a.set(4, z);
    }

    public boolean e() {
        return this.f1009d != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof hw)) {
            return m641a((hw) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1000a.get(1);
    }

    public boolean g() {
        return this.f1010e != null;
    }

    public boolean h() {
        return this.f1000a.get(2);
    }

    public int hashCode() {
        return 0;
    }

    public boolean i() {
        return this.f1000a.get(3);
    }

    public boolean j() {
        return this.f1001a != null;
    }

    public boolean k() {
        return this.f1005b != null;
    }

    public boolean l() {
        return this.f1002a;
    }

    public boolean m() {
        return this.f1000a.get(4);
    }

    public boolean n() {
        return this.f1008c != null;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("PushMetaInfo(");
        sb.append("id:");
        String str = this.f999a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(com.xiaomi.push.service.bd.a(str));
        }
        sb.append(", ");
        sb.append("messageTs:");
        sb.append(this.f998a);
        if (m646c()) {
            sb.append(", ");
            sb.append("topic:");
            String str2 = this.f1004b;
            if (str2 == null) {
                sb.append("null");
            } else {
                sb.append(str2);
            }
        }
        if (m647d()) {
            sb.append(", ");
            sb.append("title:");
            String str3 = this.f1007c;
            if (str3 == null) {
                sb.append("null");
            } else {
                sb.append(str3);
            }
        }
        if (e()) {
            sb.append(", ");
            sb.append("description:");
            String str4 = this.f1009d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (f()) {
            sb.append(", ");
            sb.append("notifyType:");
            sb.append(this.f997a);
        }
        if (g()) {
            sb.append(", ");
            sb.append("url:");
            String str5 = this.f1010e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("passThrough:");
            sb.append(this.f1003b);
        }
        if (i()) {
            sb.append(", ");
            sb.append("notifyId:");
            sb.append(this.f1006c);
        }
        if (j()) {
            sb.append(", ");
            sb.append("extra:");
            Map<String, String> map = this.f1001a;
            if (map == null) {
                sb.append("null");
            } else {
                sb.append(map);
            }
        }
        if (k()) {
            sb.append(", ");
            sb.append("internal:");
            Map<String, String> map2 = this.f1005b;
            if (map2 == null) {
                sb.append("null");
            } else {
                sb.append(map2);
            }
        }
        if (m()) {
            sb.append(", ");
            sb.append("ignoreRegInfo:");
            sb.append(this.f1002a);
        }
        if (n()) {
            sb.append(", ");
            sb.append("apsProperFields:");
            Map<String, String> map3 = this.f1008c;
            if (map3 == null) {
                sb.append("null");
            } else {
                sb.append(map3);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
