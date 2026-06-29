package com.alibaba.mtl.appmonitor.c;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: BalancedPool.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private static a a = new a();
    private Map<Class<? extends b>, c<? extends b>> o = new HashMap();

    public static a a() {
        return a;
    }

    private a() {
    }

    public <T extends b> T a(Class<T> cls, Object... objArr) throws IllegalAccessException, InstantiationException {
        T tNewInstance = (T) a(cls).a();
        if (tNewInstance == null) {
            try {
                tNewInstance = cls.newInstance();
            } catch (Exception e) {
                com.alibaba.mtl.appmonitor.b.b.m74a((Throwable) e);
            }
        }
        if (tNewInstance != null) {
            tNewInstance.fill(objArr);
        }
        return tNewInstance;
    }

    public <T extends b> void a(T t) {
        if (t == null || (t instanceof e) || (t instanceof d)) {
            return;
        }
        a(t.getClass()).a(t);
    }

    private synchronized <T extends b> c<T> a(Class<T> cls) {
        c<T> cVar;
        cVar = (c) this.o.get(cls);
        if (cVar == null) {
            cVar = new c<>();
            this.o.put(cls, cVar);
        }
        return cVar;
    }
}
