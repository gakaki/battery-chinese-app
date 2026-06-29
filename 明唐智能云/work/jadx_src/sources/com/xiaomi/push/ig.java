package com.xiaomi.push;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ig implements iu<ig, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<hu> f1096a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1095a = new jk("XmPushActionCustomConfig");
    private static final jc a = new jc("", com.umeng.analytics.pro.bz.m, 1);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ig igVar) {
        int iA;
        if (!getClass().equals(igVar.getClass())) {
            return getClass().getName().compareTo(igVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m681a()).compareTo(Boolean.valueOf(igVar.m681a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (!m681a() || (iA = iv.a(this.f1096a, igVar.f1096a)) == 0) {
            return 0;
        }
        return iA;
    }

    public List<hu> a() {
        return this.f1096a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m680a() throws jg {
        if (this.f1096a != null) {
            return;
        }
        throw new jg("Required field 'customConfigs' was not present! Struct: " + toString());
    }

    @Override // com.xiaomi.push.iu
    public void a(jf jfVar) throws jg {
        jfVar.mo755a();
        while (true) {
            jc jcVarMo751a = jfVar.mo751a();
            if (jcVarMo751a.a == 0) {
                jfVar.f();
                m680a();
                return;
            }
            if (jcVarMo751a.f1270a == 1 && jcVarMo751a.a == 15) {
                jd jdVarMo752a = jfVar.mo752a();
                this.f1096a = new ArrayList(jdVarMo752a.f1271a);
                for (int i = 0; i < jdVarMo752a.f1271a; i++) {
                    hu huVar = new hu();
                    huVar.a(jfVar);
                    this.f1096a.add(huVar);
                }
                jfVar.i();
            } else {
                ji.a(jfVar, jcVarMo751a.a);
            }
            jfVar.g();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m681a() {
        return this.f1096a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m682a(ig igVar) {
        if (igVar == null) {
            return false;
        }
        boolean zM681a = m681a();
        boolean zM681a2 = igVar.m681a();
        if (zM681a || zM681a2) {
            return zM681a && zM681a2 && this.f1096a.equals(igVar.f1096a);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m680a();
        jfVar.a(f1095a);
        if (this.f1096a != null) {
            jfVar.a(a);
            jfVar.a(new jd((byte) 12, this.f1096a.size()));
            Iterator<hu> it = this.f1096a.iterator();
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
        if (obj != null && (obj instanceof ig)) {
            return m682a((ig) obj);
        }
        return false;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("XmPushActionCustomConfig(");
        sb.append("customConfigs:");
        List<hu> list = this.f1096a;
        if (list == null) {
            sb.append("null");
        } else {
            sb.append(list);
        }
        sb.append(")");
        return sb.toString();
    }
}
