package com.xiaomi.push;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class hm implements iu<hm, Object>, Serializable, Cloneable {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public List<hn> f935a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final jk f934a = new jk("ClientUploadData");
    private static final jc a = new jc("", com.umeng.analytics.pro.bz.m, 1);

    public int a() {
        List<hn> list = this.f935a;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(hm hmVar) {
        int iA;
        if (!getClass().equals(hmVar.getClass())) {
            return getClass().getName().compareTo(hmVar.getClass().getName());
        }
        int iCompareTo = Boolean.valueOf(m603a()).compareTo(Boolean.valueOf(hmVar.m603a()));
        if (iCompareTo != 0) {
            return iCompareTo;
        }
        if (!m603a() || (iA = iv.a(this.f935a, hmVar.f935a)) == 0) {
            return 0;
        }
        return iA;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m602a() throws jg {
        if (this.f935a != null) {
            return;
        }
        throw new jg("Required field 'uploadDataItems' was not present! Struct: " + toString());
    }

    public void a(hn hnVar) {
        if (this.f935a == null) {
            this.f935a = new ArrayList();
        }
        this.f935a.add(hnVar);
    }

    @Override // com.xiaomi.push.iu
    public void a(jf jfVar) throws jg {
        jfVar.mo755a();
        while (true) {
            jc jcVarMo751a = jfVar.mo751a();
            if (jcVarMo751a.a == 0) {
                jfVar.f();
                m602a();
                return;
            }
            if (jcVarMo751a.f1270a == 1 && jcVarMo751a.a == 15) {
                jd jdVarMo752a = jfVar.mo752a();
                this.f935a = new ArrayList(jdVarMo752a.f1271a);
                for (int i = 0; i < jdVarMo752a.f1271a; i++) {
                    hn hnVar = new hn();
                    hnVar.a(jfVar);
                    this.f935a.add(hnVar);
                }
                jfVar.i();
            } else {
                ji.a(jfVar, jcVarMo751a.a);
            }
            jfVar.g();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m603a() {
        return this.f935a != null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m604a(hm hmVar) {
        if (hmVar == null) {
            return false;
        }
        boolean zM603a = m603a();
        boolean zM603a2 = hmVar.m603a();
        if (zM603a || zM603a2) {
            return zM603a && zM603a2 && this.f935a.equals(hmVar.f935a);
        }
        return true;
    }

    @Override // com.xiaomi.push.iu
    public void b(jf jfVar) throws jg {
        m602a();
        jfVar.a(f934a);
        if (this.f935a != null) {
            jfVar.a(a);
            jfVar.a(new jd((byte) 12, this.f935a.size()));
            Iterator<hn> it = this.f935a.iterator();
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
        if (obj != null && (obj instanceof hm)) {
            return m604a((hm) obj);
        }
        return false;
    }

    public int hashCode() {
        return 0;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("ClientUploadData(");
        sb.append("uploadDataItems:");
        List<hn> list = this.f935a;
        if (list == null) {
            sb.append("null");
        } else {
            sb.append(list);
        }
        sb.append(")");
        return sb.toString();
    }
}
