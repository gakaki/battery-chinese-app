package com.taobao.monitor.adapter;

import com.mtxny.ibms.constant.URLConstant;
import com.taobao.monitor.procedure.IProcedure;
import com.taobao.monitor.procedure.ProcedureConfig;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.taobao.monitor.procedure.ProcedureManagerProxy;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: TBAPMAdapterSubTaskManager.java */
/* JADX INFO: loaded from: classes2.dex */
public class b {
    private static Map<String, a> a = new HashMap();
    private static Map<String, IProcedure> b = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private static boolean f343b = true;

    /* JADX INFO: compiled from: TBAPMAdapterSubTaskManager.java */
    private static class a {
        private long b;
        private long c;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f344c;
        private long cpuStartTime;
        private String d;
        private long startTime;

        private a() {
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    protected static void m211a() {
        async(new Runnable() { // from class: com.taobao.monitor.adapter.b.1
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = b.a.entrySet().iterator();
                while (it.hasNext()) {
                    Map.Entry entry = (Map.Entry) it.next();
                    String str = (String) entry.getKey();
                    a aVar = (a) entry.getValue();
                    if (aVar.b != 0) {
                        ProcedureConfig procedureConfigBuild = new ProcedureConfig.Builder().setIndependent(false).setUpload(false).setParentNeedStats(false).setParent(ProcedureManagerProxy.PROXY.getLauncherProcedure()).build();
                        IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(URLConstant.sp + str, procedureConfigBuild);
                        iProcedureCreateProcedure.begin();
                        iProcedureCreateProcedure.stage("taskStart", aVar.startTime);
                        iProcedureCreateProcedure.stage("cpuStartTime", aVar.cpuStartTime);
                        iProcedureCreateProcedure.addProperty("isMainThread", Boolean.valueOf(aVar.f344c));
                        iProcedureCreateProcedure.addProperty("threadName", aVar.d);
                        iProcedureCreateProcedure.stage("taskEnd", aVar.b);
                        iProcedureCreateProcedure.stage("cpuEndTime", aVar.c);
                        iProcedureCreateProcedure.end();
                        it.remove();
                    }
                }
                boolean unused = b.f343b = false;
            }
        });
    }

    private static void async(Runnable runnable) {
        com.taobao.monitor.a.a().handler().post(runnable);
    }
}
