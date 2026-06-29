package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class hu implements iu<hu, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public int f968a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f969a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f970a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f971a = new BitSet(6);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public boolean f972a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public int f973b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public boolean f974b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public int f975c;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f967a = new jk("OnlineConfigItem");
    private static final jc a = new jc("", (byte) 8, 1);
    private static final jc b = new jc("", (byte) 8, 2);
    private static final jc c = new jc("", (byte) 2, 3);
    private static final jc d = new jc("", (byte) 8, 4);
    private static final jc e = new jc("", (byte) 10, 5);
    private static final jc f = new jc("", (byte) 11, 6);
    private static final jc g = new jc("", (byte) 2, 7);

    public int a() {
        return this.f968a;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hu huVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        if (!getClass().equals(huVar.getClass())) {
            return getClass().getName().compareTo(huVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m625a()).compareTo(Boolean.valueOf(huVar.m625a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m625a() && (iA7 = iv.a(this.f968a, huVar.f968a)) != 0) {
            return iA7;
        }
        int iCompareTo2 = Boolean.valueOf(m627b()).compareTo(Boolean.valueOf(huVar.m627b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (m627b() && (iA6 = iv.a(this.f973b, huVar.f973b)) != 0) {
            return iA6;
        }
        int iCompareTo3 = Boolean.valueOf(m628c()).compareTo(Boolean.valueOf(huVar.m628c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (m628c() && (iA5 = iv.a(this.f972a, huVar.f972a)) != 0) {
            return iA5;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(huVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA4 = iv.a(this.f975c, huVar.f975c)) != 0) {
            return iA4;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(huVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA3 = iv.a(this.f969a, huVar.f969a)) != 0) {
            return iA3;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(huVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA2 = iv.a(this.f970a, huVar.f970a)) != 0) {
            return iA2;
        }
        int iCompareTo7 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(huVar.h()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (!h() || (iA = iv.a(this.f974b, huVar.f974b)) == 0) {
            return 0;
        }
        return iA;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public long m622a() {
        return this.f969a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m623a() {
        return this.f970a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m624a() {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:9:0x001b  */
    @Override // com.xiaomi.push.iu
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(com.xiaomi.push.jf r6) {
        /*
            r5 = this;
            r6.mo755a()
        L3:
            com.xiaomi.push.jc r0 = r6.mo751a()
            byte r1 = r0.a
            if (r1 != 0) goto L12
            r6.f()
            r5.m624a()
            return
        L12:
            short r1 = r0.f1270a
            r2 = 2
            r3 = 8
            r4 = 1
            switch(r1) {
                case 1: goto L76;
                case 2: goto L68;
                case 3: goto L5a;
                case 4: goto L4c;
                case 5: goto L3c;
                case 6: goto L2f;
                case 7: goto L21;
                default: goto L1b;
            }
        L1b:
            byte r0 = r0.a
            com.xiaomi.push.ji.a(r6, r0)
            goto L83
        L21:
            byte r1 = r0.a
            if (r1 != r2) goto L1b
            boolean r0 = r6.mo761a()
            r5.f974b = r0
            r5.f(r4)
            goto L83
        L2f:
            byte r1 = r0.a
            r2 = 11
            if (r1 != r2) goto L1b
            java.lang.String r0 = r6.mo756a()
            r5.f970a = r0
            goto L83
        L3c:
            byte r1 = r0.a
            r2 = 10
            if (r1 != r2) goto L1b
            long r0 = r6.mo750a()
            r5.f969a = r0
            r5.e(r4)
            goto L83
        L4c:
            byte r1 = r0.a
            if (r1 != r3) goto L1b
            int r0 = r6.mo749a()
            r5.f975c = r0
            r5.d(r4)
            goto L83
        L5a:
            byte r1 = r0.a
            if (r1 != r2) goto L1b
            boolean r0 = r6.mo761a()
            r5.f972a = r0
            r5.c(r4)
            goto L83
        L68:
            byte r1 = r0.a
            if (r1 != r3) goto L1b
            int r0 = r6.mo749a()
            r5.f973b = r0
            r5.b(r4)
            goto L83
        L76:
            byte r1 = r0.a
            if (r1 != r3) goto L1b
            int r0 = r6.mo749a()
            r5.f968a = r0
            r5.a(r4)
        L83:
            r6.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.hu.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f971a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m625a() {
        return this.f971a.get(0);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m626a(hu huVar) {
        if (huVar == null) {
            return false;
        }
        boolean zM625a = m625a();
        boolean zM625a2 = huVar.m625a();
        if ((zM625a || zM625a2) && !(zM625a && zM625a2 && this.f968a == huVar.f968a)) {
            return false;
        }
        boolean zM627b = m627b();
        boolean zM627b2 = huVar.m627b();
        if ((zM627b || zM627b2) && !(zM627b && zM627b2 && this.f973b == huVar.f973b)) {
            return false;
        }
        boolean zM628c = m628c();
        boolean zM628c2 = huVar.m628c();
        if ((zM628c || zM628c2) && !(zM628c && zM628c2 && this.f972a == huVar.f972a)) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = huVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f975c == huVar.f975c)) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = huVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f969a == huVar.f969a)) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = huVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f970a.equals(huVar.f970a))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = huVar.h();
        if (zH || zH2) {
            return zH && zH2 && this.f974b == huVar.f974b;
        }
        return true;
    }

    public int b() {
        return this.f973b;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) {
        m624a();
        jfVar.a(f967a);
        if (m625a()) {
            jfVar.a(a);
            jfVar.mo760a(this.f968a);
            jfVar.b();
        }
        if (m627b()) {
            jfVar.a(b);
            jfVar.mo760a(this.f973b);
            jfVar.b();
        }
        if (m628c()) {
            jfVar.a(c);
            jfVar.a(this.f972a);
            jfVar.b();
        }
        if (d()) {
            jfVar.a(d);
            jfVar.mo760a(this.f975c);
            jfVar.b();
        }
        if (e()) {
            jfVar.a(e);
            jfVar.a(this.f969a);
            jfVar.b();
        }
        if (this.f970a != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f970a);
            jfVar.b();
        }
        if (h()) {
            jfVar.a(g);
            jfVar.a(this.f974b);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public void b(boolean z) {
        this.f971a.set(1, z);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m627b() {
        return this.f971a.get(1);
    }

    public int c() {
        return this.f975c;
    }

    public void c(boolean z) {
        this.f971a.set(2, z);
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m628c() {
        return this.f971a.get(2);
    }

    public void d(boolean z) {
        this.f971a.set(3, z);
    }

    public boolean d() {
        return this.f971a.get(3);
    }

    public void e(boolean z) {
        this.f971a.set(4, z);
    }

    public boolean e() {
        return this.f971a.get(4);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof hu)) {
            return m626a((hu) obj);
        }
        return false;
    }

    public void f(boolean z) {
        this.f971a.set(5, z);
    }

    public boolean f() {
        return this.f970a != null;
    }

    public boolean g() {
        return this.f974b;
    }

    public boolean h() {
        return this.f971a.get(5);
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("OnlineConfigItem(");
        boolean z2 = false;
        if (m625a()) {
            sb.append("key:");
            sb.append(this.f968a);
            z = false;
        } else {
            z = true;
        }
        if (m627b()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("type:");
            sb.append(this.f973b);
            z = false;
        }
        if (m628c()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("clear:");
            sb.append(this.f972a);
            z = false;
        }
        if (d()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("intValue:");
            sb.append(this.f975c);
            z = false;
        }
        if (e()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("longValue:");
            sb.append(this.f969a);
            z = false;
        }
        if (f()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append("stringValue:");
            String str = this.f970a;
            if (str == null) {
                str = "null";
            }
            sb.append(str);
        } else {
            z2 = z;
        }
        if (h()) {
            if (!z2) {
                sb.append(", ");
            }
            sb.append("boolValue:");
            sb.append(this.f974b);
        }
        sb.append(")");
        return sb.toString();
    }
}
