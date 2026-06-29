package io.dcloud.p036e.p038c;

import io.dcloud.common.DHInterface.IPdrModule;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* JADX INFO: renamed from: io.dcloud.e.c.e */
/* JADX INFO: loaded from: classes2.dex */
public class C2066e {

    /* JADX INFO: renamed from: a */
    private static C2066e f5534a;

    /* JADX INFO: renamed from: b */
    private volatile ConcurrentMap<String, IPdrModule> f5535b = new ConcurrentHashMap();

    private C2066e() {
    }

    /* JADX INFO: renamed from: b */
    public void m5765b() {
        Iterator<String> it = this.f5535b.keySet().iterator();
        while (it.hasNext()) {
            IPdrModule iPdrModuleRemove = this.f5535b.remove(it.next());
            if (iPdrModuleRemove != null) {
                iPdrModuleRemove.onDestroy();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static C2066e m5761a() {
        if (f5534a == null) {
            f5534a = new C2066e();
        }
        return f5534a;
    }

    /* JADX INFO: renamed from: a */
    public void m5764a(Map<String, Class<? extends IPdrModule>> map) {
        if (map != null) {
            for (String str : map.keySet()) {
                m5763a(str, map.get(str));
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5763a(String str, Class<? extends IPdrModule> cls) {
        if (cls != null) {
            try {
                this.f5535b.put(str, cls.newInstance());
            } catch (IllegalAccessException | InstantiationException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public IPdrModule m5762a(String str) {
        if (this.f5535b.containsKey(str)) {
            return this.f5535b.get(str);
        }
        return null;
    }
}
