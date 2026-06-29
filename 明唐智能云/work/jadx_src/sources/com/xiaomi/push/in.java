package com.xiaomi.push;

import java.io.Serializable;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class in implements iu<in, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hy f1193a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f1194a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<String> f1195a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f1196b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    public String f1197c;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    public String f1198d;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    public String f1199e;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    public String f1200f;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1192a = new jk("XmPushActionSubscription");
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
    public int compareTo(in inVar) {
        int iA;
        int iA2;
        int iA3;
        int iA4;
        int iA5;
        int iA6;
        int iA7;
        int iA8;
        if (!getClass().equals(inVar.getClass())) {
            return getClass().getName().compareTo(inVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m718a()).compareTo(Boolean.valueOf(inVar.m718a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m718a() && (iA8 = iv.a(this.f1194a, inVar.f1194a)) != 0) {
            return iA8;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(inVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA7 = iv.a(this.f1193a, inVar.f1193a)) != 0) {
            return iA7;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(inVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (c() && (iA6 = iv.a(this.f1196b, inVar.f1196b)) != 0) {
            return iA6;
        }
        int iCompareTo4 = Boolean.valueOf(d()).compareTo(Boolean.valueOf(inVar.d()));
        if (iCompareTo4 != 0) {
            return iCompareTo4;
        }
        if (d() && (iA5 = iv.a(this.f1197c, inVar.f1197c)) != 0) {
            return iA5;
        }
        int iCompareTo5 = Boolean.valueOf(e()).compareTo(Boolean.valueOf(inVar.e()));
        if (iCompareTo5 != 0) {
            return iCompareTo5;
        }
        if (e() && (iA4 = iv.a(this.f1198d, inVar.f1198d)) != 0) {
            return iA4;
        }
        int iCompareTo6 = Boolean.valueOf(f()).compareTo(Boolean.valueOf(inVar.f()));
        if (iCompareTo6 != 0) {
            return iCompareTo6;
        }
        if (f() && (iA3 = iv.a(this.f1199e, inVar.f1199e)) != 0) {
            return iA3;
        }
        int iCompareTo7 = Boolean.valueOf(g()).compareTo(Boolean.valueOf(inVar.g()));
        if (iCompareTo7 != 0) {
            return iCompareTo7;
        }
        if (g() && (iA2 = iv.a(this.f1200f, inVar.f1200f)) != 0) {
            return iA2;
        }
        int iCompareTo8 = Boolean.valueOf(h()).compareTo(Boolean.valueOf(inVar.h()));
        if (iCompareTo8 != 0) {
            return iCompareTo8;
        }
        if (!h() || (iA = iv.a(this.f1195a, inVar.f1195a)) == 0) {
            return 0;
        }
        return iA;
    }

    public in a(String str) {
        this.f1196b = str;
        return this;
    }

    public void a() throws jg {
        if (this.f1196b == null) {
            throw new jg("Required field 'id' was not present! Struct: " + toString());
        }
        if (this.f1197c == null) {
            throw new jg("Required field 'appId' was not present! Struct: " + toString());
        }
        if (this.f1198d != null) {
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
            r4.f1195a = r1
            r1 = 0
        L34:
            int r2 = r0.f1271a
            if (r1 >= r2) goto L44
            java.lang.String r2 = r5.mo756a()
            java.util.List<java.lang.String> r3 = r4.f1195a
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
            r4.f1200f = r0
            goto L9a
        L53:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1199e = r0
            goto L9a
        L5e:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1198d = r0
            goto L9a
        L69:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1197c = r0
            goto L9a
        L74:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1196b = r0
            goto L9a
        L7f:
            byte r1 = r0.a
            r2 = 12
            if (r1 != r2) goto L19
            com.xiaomi.push.hy r0 = new com.xiaomi.push.hy
            r0.<init>()
            r4.f1193a = r0
            r0.a(r5)
            goto L9a
        L90:
            byte r1 = r0.a
            if (r1 != r2) goto L19
            java.lang.String r0 = r5.mo756a()
            r4.f1194a = r0
        L9a:
            r5.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.in.a(com.xiaomi.push.jf):void");
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m718a() {
        return this.f1194a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m719a(in inVar) {
        if (inVar == null) {
            return false;
        }
        boolean zM718a = m718a();
        boolean zM718a2 = inVar.m718a();
        if ((zM718a || zM718a2) && !(zM718a && zM718a2 && this.f1194a.equals(inVar.f1194a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = inVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f1193a.m649a(inVar.f1193a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = inVar.c();
        if ((zC || zC2) && !(zC && zC2 && this.f1196b.equals(inVar.f1196b))) {
            return false;
        }
        boolean zD = d();
        boolean zD2 = inVar.d();
        if ((zD || zD2) && !(zD && zD2 && this.f1197c.equals(inVar.f1197c))) {
            return false;
        }
        boolean zE = e();
        boolean zE2 = inVar.e();
        if ((zE || zE2) && !(zE && zE2 && this.f1198d.equals(inVar.f1198d))) {
            return false;
        }
        boolean zF = f();
        boolean zF2 = inVar.f();
        if ((zF || zF2) && !(zF && zF2 && this.f1199e.equals(inVar.f1199e))) {
            return false;
        }
        boolean zG = g();
        boolean zG2 = inVar.g();
        if ((zG || zG2) && !(zG && zG2 && this.f1200f.equals(inVar.f1200f))) {
            return false;
        }
        boolean zH = h();
        boolean zH2 = inVar.h();
        if (zH || zH2) {
            return zH && zH2 && this.f1195a.equals(inVar.f1195a);
        }
        return true;
    }

    public in b(String str) {
        this.f1197c = str;
        return this;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        a();
        jfVar.a(f1192a);
        if (this.f1194a != null && m718a()) {
            jfVar.a(a);
            jfVar.a(this.f1194a);
            jfVar.b();
        }
        if (this.f1193a != null && b()) {
            jfVar.a(b);
            this.f1193a.b(jfVar);
            jfVar.b();
        }
        if (this.f1196b != null) {
            jfVar.a(c);
            jfVar.a(this.f1196b);
            jfVar.b();
        }
        if (this.f1197c != null) {
            jfVar.a(d);
            jfVar.a(this.f1197c);
            jfVar.b();
        }
        if (this.f1198d != null) {
            jfVar.a(e);
            jfVar.a(this.f1198d);
            jfVar.b();
        }
        if (this.f1199e != null && f()) {
            jfVar.a(f);
            jfVar.a(this.f1199e);
            jfVar.b();
        }
        if (this.f1200f != null && g()) {
            jfVar.a(g);
            jfVar.a(this.f1200f);
            jfVar.b();
        }
        if (this.f1195a != null && h()) {
            jfVar.a(h);
            jfVar.a(new jd((byte) 11, this.f1195a.size()));
            Iterator<String> it = this.f1195a.iterator();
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
        return this.f1193a != null;
    }

    public in c(String str) {
        this.f1198d = str;
        return this;
    }

    public boolean c() {
        return this.f1196b != null;
    }

    public in d(String str) {
        this.f1199e = str;
        return this;
    }

    public boolean d() {
        return this.f1197c != null;
    }

    public in e(String str) {
        this.f1200f = str;
        return this;
    }

    public boolean e() {
        return this.f1198d != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof in)) {
            return m719a((in) obj);
        }
        return false;
    }

    public boolean f() {
        return this.f1199e != null;
    }

    public boolean g() {
        return this.f1200f != null;
    }

    public boolean h() {
        return this.f1195a != null;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        boolean z;
        StringBuilder sb = new StringBuilder("XmPushActionSubscription(");
        boolean z2 = false;
        if (m718a()) {
            sb.append("debug:");
            String str = this.f1194a;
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
            hy hyVar = this.f1193a;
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
        String str2 = this.f1196b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("appId:");
        String str3 = this.f1197c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("topic:");
        String str4 = this.f1198d;
        if (str4 == null) {
            sb.append("null");
        } else {
            sb.append(str4);
        }
        if (f()) {
            sb.append(", ");
            sb.append("packageName:");
            String str5 = this.f1199e;
            if (str5 == null) {
                sb.append("null");
            } else {
                sb.append(str5);
            }
        }
        if (g()) {
            sb.append(", ");
            sb.append("category:");
            String str6 = this.f1200f;
            if (str6 == null) {
                sb.append("null");
            } else {
                sb.append(str6);
            }
        }
        if (h()) {
            sb.append(", ");
            sb.append("aliases:");
            List<String> list = this.f1195a;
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
