package com.amap.api.col.p1093sl;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.r */
/* JADX INFO: compiled from: AmapDelegateListenerManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0877r {

    /* JADX INFO: renamed from: a */
    private ConcurrentHashMap<Integer, a> f2689a = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: com.amap.api.col.3sl.r$a */
    /* JADX INFO: compiled from: AmapDelegateListenerManager.java */
    private class a<T> {

        /* JADX INFO: renamed from: a */
        public List<T> f2690a = Collections.synchronizedList(new ArrayList());

        /* JADX INFO: renamed from: b */
        public T f2691b = null;

        public a() {
        }
    }

    /* JADX INFO: renamed from: a */
    public final <T> void m3648a(Integer num, T t) {
        ConcurrentHashMap<Integer, a> concurrentHashMap;
        if (t == null || (concurrentHashMap = this.f2689a) == null) {
            return;
        }
        try {
            a aVar = concurrentHashMap.get(num);
            if (aVar == null) {
                aVar = new a();
                this.f2689a.putIfAbsent(num, aVar);
            }
            if (aVar.f2690a == null || aVar.f2690a.contains(t)) {
                return;
            }
            aVar.f2690a.add(t);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public final <T> void m3649b(Integer num, T t) {
        ConcurrentHashMap<Integer, a> concurrentHashMap;
        a aVar;
        if (t == null || (concurrentHashMap = this.f2689a) == null) {
            return;
        }
        try {
            if (!concurrentHashMap.containsKey(num) || (aVar = this.f2689a.get(num)) == null || aVar.f2690a == null || !aVar.f2690a.contains(t)) {
                return;
            }
            aVar.f2690a.remove(t);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final <T> void m3647a(Integer num) {
        a aVar;
        try {
            if (!this.f2689a.containsKey(num) || (aVar = this.f2689a.get(num)) == null || aVar.f2690a == null) {
                return;
            }
            aVar.f2690a.clear();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final <T> List<T> m3644a(int i) {
        try {
            a aVar = this.f2689a.get(Integer.valueOf(i));
            if (aVar != null) {
                return aVar.f2690a;
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public final <T> void m3646a(int i, T t) {
        ConcurrentHashMap<Integer, a> concurrentHashMap = this.f2689a;
        if (concurrentHashMap == null) {
            return;
        }
        try {
            a aVar = concurrentHashMap.get(Integer.valueOf(i));
            if (aVar == null) {
                aVar = new a();
                this.f2689a.putIfAbsent(Integer.valueOf(i), aVar);
            }
            if (aVar.f2691b == t) {
                return;
            }
            m3649b(Integer.valueOf(i), aVar.f2691b);
            aVar.f2691b = t;
            m3648a(Integer.valueOf(i), t);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final <T> void m3645a() {
        ConcurrentHashMap<Integer, a> concurrentHashMap = this.f2689a;
        if (concurrentHashMap == null) {
            return;
        }
        try {
            Iterator<Map.Entry<Integer, a>> it = concurrentHashMap.entrySet().iterator();
            while (it.hasNext()) {
                a value = it.next().getValue();
                value.f2690a.clear();
                value.f2691b = null;
            }
            this.f2689a.clear();
        } catch (Throwable unused) {
        }
    }
}
