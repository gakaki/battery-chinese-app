package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.C0670gp;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gq */
/* JADX INFO: compiled from: RequestCacheWorker.java */
/* JADX INFO: loaded from: classes.dex */
class C0671gq {

    /* JADX INFO: renamed from: a */
    private boolean f1143a = true;

    /* JADX INFO: renamed from: b */
    private long f1144b = 86400;

    /* JADX INFO: renamed from: c */
    private int f1145c = 10;

    /* JADX INFO: renamed from: d */
    private long f1146d = 0;

    /* JADX INFO: renamed from: e */
    private final LinkedHashMap<C0670gp.b, Object> f1147e = new LinkedHashMap<>();

    /* JADX INFO: renamed from: f */
    private final Object f1148f = new Object();

    /* JADX INFO: renamed from: g */
    private final LinkedHashMap<C0670gp.b, Object> f1149g = new LinkedHashMap<>();

    /* JADX INFO: renamed from: h */
    private final Object f1150h = new Object();

    /* JADX INFO: renamed from: i */
    private ArrayList<String> f1151i = new ArrayList<>();

    public C0671gq(String... strArr) {
        m2131a(strArr);
    }

    /* JADX INFO: renamed from: a */
    private void m2131a(String... strArr) {
        this.f1146d = System.currentTimeMillis();
        this.f1147e.clear();
        this.f1151i.clear();
        for (String str : strArr) {
            if (str != null) {
                this.f1151i.add(str);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    protected boolean mo2137a(LinkedHashMap<C0670gp.b, Object> linkedHashMap, C0670gp.b bVar) {
        if (linkedHashMap == null || bVar == null) {
            return false;
        }
        return linkedHashMap.containsKey(bVar);
    }

    /* JADX INFO: renamed from: b */
    protected Object mo2138b(LinkedHashMap<C0670gp.b, Object> linkedHashMap, C0670gp.b bVar) {
        if (linkedHashMap == null || bVar == null) {
            return null;
        }
        return linkedHashMap.get(bVar);
    }

    /* JADX INFO: renamed from: c */
    protected Object mo2140c(LinkedHashMap<C0670gp.b, Object> linkedHashMap, C0670gp.b bVar) {
        if (linkedHashMap == null || bVar == null) {
            return null;
        }
        return linkedHashMap.remove(bVar);
    }

    /* JADX INFO: renamed from: a */
    public final C0670gp.c m2134a(C0670gp.b bVar) {
        if (!this.f1143a || bVar == null || !m2139b(bVar)) {
            return null;
        }
        m2132b();
        synchronized (this.f1148f) {
            if (mo2137a(this.f1147e, bVar)) {
                return new C0670gp.c(mo2138b(this.f1147e, bVar), true);
            }
            synchronized (this.f1150h) {
                if (mo2137a(this.f1149g, bVar)) {
                    while (!mo2137a(this.f1147e, bVar) && mo2137a(this.f1149g, bVar)) {
                        try {
                            this.f1150h.wait(1000L);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                } else {
                    this.f1149g.put(bVar, null);
                }
            }
            return new C0670gp.c(mo2138b(this.f1147e, bVar), false);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2136a(C0670gp.b bVar, Object obj) {
        if (this.f1143a && bVar != null && m2139b(bVar)) {
            m2133b(bVar, obj);
            synchronized (this.f1150h) {
                mo2140c(this.f1149g, bVar);
                this.f1150h.notify();
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m2133b(C0670gp.b bVar, Object obj) {
        synchronized (this.f1148f) {
            m2130a();
            m2132b();
            this.f1147e.put(bVar, obj);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m2130a() {
        C0670gp.b next;
        int size = this.f1147e.size();
        if (size <= 0 || size < this.f1145c) {
            return;
        }
        Iterator<C0670gp.b> it = this.f1147e.keySet().iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                if (next != null) {
                    break;
                }
            }
        }
        mo2140c(this.f1147e, next);
    }

    /* JADX INFO: renamed from: b */
    private void m2132b() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if ((jCurrentTimeMillis - this.f1146d) / 1000 > this.f1144b) {
            this.f1147e.clear();
            this.f1146d = jCurrentTimeMillis;
        }
    }

    /* JADX INFO: renamed from: b */
    public final boolean m2139b(C0670gp.b bVar) {
        if (bVar != null && bVar.f1139a != null) {
            for (String str : this.f1151i) {
                if (str != null && bVar.f1139a.contains(str)) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public void mo2135a(C0670gp.a aVar) {
        if (aVar != null) {
            this.f1143a = aVar.m2126a();
            this.f1144b = aVar.m2127b();
            this.f1145c = aVar.m2128c();
        }
    }
}
