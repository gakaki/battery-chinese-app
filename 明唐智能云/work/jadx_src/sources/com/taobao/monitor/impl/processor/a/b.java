package com.taobao.monitor.impl.processor.a;

import android.app.Activity;
import com.mtxny.ibms.constant.URLConstant;
import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.data.h;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.d;
import com.taobao.monitor.impl.trace.e;
import com.taobao.monitor.impl.trace.f;
import com.taobao.monitor.impl.trace.i;
import com.taobao.monitor.impl.trace.m;
import com.taobao.monitor.impl.trace.n;
import com.taobao.monitor.impl.util.TimeUtils;
import com.taobao.monitor.impl.util.TopicUtils;
import com.taobao.monitor.performance.IWXApmAdapter;
import com.taobao.monitor.procedure.IProcedure;
import com.taobao.monitor.procedure.ProcedureConfig;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.taobao.monitor.procedure.ProcedureManagerProxy;
import com.umeng.umcrash.UMCrash;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: WeexProcessor.java */
/* JADX INFO: loaded from: classes2.dex */
public class b extends com.taobao.monitor.impl.processor.a implements h<Activity>, d.a, e.a, f.a, i.a, m.a, n.a, IWXApmAdapter {
    private IDispatcher a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IProcedure f371a;
    private IDispatcher b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private List<Integer> f372b;
    private int c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private IDispatcher f373c;
    private IDispatcher d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private boolean f374d;
    private long f;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    private IDispatcher f375f;
    private IDispatcher i;
    private int l;
    private int n;
    private int o;
    private int p;
    private int q;

    /* JADX INFO: renamed from: q, reason: collision with other field name */
    private boolean f376q;
    private int r;

    /* JADX INFO: renamed from: r, reason: collision with other field name */
    private boolean f377r;
    private int s;

    /* JADX INFO: renamed from: s, reason: collision with other field name */
    private boolean f378s;
    private int t;

    /* JADX INFO: renamed from: t, reason: collision with other field name */
    private boolean f379t;
    private final String type;
    private int u;

