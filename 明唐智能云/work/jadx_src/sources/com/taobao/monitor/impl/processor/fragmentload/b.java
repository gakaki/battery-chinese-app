package com.taobao.monitor.impl.processor.fragmentload;

import android.app.Activity;
import android.content.Intent;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import com.taobao.monitor.impl.data.GlobalStats;
import com.taobao.monitor.impl.processor.fragmentload.a;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.b;
import com.taobao.monitor.impl.trace.e;
import com.taobao.monitor.impl.trace.f;
import com.taobao.monitor.impl.trace.i;
import com.taobao.monitor.impl.util.TimeUtils;
import com.taobao.monitor.impl.util.TopicUtils;
import com.taobao.monitor.procedure.IProcedure;
import com.taobao.monitor.procedure.ProcedureConfig;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.umeng.umcrash.UMCrash;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: compiled from: FragmentPopProcessor.java */
/* JADX INFO: loaded from: classes2.dex */
class b extends com.taobao.monitor.impl.processor.a implements a.b, b.a, e.a, f.a, i.a {
    private IDispatcher a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IProcedure f382a;
    private Fragment b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private IDispatcher f383b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private List<Integer> f384b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private long[] f385b;
    private int c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private IDispatcher f386c;
    private IDispatcher d;
    private long f;
    private long g;
    private long h;
    private int l;
    private boolean o;
    private String pageName;

    public b() {
        super(false);
        this.b = null;
        this.g = -1L;
        this.h = 0L;
        this.f385b = new long[2];
        this.f384b = new ArrayList();
        this.c = 0;
        this.l = 0;
        this.o = true;
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void n() {
        super.n();
        IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(TopicUtils.getFullTopic("/pageLoad"), new ProcedureConfig.Builder().setIndependent(false).setUpload(true).setParentNeedStats(false).setParent(null).build());
        this.f382a = iProcedureCreateProcedure;
        iProcedureCreateProcedure.begin();
        this.a = a("ACTIVITY_EVENT_DISPATCHER");
        this.f383b = a("APPLICATION_LOW_MEMORY_DISPATCHER");
        this.f386c = a("ACTIVITY_FPS_DISPATCHER");
        IDispatcher iDispatcherA = a("APPLICATION_GC_DISPATCHER");
        this.d = iDispatcherA;
        iDispatcherA.addListener(this);
        this.f383b.addListener(this);
        this.a.addListener(this);
        this.f386c.addListener(this);
        p();
    }

    private void p() {
        this.f382a.stage("procedureStartTime", TimeUtils.currentTimeMillis());
        this.f382a.addProperty("errorCode", 1);
        this.f382a.addProperty("installType", GlobalStats.installType);
    }

    private void o(Fragment fragment) {
        Intent intent;
        String simpleName = fragment.getClass().getSimpleName();
        this.pageName = simpleName;
        this.f382a.addProperty("pageName", simpleName);
        this.f382a.addProperty("fullPageName", fragment.getClass().getName());
        FragmentActivity activity = fragment.getActivity();
        if (activity != null && (intent = activity.getIntent()) != null) {
            String dataString = intent.getDataString();
            if (TextUtils.isEmpty(dataString)) {
                this.f382a.addProperty("schemaUrl", dataString);
            }
        }
        this.f382a.addProperty("isInterpretiveExecution", false);
        this.f382a.addProperty("isFirstLaunch", Boolean.valueOf(GlobalStats.isFirstLaunch));
        this.f382a.addProperty("isFirstLoad", Boolean.valueOf(GlobalStats.activityStatusManager.a(com.taobao.monitor.impl.util.a.a(activity))));
        this.f382a.addProperty("jumpTime", Long.valueOf(GlobalStats.jumpTime));
        this.f382a.addProperty("lastValidTime", Long.valueOf(GlobalStats.lastValidTime));
        this.f382a.addProperty("lastValidPage", GlobalStats.lastValidPage);
        this.f382a.addProperty("loadType", "pop");
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.b
    public void g(Fragment fragment) {
        n();
        o(fragment);
        long jCurrentTimeMillis = TimeUtils.currentTimeMillis();
        this.f = jCurrentTimeMillis;
        this.g = jCurrentTimeMillis;
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f382a.event("onFragmentStarted", map);
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        long[] jArr = this.f385b;
        jArr[0] = jArrA[0];
        jArr[1] = jArrA[1];
        this.f382a.stage("loadStartTime", this.f);
        long jCurrentTimeMillis2 = TimeUtils.currentTimeMillis();
        this.f382a.addProperty("pageInitDuration", Long.valueOf(jCurrentTimeMillis2 - this.f));
        this.f382a.stage("renderStartTime", jCurrentTimeMillis2);
        long jCurrentTimeMillis3 = TimeUtils.currentTimeMillis();
        this.f382a.addProperty("interactiveDuration", Long.valueOf(jCurrentTimeMillis3 - this.f));
        this.f382a.addProperty("loadDuration", Long.valueOf(jCurrentTimeMillis3 - this.f));
        this.f382a.stage("interactiveTime", jCurrentTimeMillis3);
        this.f382a.addProperty("displayDuration", Long.valueOf(TimeUtils.currentTimeMillis() - this.f));
        this.f382a.stage("displayedTime", this.f);
    }

    @Override // com.taobao.monitor.impl.processor.fragmentload.a.b
    public void j(Fragment fragment) {
        this.h += TimeUtils.currentTimeMillis() - this.g;
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f382a.event("onFragmentStopped", map);
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        long[] jArr = this.f385b;
        jArr[0] = jArrA[0] - jArr[0];
        jArr[1] = jArrA[1] - jArr[1];
        this.f382a.addProperty("totalVisibleDuration", Long.valueOf(this.h));
        this.f382a.addProperty("errorCode", 0);
        this.f382a.addStatistic("totalRx", Long.valueOf(this.f385b[0]));
        this.f382a.addStatistic("totalTx", Long.valueOf(this.f385b[1]));
        o();
    }

    @Override // com.taobao.monitor.impl.trace.f.a
    public void onLowMemory() {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f382a.event("onLowMemory", map);
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, MotionEvent motionEvent, long j) {
        Fragment fragment = this.b;
        if (fragment != null && activity == fragment.getActivity() && this.o) {
            this.f382a.stage("firstInteractiveTime", j);
            this.f382a.addProperty("firstInteractiveDuration", Long.valueOf(j - this.f));
            this.o = false;
        }
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void o() {
        this.f382a.stage("procedureEndTime", TimeUtils.currentTimeMillis());
        this.f382a.addStatistic("gcCount", Integer.valueOf(this.l));
        this.f382a.addStatistic("fps", this.f384b.toString());
        this.f382a.addStatistic("jankCount", Integer.valueOf(this.c));
        this.f383b.removeListener(this);
        this.a.removeListener(this);
        this.f386c.removeListener(this);
        this.d.removeListener(this);
        this.f382a.end();
        super.o();
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void b(int i) {
        if (this.f384b.size() < 60) {
            this.f384b.add(Integer.valueOf(i));
        }
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void c(int i) {
        this.c += i;
    }

    @Override // com.taobao.monitor.impl.trace.e.a
    public void gc() {
        this.l++;
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, KeyEvent keyEvent, long j) {
        if (keyEvent.getAction() == 0) {
            if (keyEvent.getKeyCode() == 4 || keyEvent.getKeyCode() == 3) {
                HashMap map = new HashMap(2);
                map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
                map.put("key", Integer.valueOf(keyEvent.getKeyCode()));
                this.f382a.event("keyEvent", map);
            }
        }
    }
}
