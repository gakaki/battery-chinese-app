package com.xiaomi.push;

import java.io.Serializable;
import java.util.BitSet;

/* JADX INFO: loaded from: classes2.dex */
public class hr implements iu<hr, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public long f956a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public hl f957a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public String f958a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BitSet f959a = new BitSet(1);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f955a = new jk("DataCollectionItem");
    private static final jc a = new jc("", (byte) 10, 1);
    private static final jc b = new jc("", (byte) 8, 2);
    private static final jc c = new jc("", (byte) 11, 3);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hr hrVar) {
        int iA;
        int iA2;
        int iA3;
        if (!getClass().equals(hrVar.getClass())) {
            return getClass().getName().compareTo(hrVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m616a()).compareTo(Boolean.valueOf(hrVar.m616a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (m616a() && (iA3 = iv.a(this.f956a, hrVar.f956a)) != 0) {
            return iA3;
        }
        int iCompareTo2 = Boolean.valueOf(b()).compareTo(Boolean.valueOf(hrVar.b()));
        if (iCompareTo2 != 0) {
            return iCompareTo2;
        }
        if (b() && (iA2 = iv.a(this.f957a, hrVar.f957a)) != 0) {
            return iA2;
        }
        int iCompareTo3 = Boolean.valueOf(c()).compareTo(Boolean.valueOf(hrVar.c()));
        if (iCompareTo3 != 0) {
            return iCompareTo3;
        }
        if (!c() || (iA = iv.a(this.f958a, hrVar.f958a)) == 0) {
            return 0;
        }
        return iA;
    }

    public hr a(long j) {
        this.f956a = j;
        a(true);
        return this;
    }

    public hr a(hl hlVar) {
        this.f957a = hlVar;
        return this;
    }

    public hr a(String str) {
        this.f958a = str;
        return this;
    }

    public String a() {
        return this.f958a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m615a() throws jg {
        if (this.f957a == null) {
            throw new jg("Required field 'collectionType' was not present! Struct: " + toString());
        }
        if (this.f958a != null) {
            return;
        }
        throw new jg("Required field 'content' was not present! Struct: " + toString());
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x003e  */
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
            if (r1 != 0) goto L33
            r5.f()
            boolean r5 = r4.m616a()
            if (r5 == 0) goto L18
            r4.m615a()
            return
        L18:
            com.xiaomi.push.jg r5 = new com.xiaomi.push.jg
            java.lang.StringBuilder r0 = new java.lang.StringBuilder
            r0.<init>()
            java.lang.String r1 = "Required field 'collectedAt' was not found in serialized data! Struct: "
            r0.append(r1)
            java.lang.String r1 = r4.toString()
            r0.append(r1)
            java.lang.String r0 = r0.toString()
            r5.<init>(r0)
            throw r5
        L33:
            short r1 = r0.f1270a
            r2 = 1
            if (r1 == r2) goto L62
            r2 = 2
            if (r1 == r2) goto L51
            r2 = 3
            if (r1 == r2) goto L44
        L3e:
            byte r0 = r0.a
            com.xiaomi.push.ji.a(r5, r0)
            goto L71
        L44:
            byte r1 = r0.a
            r2 = 11
            if (r1 != r2) goto L3e
            java.lang.String r0 = r5.mo756a()
            r4.f958a = r0
            goto L71
        L51:
            byte r1 = r0.a
            r2 = 8
            if (r1 != r2) goto L3e
            int r0 = r5.mo749a()
            com.xiaomi.push.hl r0 = com.xiaomi.push.hl.a(r0)
            r4.f957a = r0
            goto L71
        L62:
            byte r1 = r0.a
            r3 = 10
            if (r1 != r3) goto L3e
            long r0 = r5.mo750a()
            r4.f956a = r0
            r4.a(r2)
        L71:
            r5.g()
            goto L3
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.hr.a(com.xiaomi.push.jf):void");
    }

    public void a(boolean z) {
        this.f959a.set(0, z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m616a() {
        return this.f959a.get(0);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m617a(hr hrVar) {
        if (hrVar == null || this.f956a != hrVar.f956a) {
            return false;
        }
        boolean zB = b();
        boolean zB2 = hrVar.b();
        if ((zB || zB2) && !(zB && zB2 && this.f957a.equals(hrVar.f957a))) {
            return false;
        }
        boolean zC = c();
        boolean zC2 = hrVar.c();
        if (zC || zC2) {
            return zC && zC2 && this.f958a.equals(hrVar.f958a);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m615a();
        jfVar.a(f955a);
        jfVar.a(a);
        jfVar.a(this.f956a);
        jfVar.b();
        if (this.f957a != null) {
            jfVar.a(b);
            jfVar.mo760a(this.f957a.a());
            jfVar.b();
        }
        if (this.f958a != null) {
            jfVar.a(c);
            jfVar.a(this.f958a);
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public boolean b() {
        return this.f957a != null;
    }

    public boolean c() {
        return this.f958a != null;
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof hr)) {
            return m617a((hr) obj);
        }
        return false;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("DataCollectionItem(");
        sb.append("collectedAt:");
        sb.append(this.f956a);
        sb.append(", ");
        sb.append("collectionType:");
        hl hlVar = this.f957a;
        if (hlVar == null) {
            sb.append("null");
        } else {
            sb.append(hlVar);
        }
        sb.append(", ");
        sb.append("content:");
        String str = this.f958a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        sb.append(")");
        return sb.toString();
    }
}
