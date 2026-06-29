package com.taobao.monitor.impl.processor.fragmentload;

import android.app.Activity;
import android.content.Intent;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.ali.ha.fulltrace.dump.DumpManager;
import com.ali.ha.fulltrace.event.DisplayedEvent;
import com.ali.ha.fulltrace.event.FPSEvent;
import com.ali.ha.fulltrace.event.FinishLoadPageEvent;
import com.ali.ha.fulltrace.event.OpenPageEvent;
import com.ali.ha.fulltrace.event.UsableEvent;
import com.taobao.monitor.impl.data.GlobalStats;
import com.taobao.monitor.impl.data.h;
import com.taobao.monitor.impl.processor.fragmentload.a;
import com.taobao.monitor.impl.processor.pageload.ProcedureManagerSetter;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.b;
import com.taobao.monitor.impl.trace.d;
import com.taobao.monitor.impl.trace.e;
import com.taobao.monitor.impl.trace.f;
import com.taobao.monitor.impl.trace.i;
import com.taobao.monitor.impl.trace.m;
import com.taobao.monitor.impl.trace.n;
import com.taobao.monitor.impl.util.TimeUtils;
import com.taobao.monitor.impl.util.TopicUtils;
import com.taobao.monitor.procedure.IProcedure;
import com.taobao.monitor.procedure.ProcedureConfig;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.umeng.umcrash.UMCrash;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: FragmentProcessor.java */
/* JADX INFO: loaded from: classes2.dex */
class d extends com.taobao.monitor.impl.processor.a implements h<Fragment>, a.InterfaceC0083a, b.a, d.a, e.a, f.a, i.a, m.a, n.a {
    private FPSEvent a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IDispatcher f387a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IProcedure f388a;
    private Fragment b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private IDispatcher f389b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private List<Integer> f390b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private long[] f391b;
    private int c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private IDispatcher f392c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private long[] f393c;
    private IDispatcher d;
    private IDispatcher e;
    private long f;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    private IDispatcher f394f;
    private long g;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    private IDispatcher f395g;
    private long h;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    private IDispatcher f396h;
    private boolean i;
    private int l;
    private int m;
    private int n;
    private int o;

    /* JADX INFO: renamed from: o, reason: collision with other field name */
    private boolean f397o;
    private int p;

    /* JADX INFO: renamed from: p, reason: collision with other field name */
    private boolean f398p;
    private String pageName;
    private int q;

    /* JADX INFO: renamed from: q, reason: collision with other field name */
    private boolean f399q;
    private int r;

    /* JADX INFO: renamed from: r, reason: collision with other field name */
    private boolean f400r;
    private int s;

    /* JADX INFO: renamed from: s, reason: collision with other field name */
    private boolean f401s;
    private int t;

    /* JADX INFO: renamed from: t, reason: collision with other field name */
    private boolean f402t;
    private int u;

