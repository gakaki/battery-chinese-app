package com.xiaomi.push;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ih implements iu<ih, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<hs> f1098a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f1097a = new jk("XmPushActionNormalConfig");
    private static final jc a = new jc("", com.umeng.analytics.pro.bz.m, 1);

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(ih ihVar) {
        int iA;
        if (!getClass().equals(ihVar.getClass())) {
            return getClass().getName().compareTo(ihVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m684a()).compareTo(Boolean.valueOf(ihVar.m684a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (!m684a() || (iA = iv.a(this.f1098a, ihVar.f1098a)) == 0) {
            return 0;
        }
        return iA;
    }

    public List<hs> a() {
        return this.f1098a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m683a() throws jg {
        if (this.f1098a != null) {
            return;
        }
        throw new jg("Required field 'normalConfigs' was not present! Struct: " + toString());
    }

    @Override // com.xiaomi.push.iu
    public void a(jf jfVar) throws jg {
        jfVar.mo755a();
        while (true) {
            jc jcVarMo751a = jfVar.mo751a();
            if (jcVarMo751a.a == 0) {
                jfVar.f();
                m683a();
                return;
            }
            if (jcVarMo751a.f1270a == 1 && jcVarMo751a.a == 15) {
                jd jdVarMo752a = jfVar.mo752a();
                this.f1098a = new ArrayList(jdVarMo752a.f1271a);
                for (int i = 0; i < jdVarMo752a.f1271a; i++) {
                    hs hsVar = new hs();
                    hsVar.a(jfVar);
                    this.f1098a.add(hsVar);
                }
                jfVar.i();
            } else {
                ji.a(jfVar, jcVarMo751a.a);
            }
            jfVar.g();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m684a() {
        return this.f1098a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m685a(ih ihVar) {
        if (ihVar == null) {
            return false;
        }
        boolean zM684a = m684a();
        boolean zM684a2 = ihVar.m684a();
        if (zM684a || zM684a2) {
            return zM684a && zM684a2 && this.f1098a.equals(ihVar.f1098a);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m683a();
        jfVar.a(f1097a);
        if (this.f1098a != null) {
            jfVar.a(a);
            jfVar.a(new jd((byte) 12, this.f1098a.size()));
            Iterator<hs> it = this.f1098a.iterator();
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
        if (obj != null && (obj instanceof ih)) {
            return m685a((ih) obj);
        }
        return false;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("XmPushActionNormalConfig(");
        sb.append("normalConfigs:");
        List<hs> list = this.f1098a;
        if (list == null) {
            sb.append("null");
        } else {
            sb.append(list);
        }
        sb.append(")");
        return sb.toString();
    }
}
