package com.alibaba.sdk.android.httpdns;

import com.alibaba.sdk.android.httpdns.probe.IPProbeItem;
import com.alibaba.sdk.android.httpdns.probe.IPProbeService;
import com.xiaomi.mipush.sdk.Constants;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.ConcurrentSkipListSet;

/* JADX INFO: loaded from: classes.dex */
class d {
    private static d a = new d();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static IPProbeService f204a = com.alibaba.sdk.android.httpdns.probe.d.a(new com.alibaba.sdk.android.httpdns.probe.b() { // from class: com.alibaba.sdk.android.httpdns.d.1
        @Override // com.alibaba.sdk.android.httpdns.probe.b
        public void a(String str, String[] strArr) {
            e eVar;
            if (str == null || strArr == null || strArr.length == 0 || (eVar = (e) d.f205a.get(str)) == null) {
                return;
            }
            e eVar2 = new e(str, strArr, eVar.a(), eVar.b(), eVar.m113a(), eVar.getCacheKey());
            d.f205a.put(str, eVar2);
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < eVar2.getIps().length; i++) {
                sb.append(eVar2.getIps()[i] + Constants.ACCEPT_TIME_SEPARATOR_SP);
            }
            i.f("optimized host:" + str + ", ip:" + sb.toString());
        }
    });

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static ConcurrentMap<String, e> f205a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static ConcurrentSkipListSet<String> f206a;

    private d() {
        f205a = new ConcurrentHashMap();
        f206a = new ConcurrentSkipListSet<>();
    }

    static d a() {
        return a;
    }

    private IPProbeItem a(String str) {
        List<IPProbeItem> list = f.f211a;
        if (list == null) {
            return null;
        }
        for (int i = 0; i < list.size(); i++) {
            if (str.equals(list.get(i).getHostName())) {
                return list.get(i);
            }
        }
        return null;
    }

    private boolean a(com.alibaba.sdk.android.httpdns.b.e eVar) {
        return (System.currentTimeMillis() / 1000) - com.alibaba.sdk.android.httpdns.b.c.a(eVar.n) > 604800;
    }

    private boolean a(String str, e eVar) {
        IPProbeItem iPProbeItemA;
        if (eVar == null || eVar.getIps() == null || eVar.getIps().length <= 1 || f204a == null || (iPProbeItemA = a(str)) == null) {
            return false;
        }
        if (f204a.getProbeStatus(str) == IPProbeService.a.PROBING) {
            f204a.stopIPProbeTask(str);
        }
        i.f("START PROBE");
        f204a.launchIPProbeTask(str, iPProbeItemA.getPort(), eVar.getIps());
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        List<com.alibaba.sdk.android.httpdns.b.e> listA = com.alibaba.sdk.android.httpdns.b.b.a();
        String strI = com.alibaba.sdk.android.httpdns.b.b.i();
        for (com.alibaba.sdk.android.httpdns.b.e eVar : listA) {
            if (a(eVar)) {
                com.alibaba.sdk.android.httpdns.b.b.b(eVar);
            } else if (strI.equals(eVar.m)) {
                eVar.n = String.valueOf(System.currentTimeMillis() / 1000);
                e eVar2 = new e(eVar);
                f205a.put(eVar.host, eVar2);
                if (com.alibaba.sdk.android.httpdns.b.b.g()) {
                    com.alibaba.sdk.android.httpdns.b.b.b(eVar);
                }
                a(eVar.host, eVar2);
            }
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    e m105a(String str) {
        return f205a.get(str);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    ArrayList<String> m106a() {
        return new ArrayList<>(f205a.keySet());
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    void m107a() {
        if (com.alibaba.sdk.android.httpdns.b.b.m98a()) {
            c.a().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        d.this.b();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            });
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    void m108a(String str) {
        f206a.add(str);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    void m109a(String str, e eVar) {
        f205a.put(str, eVar);
        if (com.alibaba.sdk.android.httpdns.b.b.m98a()) {
            com.alibaba.sdk.android.httpdns.b.e eVarM112a = eVar.m112a();
            if ((eVarM112a.f200a == null || eVarM112a.f200a.size() <= 0) && (eVarM112a.f201b == null || eVarM112a.f201b.size() <= 0)) {
                com.alibaba.sdk.android.httpdns.b.b.b(eVarM112a);
            } else {
                com.alibaba.sdk.android.httpdns.b.b.a(eVarM112a);
            }
        }
        a(str, eVar);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    boolean m110a(String str) {
        return f206a.contains(str);
    }

    void b(String str) {
        f206a.remove(str);
    }

    void clear() {
        f205a.clear();
        f206a.clear();
    }

    int count() {
        return f205a.size();
    }
}
