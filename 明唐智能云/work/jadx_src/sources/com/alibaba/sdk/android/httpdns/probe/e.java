package com.alibaba.sdk.android.httpdns.probe;

import com.alibaba.sdk.android.httpdns.i;
import com.alibaba.sdk.android.httpdns.probe.IPProbeService;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes.dex */
public class e implements IPProbeService {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private AtomicLong f228a = new AtomicLong(0);
    private ConcurrentHashMap<String, Long> c = new ConcurrentHashMap<>();
    private b a = null;
    private f b = new f() { // from class: com.alibaba.sdk.android.httpdns.probe.e.1
        @Override // com.alibaba.sdk.android.httpdns.probe.f
        public void a(long j, c cVar) {
            if (cVar != null) {
                try {
                    if (!e.this.c.containsKey(cVar.getHostName()) || ((Long) e.this.c.get(cVar.getHostName())).longValue() != j) {
                        i.d("corresponding tasknumber not exists, drop the result");
                    } else if (cVar != null && cVar.getIps() != null && cVar.k() != null && cVar.l() != null && cVar.getHostName() != null) {
                        i.e("defultId:" + cVar.k() + ", selectedIp:" + cVar.l() + ", promote:" + (cVar.c() - cVar.d()));
                        e.this.a(cVar.getHostName(), cVar.k(), cVar.l(), cVar.c(), cVar.d(), cVar.getIps().length);
                        e.this.a.a(cVar.getHostName(), cVar.getIps());
                        e.this.c.remove(cVar.getHostName());
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, String str2, String str3, long j, long j2, int i) {
        com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
        if (bVarA != null) {
            bVarA.a(str, str2, str3, j, j2, i);
        }
    }

    @Override // com.alibaba.sdk.android.httpdns.probe.IPProbeService
    public IPProbeService.a getProbeStatus(String str) {
        return this.c.containsKey(str) ? IPProbeService.a.PROBING : IPProbeService.a.NO_PROBING;
    }

    @Override // com.alibaba.sdk.android.httpdns.probe.IPProbeService
    public void launchIPProbeTask(String str, int i, String[] strArr) {
        if (!com.alibaba.sdk.android.httpdns.a.a.a().f()) {
            i.f("ip probe is forbidden");
        } else {
            if (getProbeStatus(str) != IPProbeService.a.NO_PROBING) {
                i.f("already launch the same task, drop the task");
                return;
            }
            long jAddAndGet = this.f228a.addAndGet(1L);
            this.c.put(str, Long.valueOf(jAddAndGet));
            com.alibaba.sdk.android.httpdns.c.a().execute(new a(jAddAndGet, str, strArr, i, this.b));
        }
    }

    @Override // com.alibaba.sdk.android.httpdns.probe.IPProbeService
    public void setIPListUpdateCallback(b bVar) {
        this.a = bVar;
    }

    @Override // com.alibaba.sdk.android.httpdns.probe.IPProbeService
    public boolean stopIPProbeTask(String str) {
        if (!this.c.containsKey(str)) {
            return false;
        }
        i.d("stop ip probe task for host:" + str);
        this.c.remove(str);
        return true;
    }
}
