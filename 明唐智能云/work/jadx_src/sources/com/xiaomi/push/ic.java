package com.xiaomi.push;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ic implements iu<ic, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<hr> f1060a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1059a = new jk("XmPushActionCollectData");
    private static final jc a = new jc("", com.umeng.analytics.pro.bz.m, 1);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ic icVar) {
        int iA;
        if (!getClass().equals(icVar.getClass())) {
            return getClass().getName().compareTo(icVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m659a()).compareTo(Boolean.valueOf(icVar.m659a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (!m659a() || (iA = iv.a(this.f1060a, icVar.f1060a)) == 0) {
            return 0;
        }
        return iA;
    }

    public ic a(List<hr> list) {
        this.f1060a = list;
        return this;
    }

    public void a() throws jg {
        if (this.f1060a != null) {
            return;
        }
        throw new jg("Required field 'dataCollectionItems' was not present! Struct: " + toString());
    }

    @Override // com.xiaomi.push.iu
    public void a(jf jfVar) throws jg {
        jfVar.mo755a();
        while (true) {
            jc jcVarMo751a = jfVar.mo751a();
            if (jcVarMo751a.a == 0) {
                jfVar.f();
                a();
                return;
            }
            if (jcVarMo751a.f1270a == 1 && jcVarMo751a.a == 15) {
                jd jdVarMo752a = jfVar.mo752a();
                this.f1060a = new ArrayList(jdVarMo752a.f1271a);
                for (int i = 0; i < jdVarMo752a.f1271a; i++) {
                    hr hrVar = new hr();
                    hrVar.a(jfVar);
                    this.f1060a.add(hrVar);
                }
                jfVar.i();
            } else {
                ji.a(jfVar, jcVarMo751a.a);
            }
            jfVar.g();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m659a() {
        return this.f1060a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m660a(ic icVar) {
        if (icVar == null) {
            return false;
        }
        boolean zM659a = m659a();
        boolean zM659a2 = icVar.m659a();
        if (zM659a || zM659a2) {
            return zM659a && zM659a2 && this.f1060a.equals(icVar.f1060a);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        a();
        jfVar.a(f1059a);
        if (this.f1060a != null) {
            jfVar.a(a);
            jfVar.a(new jd((byte) 12, this.f1060a.size()));
            Iterator<hr> it = this.f1060a.iterator();
            while (it.hasNext()) {
                it.next().b(jfVar);
            }
            jfVar.e();
            jfVar.b();
        }
        jfVar.c();
        jfVar.mo759a();
    }

    public boolean equals(Object obj) {
        if (obj != null && (obj instanceof ic)) {
            return m660a((ic) obj);
        }
        return false;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("XmPushActionCollectData(");
        sb.append("dataCollectionItems:");
        List<hr> list = this.f1060a;
        if (list == null) {
            sb.append("null");
        } else {
            sb.append(list);
        }
        sb.append(")");
        return sb.toString();
    }
}
