package com.xiaomi.clientreport.manager;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.xiaomi.clientreport.data.Config;
import com.xiaomi.clientreport.data.EventClientReport;
import com.xiaomi.clientreport.data.PerfClientReport;
import com.xiaomi.clientreport.processor.IEventProcessor;
import com.xiaomi.clientreport.processor.IPerfProcessor;
import com.xiaomi.push.al;
import com.xiaomi.push.bp;
import com.xiaomi.push.bq;
import com.xiaomi.push.br;
import com.xiaomi.push.bs;
import com.xiaomi.push.bt;
import com.xiaomi.push.bw;
import com.xiaomi.push.m;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes2.dex */
public class a {
    private static final int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static volatile a f478a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f479a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Config f480a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IEventProcessor f481a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IPerfProcessor f482a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f483a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ExecutorService f485a = Executors.newSingleThreadExecutor();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private HashMap<String, HashMap<String, com.xiaomi.clientreport.data.a>> f484a = new HashMap<>();
    private HashMap<String, ArrayList<com.xiaomi.clientreport.data.a>> b = new HashMap<>();

    static {
        a = m.m767a() ? 30 : 10;
    }

    private a(Context context) {
        this.f479a = context;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int a() {
        HashMap<String, ArrayList<com.xiaomi.clientreport.data.a>> map = this.b;
        if (map == null) {
            return 0;
        }
        Iterator<String> it = map.keySet().iterator();
        int size = 0;
        while (it.hasNext()) {
            ArrayList<com.xiaomi.clientreport.data.a> arrayList = this.b.get(it.next());
            size += arrayList != null ? arrayList.size() : 0;
        }
        return size;
    }

    public static a a(Context context) {
        if (f478a == null) {
            synchronized (a.class) {
                if (f478a == null) {
                    f478a = new a(context);
                }
            }
        }
        return f478a;
    }

    private void a(al.a aVar, int i) {
        al.a(this.f479a).b(aVar, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int b() {
        HashMap<String, HashMap<String, com.xiaomi.clientreport.data.a>> map = this.f484a;
        int i = 0;
        if (map != null) {
            Iterator<String> it = map.keySet().iterator();
            while (it.hasNext()) {
                HashMap<String, com.xiaomi.clientreport.data.a> map2 = this.f484a.get(it.next());
                if (map2 != null) {
                    Iterator<String> it2 = map2.keySet().iterator();
                    while (it2.hasNext()) {
                        com.xiaomi.clientreport.data.a aVar = map2.get(it2.next());
                        if (aVar instanceof PerfClientReport) {
                            i = (int) (((long) i) + ((PerfClientReport) aVar).perfCounts);
                        }
                    }
                }
            }
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(EventClientReport eventClientReport) {
        IEventProcessor iEventProcessor = this.f481a;
        if (iEventProcessor != null) {
            iEventProcessor.mo243a(eventClientReport);
            if (a() < 10) {
                a(new d(this), a);
            } else {
                d();
                al.a(this.f479a).m314a("100888");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(PerfClientReport perfClientReport) {
        IPerfProcessor iPerfProcessor = this.f482a;
        if (iPerfProcessor != null) {
            iPerfProcessor.mo243a(perfClientReport);
            if (b() < 10) {
                a(new f(this), a);
            } else {
                e();
                al.a(this.f479a).m314a("100889");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        try {
            this.f481a.b();
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.d("we: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        try {
            this.f482a.b();
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.d("wp: " + e.getMessage());
        }
    }

    private void f() {
        if (a(this.f479a).m240a().isEventUploadSwitchOpen()) {
            bq bqVar = new bq(this.f479a);
            int eventUploadFrequency = (int) a(this.f479a).m240a().getEventUploadFrequency();
            if (eventUploadFrequency < 1800) {
                eventUploadFrequency = AMapException.CODE_AMAP_CLIENT_ERRORCODE_MISSSING;
            }
            if (System.currentTimeMillis() - bw.a(this.f479a).a("sp_client_report_status", "event_last_upload_time", 0L) > eventUploadFrequency * 1000) {
                al.a(this.f479a).a(new h(this, bqVar), 10);
            }
            synchronized (a.class) {
                if (!al.a(this.f479a).a((al.a) bqVar, eventUploadFrequency)) {
                    al.a(this.f479a).m314a("100886");
                    al.a(this.f479a).a((al.a) bqVar, eventUploadFrequency);
                }
            }
        }
    }

    private void g() {
        if (a(this.f479a).m240a().isPerfUploadSwitchOpen()) {
            br brVar = new br(this.f479a);
            int perfUploadFrequency = (int) a(this.f479a).m240a().getPerfUploadFrequency();
            if (perfUploadFrequency < 1800) {
                perfUploadFrequency = AMapException.CODE_AMAP_CLIENT_ERRORCODE_MISSSING;
            }
            if (System.currentTimeMillis() - bw.a(this.f479a).a("sp_client_report_status", "perf_last_upload_time", 0L) > perfUploadFrequency * 1000) {
                al.a(this.f479a).a(new i(this, brVar), 15);
            }
            synchronized (a.class) {
                if (!al.a(this.f479a).a((al.a) brVar, perfUploadFrequency)) {
                    al.a(this.f479a).m314a("100887");
                    al.a(this.f479a).a((al.a) brVar, perfUploadFrequency);
                }
            }
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized Config m240a() {
        if (this.f480a == null) {
            this.f480a = Config.defaultConfig(this.f479a);
        }
        return this.f480a;
    }

    public EventClientReport a(int i, String str) {
        EventClientReport eventClientReport = new EventClientReport();
        eventClientReport.eventContent = str;
        eventClientReport.eventTime = System.currentTimeMillis();
        eventClientReport.eventType = i;
        eventClientReport.eventId = bp.a(6);
        eventClientReport.production = 1000;
        eventClientReport.reportType = 1001;
        eventClientReport.clientInterfaceId = "E100004";
        eventClientReport.setAppPackageName(this.f479a.getPackageName());
        eventClientReport.setSdkVersion(this.f483a);
        return eventClientReport;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m241a() {
        a(this.f479a).f();
        a(this.f479a).g();
    }

    public void a(Config config, IEventProcessor iEventProcessor, IPerfProcessor iPerfProcessor) {
        this.f480a = config;
        this.f481a = iEventProcessor;
        this.f482a = iPerfProcessor;
        iEventProcessor.setEventMap(this.b);
        this.f482a.setPerfMap(this.f484a);
    }

    public void a(EventClientReport eventClientReport) {
        if (m240a().isEventUploadSwitchOpen()) {
            this.f485a.execute(new b(this, eventClientReport));
        }
    }

    public void a(PerfClientReport perfClientReport) {
        if (m240a().isPerfUploadSwitchOpen()) {
            this.f485a.execute(new c(this, perfClientReport));
        }
    }

    public void a(String str) {
        this.f483a = str;
    }

    public void a(boolean z, boolean z2, long j, long j2) {
        Config config = this.f480a;
        if (config != null) {
            if (z == config.isEventUploadSwitchOpen() && z2 == this.f480a.isPerfUploadSwitchOpen() && j == this.f480a.getEventUploadFrequency() && j2 == this.f480a.getPerfUploadFrequency()) {
                return;
            }
            long eventUploadFrequency = this.f480a.getEventUploadFrequency();
            long perfUploadFrequency = this.f480a.getPerfUploadFrequency();
            Config configBuild = Config.getBuilder().setAESKey(bt.a(this.f479a)).setEventEncrypted(this.f480a.isEventEncrypted()).setEventUploadSwitchOpen(z).setEventUploadFrequency(j).setPerfUploadSwitchOpen(z2).setPerfUploadFrequency(j2).build(this.f479a);
            this.f480a = configBuild;
            if (!configBuild.isEventUploadSwitchOpen()) {
                al.a(this.f479a).m314a("100886");
            } else if (eventUploadFrequency != configBuild.getEventUploadFrequency()) {
                com.xiaomi.channel.commonutils.logger.b.c(this.f479a.getPackageName() + "reset event job " + configBuild.getEventUploadFrequency());
                f();
            }
            if (!this.f480a.isPerfUploadSwitchOpen()) {
                al.a(this.f479a).m314a("100887");
                return;
            }
            if (perfUploadFrequency != configBuild.getPerfUploadFrequency()) {
                com.xiaomi.channel.commonutils.logger.b.c(this.f479a.getPackageName() + " reset perf job " + configBuild.getPerfUploadFrequency());
                g();
            }
        }
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public void m242b() {
        if (m240a().isEventUploadSwitchOpen()) {
            bs bsVar = new bs();
            bsVar.a(this.f479a);
            bsVar.a(this.f481a);
            this.f485a.execute(bsVar);
        }
    }

    public void c() {
        if (m240a().isPerfUploadSwitchOpen()) {
            bs bsVar = new bs();
            bsVar.a(this.f482a);
            bsVar.a(this.f479a);
            this.f485a.execute(bsVar);
        }
    }
}
