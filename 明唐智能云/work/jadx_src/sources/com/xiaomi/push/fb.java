package com.xiaomi.push;

import java.io.Serializable;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class fb implements iu<fb, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f810a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<fa> f811a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    public String f812b;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f809a = new jk("StatsEvents");
    private static final jc a = new jc("", (byte) 11, 1);
    private static final jc b = new jc("", (byte) 11, 2);
    private static final jc c = new jc("", com.umeng.analytics.pro.bz.m, 3);

    public fb() {
    }

    public fb(String str, List<fa> list) {
        this();
        this.f810a = str;
        this.f811a = list;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(fb fbVar) {
        int iA;
        int iA2;
        int iA3;
        if (!getClass().equals(fbVar.getClass())) {
            return getClass().getName().compareTo(fbVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m525a()).compareTo(Boolean.valueOf(fbVar.m525a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m525a() && (iA3 = iv.a(this.f810a, fbVar.f810a)) != 0) {
            return iA3;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(fbVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA2 = iv.a(this.f812b, fbVar.f812b)) != 0) {
            return iA2;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(fbVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (!c() || (iA = iv.a(this.f811a, fbVar.f811a)) == 0) {
            return 0;
        }
        return iA;
    }

    public fb a(String str) {
        this.f812b = str;
        return this;
    }

    public void a() throws jg {
        if (this.f810a == null) {
            throw new jg("Required field 'uuid' was not present! Struct: " + toString());
        }
        if (this.f811a != null) {
            return;
        }
        throw new jg("Required field 'events' was not present! Struct: " + toString());
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x001f  */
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
            r3 = 1
            if (r1 == r3) goto L5c
            r3 = 2
            if (r1 == r3) goto L51
            r2 = 3
            if (r1 == r2) goto L25
        L1f:
            byte r0 = r0.a
            com.xiaomi.push.ji.a(r5, r0)
            goto L66
        L25:
            byte r1 = r0.a
            r2 = 15
            if (r1 != r2) goto L1f
            com.xiaomi.push.jd r0 = r5.mo752a()
            java.util.ArrayList r1 = new java.util.ArrayList
            int r2 = r0.f1271a
            r1.<init>(r2)
            r4.f811a = r1
            r1 = 0
        L39:
            int r2 = r0.f1271a
            if (r1 >= r2) goto L4d
            com.xiaomi.push.fa r2 = new com.xiaomi.push.fa
            r2.<init>()
            r2.a(r5)
            java.util.List<com.xiaomi.push.fa> r3 = r4.f811a
            r3.add(r2)
            int r1 = r1 + 1
            goto L39
        L4d:
            r5.i()
            goto L66
        L51:
            byte r1 = r0.a
            if (r1 != r2) goto L1f
            java.lang.String r0 = r5.mo756a()
            r4.f812b = r0
            goto L66
        L5c:
            byte r1 = r0.a
            if (r1 != r2) goto L1f
            java.lang.String r0 = r5.mo756a()
            r4.f810a = r0
        L66:
            r5.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.fb.a(com.xiaomi.push.jf):void");
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m525a() {
        return this.f810a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m526a(fb fbVar) {
        if (fbVar == null) {
            return false;
        }
        boolean zM525a = m525a();
        boolean zM525a2 = fbVar.m525a();
        if ((zM525a || zM525a2) && !(zM525a && zM525a2 && this.f810a.equals(fbVar.f810a))) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = fbVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f812b.equals(fbVar.f812b))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = fbVar.c();
        if (zC || zC2) {
            return zC && zC2 && this.f811a.equals(fbVar.f811a);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) {
        a();
        jfVar.a(f809a);
        if (this.f810a != null) {
            jfVar.a(a);
            jfVar.a(this.f810a);
            jfVar.b();
        }
        if (this.f812b != null && b()) {
            jfVar.a(b);
            jfVar.a(this.f812b);
            jfVar.b();
        }
        if (this.f811a != null) {
            jfVar.a(c);
            jfVar.a(new jd((byte) 12, this.f811a.size()));
            Iterator<fa> it = this.f811a.iterator();
            while (it.hasNext()) {
                it.next().b(jfVar);
            }
            jfVar.e();
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public boolean b() {
        return this.f812b != null;
    }

    public boolean c() {
        return this.f811a != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof fb)) {
            return m526a((fb) obj);
        }
        return false;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("StatsEvents(");
        sb.append("uuid:");
        String str = this.f810a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        if (b()) {
            sb.append(", ");
            sb.append("operator:");
            String str2 = this.f812b;
            if (str2 == null) {
                sb.append("null");
            } else {
                sb.append(str2);
            }
        }
        sb.append(", ");
        sb.append("events:");
        List<fa> list = this.f811a;
        if (list == null) {
            sb.append("null");
        } else {
            sb.append(list);
        }
        sb.append(")");
        return sb.toString();
    }
}