    public d() {
        super(false);
        this.b = null;
        this.g = -1L;
        this.h = 0L;
        this.f391b = new long[2];
        this.f398p = true;
        this.f390b = new ArrayList();
        this.c = 0;
        this.l = 0;
        this.a = new FPSEvent();
        this.m = 0;
        this.f399q = true;
        this.f397o = true;
        this.f400r = true;
        this.f401s = true;
        this.f402t = true;
        this.i = false;
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void n() {
        super.n();
        IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(TopicUtils.getFullTopic("/pageLoad"), new ProcedureConfig.Builder().setIndependent(false).setUpload(true).setParentNeedStats(true).setParent(null).build());
        this.f388a = iProcedureCreateProcedure;
        iProcedureCreateProcedure.begin();
        this.f387a = a("ACTIVITY_EVENT_DISPATCHER");
        this.f389b = a("APPLICATION_LOW_MEMORY_DISPATCHER");
        this.e = a("FRAGMENT_USABLE_VISIBLE_DISPATCHER");
        this.f392c = a("ACTIVITY_FPS_DISPATCHER");
        this.d = a("APPLICATION_GC_DISPATCHER");
        this.f394f = a("APPLICATION_BACKGROUND_CHANGED_DISPATCHER");
        this.f395g = a("NETWORK_STAGE_DISPATCHER");
        this.f396h = a("IMAGE_STAGE_DISPATCHER");
        this.d.addListener(this);
        this.f389b.addListener(this);
        this.f387a.addListener(this);
        this.e.addListener(this);
        this.f392c.addListener(this);
        this.f394f.addListener(this);
        this.f395g.addListener(this);
        this.f396h.addListener(this);
        p();
        long[] jArr = this.f391b;
        jArr[0] = 0;
        jArr[1] = 0;
    }

    private void p() {
        this.f388a.stage("procedureStartTime", TimeUtils.currentTimeMillis());
        this.f388a.addProperty("errorCode", 1);
        this.f388a.addProperty("installType", GlobalStats.installType);
        this.f388a.addProperty("leaveType", DispatchConstants.OTHER);
    }

    private void o(Fragment fragment) {
        String simpleName = fragment.getClass().getSimpleName();
        this.pageName = simpleName;
        this.f388a.addProperty("pageName", simpleName);
        this.f388a.addProperty("fullPageName", fragment.getClass().getName());
        FragmentActivity activity = fragment.getActivity();
        if (activity != null) {
            Intent intent = activity.getIntent();
            if (intent != null) {
                String dataString = intent.getDataString();
                if (!TextUtils.isEmpty(dataString)) {
                    this.f388a.addProperty("schemaUrl", dataString);
                }
            }
            this.f388a.addProperty("activityName", activity.getClass().getSimpleName());
        }
        this.f388a.addProperty("isInterpretiveExecution", false);
        this.f388a.addProperty("isFirstLaunch", Boolean.valueOf(GlobalStats.isFirstLaunch));
        this.f388a.addProperty("isFirstLoad", Boolean.valueOf(GlobalStats.activityStatusManager.a(fragment.getClass().getName())));
        this.f388a.addProperty("lastValidTime", Long.valueOf(GlobalStats.lastValidTime));
        this.f388a.addProperty("lastValidPage", GlobalStats.lastValidPage);
        this.f388a.addProperty("loadType", "push");
    }

    @Override // com.taobao.monitor.impl.trace.f.a
    public void onLowMemory() {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f388a.event("onLowMemory", map);
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, MotionEvent motionEvent, long j) {
        Fragment fragment = this.b;
        if (fragment == null) {
            return;
        }
        try {
            if (activity == fragment.getActivity() && this.f397o) {
                this.f388a.stage("firstInteractiveTime", j);
                this.f388a.addProperty("firstInteractiveDuration", Long.valueOf(j - this.f));
                this.f388a.addProperty("leaveType", "touch");
                this.f388a.addProperty("errorCode", 0);
                this.f397o = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    /* JADX INFO: renamed from: o, reason: merged with bridge method [inline-methods] */
    public void a(Fragment fragment, long j) {
        if (this.f400r && fragment == this.b) {
            this.f388a.addProperty("pageInitDuration", Long.valueOf(j - this.f));
            this.f388a.stage("renderStartTime", j);
            this.f400r = false;
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Fragment fragment, float f, long j) {
        if (fragment == this.b) {
            this.f388a.addProperty("onRenderPercent", Float.valueOf(f));
            this.f388a.addProperty("drawPercentTime", Long.valueOf(j));
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Fragment fragment, int i, int i2, long j) {
        if (this.f401s && fragment == this.b && i == 2) {
            this.f388a.addProperty("interactiveDuration", Long.valueOf(j - this.f));
            this.f388a.addProperty("loadDuration", Long.valueOf(j - this.f));
            this.f388a.addProperty("usableChangeType", Integer.valueOf(i2));
            this.f388a.stage("interactiveTime", j);
            this.f388a.addProperty("errorCode", 0);
            this.f388a.addStatistic("totalRx", Long.valueOf(this.f391b[0]));
            this.f388a.addStatistic("totalTx", Long.valueOf(this.f391b[1]));
            this.f401s = false;
            UsableEvent usableEvent = new UsableEvent();
            usableEvent.duration = j - this.f;
            DumpManager.getInstance().append(usableEvent);
            List<Integer> list = this.f390b;
            if (list == null || list.size() == 0) {
                return;
            }
            Integer numValueOf = 0;
            Iterator<Integer> it = this.f390b.iterator();
            while (it.hasNext()) {
                numValueOf = Integer.valueOf(numValueOf.intValue() + it.next().intValue());
            }
            this.a.averageLoadFps = numValueOf.intValue() / this.f390b.size();
            this.m = this.f390b.size();
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Fragment fragment, int i, long j) {
        if (this.f402t && fragment == this.b && i == 2) {
            this.f388a.addProperty("displayDuration", Long.valueOf(j - this.f));
            this.f388a.stage("displayedTime", j);
            DumpManager.getInstance().append(new DisplayedEvent());
            this.f402t = false;
        }
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void o() {
        if (this.i) {
            return;
        }
        this.i = true;
        this.f388a.addProperty("totalVisibleDuration", Long.valueOf(this.h));
        this.f388a.stage("procedureEndTime", TimeUtils.currentTimeMillis());
        this.f388a.addStatistic("gcCount", Integer.valueOf(this.l));
        this.f388a.addStatistic("fps", this.f390b.toString());
        this.f388a.addStatistic("jankCount", Integer.valueOf(this.c));
        this.f388a.addStatistic("image", Integer.valueOf(this.n));
        this.f388a.addStatistic("imageOnRequest", Integer.valueOf(this.n));
        this.f388a.addStatistic("imageSuccessCount", Integer.valueOf(this.o));
        this.f388a.addStatistic("imageFailedCount", Integer.valueOf(this.p));
        this.f388a.addStatistic("imageCanceledCount", Integer.valueOf(this.q));
        this.f388a.addStatistic("network", Integer.valueOf(this.r));
        this.f388a.addStatistic("networkOnRequest", Integer.valueOf(this.r));
        this.f388a.addStatistic("networkSuccessCount", Integer.valueOf(this.s));
        this.f388a.addStatistic("networkFailedCount", Integer.valueOf(this.t));
        this.f388a.addStatistic("networkCanceledCount", Integer.valueOf(this.u));
        this.f389b.removeListener(this);
        this.f387a.removeListener(this);
        this.e.removeListener(this);
        this.f392c.removeListener(this);
        this.d.removeListener(this);
        this.f394f.removeListener(this);
        this.f396h.removeListener(this);
        this.f395g.removeListener(this);
        this.f388a.end();
        super.o();
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void b(int i) {
        if (this.f390b.size() >= 200 || !this.f399q) {
            return;
        }
        this.f390b.add(Integer.valueOf(i));
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void c(int i) {
        if (this.f399q) {
            this.c += i;
        }
    }

    @Override // com.taobao.monitor.impl.trace.e.a
    public void gc() {
        if (this.f399q) {
            this.l++;
        }
    }

    @Override // com.taobao.monitor.impl.trace.d.a
    public void c(int i, long j) {
        if (i == 1) {
            HashMap map = new HashMap(1);
            map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
            this.f388a.event("foreground2Background", map);
            o();
            return;
        }
        HashMap map2 = new HashMap(1);
        map2.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("background2Foreground", map2);
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, KeyEvent keyEvent, long j) {
        Fragment fragment = this.b;
        if (fragment == null) {
            return;
        }
        FragmentActivity activity2 = null;
        try {
            activity2 = fragment.getActivity();
        } catch (Exception unused) {
        }
        if (activity == activity2) {
            int action = keyEvent.getAction();
            int keyCode = keyEvent.getKeyCode();
            if (action == 0) {
                if (keyCode == 4 || keyCode == 3) {
                    if (keyCode == 3) {
                        this.f388a.addProperty("leaveType", "home");
                    } else {
                        this.f388a.addProperty("leaveType", "back");
                    }
                    HashMap map = new HashMap(2);
                    map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
                    map.put("key", Integer.valueOf(keyEvent.getKeyCode()));
                    this.f388a.event("keyEvent", map);
                }
            }
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void a(Fragment fragment, long j) {
        n();
        ProcedureManagerSetter.instance().setCurrentFragmentProcedure(this.f388a);
        this.f388a.stage("loadStartTime", j);
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentPreAttached", map);
        this.b = fragment;
        this.f = j;
        o(fragment);
        this.f393c = com.taobao.monitor.impl.data.f.a.a();
        OpenPageEvent openPageEvent = new OpenPageEvent();
        openPageEvent.pageName = fragment.getClass().getSimpleName();
        DumpManager.getInstance().append(openPageEvent);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void b(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentAttached", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void c(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentPreCreated", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void d(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentCreated", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void e(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentActivityCreated", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void f(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentViewCreated", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void g(Fragment fragment, long j) {
        ProcedureManagerSetter.instance().setCurrentFragmentProcedure(this.f388a);
        this.f399q = true;
        this.g = j;
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentStarted", map);
        if (this.f398p) {
            this.f398p = false;
            long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
            long[] jArr = this.f391b;
            long j2 = jArr[0];
            long j3 = jArrA[0];
            long[] jArr2 = this.f393c;
            jArr[0] = j2 + (j3 - jArr2[0]);
            jArr[1] = jArr[1] + (jArrA[1] - jArr2[1]);
        }
        this.f393c = com.taobao.monitor.impl.data.f.a.a();
        GlobalStats.lastValidPage = this.pageName;
        GlobalStats.lastValidTime = j;
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void h(Fragment fragment, long j) {
        ProcedureManagerSetter.instance().setCurrentFragmentProcedure(this.f388a);
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentResumed", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void i(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentPaused", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void j(Fragment fragment, long j) {
        this.f399q = false;
        this.h += j - this.g;
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentStopped", map);
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        long[] jArr = this.f391b;
        long j2 = jArr[0];
        long j3 = jArrA[0];
        long[] jArr2 = this.f393c;
        jArr[0] = j2 + (j3 - jArr2[0]);
        jArr[1] = jArr[1] + (jArrA[1] - jArr2[1]);
        this.f393c = jArrA;
        List<Integer> list = this.f390b;
        if (list != null && this.m > list.size()) {
            Integer numValueOf = 0;
            for (int i = this.m; i < this.f390b.size(); i++) {
                numValueOf = Integer.valueOf(numValueOf.intValue() + this.f390b.get(i).intValue());
            }
            this.a.averageUseFps = numValueOf.intValue() / (this.f390b.size() - this.m);
        }
        DumpManager.getInstance().append(this.a);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void k(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentSaveInstanceState", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void l(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentViewDestroyed", map);
    }

    @Override // com.taobao.monitor.impl.trace.m.a
    public void d(int i) {
        if (this.f399q) {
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
        if (this.f399q) {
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

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void m(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentDestroyed", map);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.InterfaceC0083a
    public void n(Fragment fragment, long j) {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        this.f388a.event("onFragmentDetached", map);
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        long[] jArr = this.f391b;
        long j2 = jArr[0];
        long j3 = jArrA[0];
        long[] jArr2 = this.f393c;
        jArr[0] = j2 + (j3 - jArr2[0]);
        jArr[1] = jArr[1] + (jArrA[1] - jArr2[1]);
        FinishLoadPageEvent finishLoadPageEvent = new FinishLoadPageEvent();
        finishLoadPageEvent.pageName = fragment.getClass().getSimpleName();
        DumpManager.getInstance().append(finishLoadPageEvent);
        o();
    }
}
