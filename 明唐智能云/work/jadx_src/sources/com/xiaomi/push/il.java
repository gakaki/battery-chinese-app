package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class il implements iu<il, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f1170a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1171a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1172a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f1173a = new BitSet(1);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1174b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1175c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1176d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1177e;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1169a = new jk("XmPushActionSendFeedbackResult");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 12, 2);
    private static final jc c = new jc("", (byte) 11, 3);
    private static final jc d = new jc("", (byte) 11, 4);
    private static final jc e = new jc("", (byte) 10, 6);
    private static final jc f = new jc("", (byte) 11, 7);
    private static final jc g = new jc("", (byte) 11, 8);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(il ilVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        if (!getClass().equals(ilVar.getClass())) {
            return getClass().getName().compareTo(ilVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m707a()).compareTo(Boolean.valueOf(ilVar.m707a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m707a() && (iA7 = iv.a(this.f1172a, ilVar.f1172a)) != 0) {
            return iA7;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(ilVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA6 = iv.a(this.f1171a, ilVar.f1171a)) != 0) {
            return iA6;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(ilVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA5 = iv.a(this.f1174b, ilVar.f1174b)) != 0) {
            return iA5;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(ilVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA4 = iv.a(this.f1175c, ilVar.f1175c)) != 0) {
            return iA4;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(ilVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA3 = iv.a(this.f1170a, ilVar.f1170a)) != 0) {
            return iA3;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(ilVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA2 = iv.a(this.f1176d, ilVar.f1176d)) != 0) {
            return iA2;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(ilVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (!g() || (iA = iv.a(this.f1177e, ilVar.f1177e)) == 0) {
            return 0;
        }
        return iA;
    }

    public void a() throws jg {
        if (this.f1174b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1175c != null) {
            return;
        }
        throw new jg("Required field 'appId' was not present! Struct: " + toString());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x003a  */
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
            if (r1 != 0) goto L33
            r4.f()
            boolean r4 = r3.e()
            if (r4 == 0) goto L18
            r3.a()
            return
        L18:
            com.xiaomi.push.jg r4 = new com.xiaomi.push.jg
            java.lang.StringBuilder r0 = new java.lang.StringBuilder
            r0.<init>()
            java.lang.String r1 = "Required field 'errorCode' was not found in serialized data! Struct: "
            r0.append(r1)
            java.lang.String r1 = r3.toString()
            r0.append(r1)
            java.lang.String r0 = r0.toString()
            r4.<init>(r0)
            throw r4
        L33:
            short r1 = r0.f1270a
            r2 = 11
            switch(r1) {
                case 1: goto L8e;
                case 2: goto L7d;
                case 3: goto L72;
                case 4: goto L67;
                case 5: goto L3a;
                case 6: goto L56;
                case 7: goto L4b;
                case 8: goto L40;
                default: goto L3a;
            }
        L3a:
            byte r0 = r0.a
            com.xiaomi.push.ji.a(r4, r0)
            goto L98
        L40:
            byte r1 = r0.a
            if (r1 != r2) goto L3a
            java.lang.String r0 = r4.mo756a()
            r3.f1177e = r0
            goto L98
        L4b:
            byte r1 = r0.a
            if (r1 != r2) goto L3a
            java.lang.String r0 = r4.mo756a()
            r3.f1176d = r0
            goto L98
        L56:
            byte r1 = r0.a
            r2 = 10
            if (r1 != r2) goto L3a
            long r0 = r4.mo750a()
            r3.f1170a = r0
            r0 = 1
            r3.a(r0)
            goto L98
        L67:
            byte r1 = r0.a
            if (r1 != r2) goto L3a
            java.lang.String r0 = r4.mo756a()
            r3.f1175c = r0
            goto L98
        L72:
            byte r1 = r0.a
            if (r1 != r2) goto L3a
            java.lang.String r0 = r4.mo756a()
            r3.f1174b = r0
            goto L98
        L7d:
            byte r1 = r0.a
            r2 = 12
            if (r1 != r2) goto L3a
            com.xiaomi.push.hy r0 = new com.xiaomi.push.hy
            r0.<init>()
            r3.f1171a = r0
            r0.a(r4)
            goto L98
        L8e:
            byte r1 = r0.a
            if (r1 != r2) goto L3a
            java.lang.String r0 = r4.mo756a()
            r3.f1172a = r0
        L98:
            r4.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.il.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f1173a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m707a() {
        return this.f1172a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m708a(il ilVar) {
        if (ilVar == null) {
            return false;
        }
        boolean zM707a = m707a();
        boolean zM707a2 = ilVar.m707a();
        if ((zM707a || zM707a2) && !(zM707a && zM707a2 && this.f1172a.equals(ilVar.f1172a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = ilVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f1171a.m649a(ilVar.f1171a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = ilVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1174b.equals(ilVar.f1174b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = ilVar.d();
        if (((zD || zD2) && !(zD && zD2 && this.f1175c.equals(ilVar.f1175c))) || this.f1170a != ilVar.f1170a) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = ilVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1176d.equals(ilVar.f1176d))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = ilVar.g();
        if (zG || zG2) {
            return zG && zG2 && this.f1177e.equals(ilVar.f1177e);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        a();
        jfVar.a(f1169a);
        if (this.f1172a != null && m707a()) {
            jfVar.a(a);
            jfVar.a(this.f1172a);
            jfVar.b();
        }
        if (this.f1171a != null && b()) {
            jfVar.a(b);
            this.f1171a.b(jfVar);
            jfVar.b();
        }
        if (this.f1174b != null) {
            jfVar.a(c);
            jfVar.a(this.f1174b);
            jfVar.b();
        }
        if (this.f1175c != null) {
            jfVar.a(d);
            jfVar.a(this.f1175c);
            jfVar.b();
        }
        jfVar.a(e);
        jfVar.a(this.f1170a);
        jfVar.b();
        if (this.f1176d != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1176d);
            jfVar.b();
        }
        if (this.f1177e != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1177e);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public boolean b() {
        return this.f1171a != null;
    }

    public boolean c() {
        return this.f1174b != null;
    }

    public boolean d() {
        return this.f1175c != null;
    }

    public boolean e() {
        return this.f1173a.get(0);
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof il)) {
            return m708a((il) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1176d != null;
    }

    public boolean g() {
        return this.f1177e != null;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionSendFeedbackResult(");
        boolean z2 = false;
        if (m707a()) {
            sb.append("debug:");
            String str = this.f1172a;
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
            hy hyVar = this.f1171a;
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
        String str2 = this.f1174b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1175c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("errorCode:");
        sb.append(this.f1170a);
        if (f()) {
            sb.append(", ");
            sb.append("reason:");
            String str4 = this.f1176d;
            if (str4 == null) {
                sb.append("null");
            } else {
                sb.append(str4);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("category:");
            String str5 = this.f1177e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        sb.append(")");
        return sb.toString();
    }
}