    public b(String str) {
        super(false);
        this.f372b = new ArrayList();
        this.c = 0;
        this.l = 0;
        this.f376q = true;
        this.f374d = false;
        this.f379t = true;
        this.f378s = true;
        this.f377r = true;
        this.type = str;
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void n() {
        super.n();
        this.f = TimeUtils.currentTimeMillis();
        ProcedureConfig procedureConfigBuild = new ProcedureConfig.Builder().setIndependent(true).setUpload(true).setParentNeedStats(true).setParent(ProcedureManagerProxy.PROXY.getCurrentActivityProcedure()).build();
        IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(TopicUtils.getFullTopic(URLConstant.sp + this.type), procedureConfigBuild);
        this.f371a = iProcedureCreateProcedure;
        iProcedureCreateProcedure.begin();
        this.f371a.stage("procedureStartTime", TimeUtils.currentTimeMillis());
        this.a = a("ACTIVITY_EVENT_DISPATCHER");
        this.b = a("APPLICATION_LOW_MEMORY_DISPATCHER");
        this.f373c = a("ACTIVITY_FPS_DISPATCHER");
        this.d = a("APPLICATION_GC_DISPATCHER");
        this.f375f = a("APPLICATION_BACKGROUND_CHANGED_DISPATCHER");
        this.i = a("ACTIVITY_USABLE_VISIBLE_DISPATCHER");
        this.d.addListener(this);
        this.b.addListener(this);
        this.a.addListener(this);
        this.f373c.addListener(this);
        this.f375f.addListener(this);
        this.i.addListener(this);
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void o() {
        if (!this.f374d) {
            this.f371a.stage("procedureEndTime", TimeUtils.currentTimeMillis());
            this.f371a.addStatistic("gcCount", Integer.valueOf(this.l));
            this.f371a.addStatistic("fps", this.f372b.toString());
            this.f371a.addStatistic("jankCount", Integer.valueOf(this.c));
            this.f371a.addStatistic("imgLoadCount", Integer.valueOf(this.n));
            this.f371a.addStatistic("imgLoadSuccessCount", Integer.valueOf(this.o));
            this.f371a.addStatistic("imgLoadFailCount", Integer.valueOf(this.p));
            this.f371a.addStatistic("imgLoadCancelCount", Integer.valueOf(this.q));
            this.f371a.addStatistic("networkRequestCount", Integer.valueOf(this.r));
            this.f371a.addStatistic("networkRequestSuccessCount", Integer.valueOf(this.s));
            this.f371a.addStatistic("networkRequestFailCount", Integer.valueOf(this.t));
            this.f371a.addStatistic("networkRequestCancelCount", Integer.valueOf(this.u));
            this.b.removeListener(this);
            this.a.removeListener(this);
            this.f373c.removeListener(this);
            this.d.removeListener(this);
            this.f375f.removeListener(this);
            this.i.removeListener(this);
            this.f371a.end();
            super.o();
        }
        this.f374d = true;
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void onStart(String str) {
        n();
        this.f371a.addProperty("instanceId", str);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void onEnd() {
        o();
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void onEvent(String str, Object obj) {
        HashMap map = new HashMap();
        map.put(str, obj);
        this.f371a.event(str, map);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void onStage(String str, long j) {
        this.f371a.stage(str, j);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void addProperty(String str, Object obj) {
        this.f371a.addProperty(str, obj);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void addStatistic(String str, double d) {
        this.f371a.addStatistic(str, Double.valueOf(d));
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void addBiz(String str, Map<String, Object> map) {
        this.f371a.addBiz(str, map);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void addBizAbTest(String str, Map<String, Object> map) {
        this.f371a.addBizAbTest(str, map);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void addBizStage(String str, Map<String, Object> map) {
        this.f371a.addBizStage(str, map);
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void onStart() {
        this.f376q = true;
    }

    @Override // com.taobao.monitor.performance.IWXApmAdapter
    public void onStop() {
        this.f376q = false;
    }

    @Override // com.taobao.monitor.impl.trace.f.a
    public void onLowMemory() {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f371a.event("onLowMemory", map);
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void b(int i) {
        if (this.f372b.size() >= 200 || !this.f376q) {
            return;
        }
        this.f372b.add(Integer.valueOf(i));
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void c(int i) {
        if (this.f376q) {
            this.c += i;
        }
    }

    @Override // com.taobao.monitor.impl.trace.e.a
    public void gc() {
        this.l++;
    }

    @Override // com.taobao.monitor.impl.trace.d.a
    public void c(int i, long j) {
        if (i == 1) {
            HashMap map = new HashMap(1);
            map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
            this.f371a.event("foreground2Background", map);
            Global.instance().handler().post(new Runnable() { // from class: com.taobao.monitor.impl.processor.a.b.1
                @Override // java.lang.Runnable
                public void run() {
                    b.this.o();
                }
            });
            return;
        }
        HashMap map2 = new HashMap(1);
        map2.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f371a.event("background2Foreground", map2);
    }

    @Override // com.taobao.monitor.impl.trace.m.a
    public void d(int i) {
        if (this.f376q) {
            if (i == 0) {
                this.n++;
                return;
            }
            if (i == 1) {
                this.o++;
            } else if (i == 2) {
                this.p++;
            } else if (i == 3) {
                this.q++;
            }
        }
    }

    @Override // com.taobao.monitor.impl.trace.n.a
    public void e(int i) {
        if (this.f376q) {
            if (i == 0) {
                this.r++;
                return;
            }
            if (i == 1) {
                this.s++;
            } else if (i == 2) {
                this.t++;
            } else if (i == 3) {
                this.u++;
            }
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Activity activity, int i, long j) {
        if (this.f379t && this.f376q && i == 2) {
            this.f371a.addProperty("displayDuration", Long.valueOf(j - this.f));
            this.f371a.stage("displayedTime", j);
            this.f379t = false;
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Activity activity, int i, int i2, long j) {
        if (this.f378s && this.f376q && i == 2) {
            this.f371a.addProperty("interactiveDuration", Long.valueOf(j - this.f));
            this.f371a.addProperty("loadDuration", Long.valueOf(j - this.f));
            this.f371a.addProperty("usableChangeType", Integer.valueOf(i2));
            this.f371a.stage("interactiveTime", j);
            this.f378s = false;
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public void a(Activity activity, long j) {
        if (this.f377r && this.f376q) {
            this.f371a.addProperty("pageInitDuration", Long.valueOf(j - this.f));
            this.f371a.stage("renderStartTime", j);
            this.f377r = false;
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Activity activity, float f, long j) {
        if (this.f376q) {
            this.f371a.addProperty("onRenderPercent", Float.valueOf(f));
            this.f371a.addProperty("drawPercentTime", Long.valueOf(j));
        }
    }
}
