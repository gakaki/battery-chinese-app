package com.autonavi.extra;

import android.text.TextUtils;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.autonavi.extra.b */
/* JADX INFO: compiled from: AMapExtraInterfaceManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C1134b {

    /* JADX INFO: renamed from: a */
    private List<InterfaceC1133a> f4426a = new ArrayList();

    /* JADX INFO: renamed from: a */
    public final void m4766a() {
        synchronized (C1134b.class) {
            List<InterfaceC1133a> list = this.f4426a;
            if (list != null) {
                list.add(null);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4767b() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m4768c() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m4769d() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m4770e() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
        }
    }

    /* JADX INFO: renamed from: f */
    public final void m4771f() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
            this.f4426a.clear();
        }
    }

    /* JADX INFO: renamed from: g */
    public final String m4772g() {
        String string;
        synchronized (C1134b.class) {
            StringBuffer stringBuffer = new StringBuffer();
            for (InterfaceC1133a interfaceC1133a : this.f4426a) {
                if (interfaceC1133a != null) {
                    String strM4764a = interfaceC1133a.m4764a();
                    if (!TextUtils.isEmpty(strM4764a)) {
                        stringBuffer.append(strM4764a);
                        if (!strM4764a.endsWith(";")) {
                            stringBuffer.append(";");
                        }
                    }
                }
            }
            string = stringBuffer.toString();
        }
        return string;
    }

    /* JADX INFO: renamed from: h */
    public final void m4773h() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
        }
    }

    /* JADX INFO: renamed from: i */
    public final void m4774i() {
        synchronized (C1134b.class) {
            Iterator<InterfaceC1133a> it = this.f4426a.iterator();
            while (it.hasNext()) {
                it.next();
            }
        }
    }

    /* JADX INFO: renamed from: j */
    public final Object m4775j() {
        Object objM4765b;
        synchronized (C1134b.class) {
            for (InterfaceC1133a interfaceC1133a : this.f4426a) {
                if (interfaceC1133a != null && (objM4765b = interfaceC1133a.m4765b()) != null) {
                    return objM4765b;
                }
            }
            return null;
        }
    }
}
