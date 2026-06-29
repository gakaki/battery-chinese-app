package com.taobao.monitor.impl.processor.pageload;

import android.app.Activity;
import android.content.Intent;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import com.taobao.android.tlog.protocol.Constants;
import com.taobao.monitor.impl.data.GlobalStats;
import com.taobao.monitor.impl.processor.pageload.e;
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

/* JADX INFO: compiled from: PageLoadPopProcessor.java */
/* JADX INFO: loaded from: classes2.dex */
public class a extends com.taobao.monitor.impl.processor.a implements e.b, b.a, e.a, f.a, i.a {
    private IDispatcher a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IProcedure f421a;
    private IDispatcher b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private List<Integer> f422b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private long[] f423b;
    private int c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private IDispatcher f424c;
    private Activity d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private IDispatcher f425d;
    private long f;
    private long g;
    private long h;
    private int l;
    private boolean o;
    private String pageName;

    public a() {
        super(false);
        this.d = null;
        this.g = -1L;
        this.h = 0L;
        this.f423b = new long[2];
        this.f422b = new ArrayList();
        this.c = 0;
        this.l = 0;
        this.o = true;
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void n() {
        super.n();
        IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(TopicUtils.getFullTopic("/pageLoad"), new ProcedureConfig.Builder().setIndependent(false).setUpload(true).setParentNeedStats(false).setParent(null).build());
        this.f421a = iProcedureCreateProcedure;
        iProcedureCreateProcedure.begin();
        this.a = a("ACTIVITY_EVENT_DISPATCHER");
        this.b = a("APPLICATION_LOW_MEMORY_DISPATCHER");
        this.f424c = a("ACTIVITY_FPS_DISPATCHER");
        IDispatcher iDispatcherA = a("APPLICATION_GC_DISPATCHER");
        this.f425d = iDispatcherA;
        iDispatcherA.addListener(this);
        this.b.addListener(this);
        this.a.addListener(this);
        this.f424c.addListener(this);
        p();
    }

    private void p() {
        this.f421a.stage("procedureStartTime", TimeUtils.currentTimeMillis());
        this.f421a.addProperty("errorCode", 1);
        this.f421a.addProperty("installType", GlobalStats.installType);
    }

    private void b(Activity activity) {
        String strB = com.taobao.monitor.impl.util.a.b(activity);
        this.pageName = strB;
        this.f421a.addProperty("pageName", strB);
        this.f421a.addProperty("fullPageName", activity.getClass().getName());
        Intent intent = activity.getIntent();
        if (intent != null) {
            String dataString = intent.getDataString();
            if (TextUtils.isEmpty(dataString)) {
                this.f421a.addProperty("schemaUrl", dataString);
            }
        }
        this.f421a.addProperty("isInterpretiveExecution", false);
        this.f421a.addProperty("isFirstLaunch", Boolean.valueOf(GlobalStats.isFirstLaunch));
        this.f421a.addProperty("isFirstLoad", Boolean.valueOf(GlobalStats.activityStatusManager.a(com.taobao.monitor.impl.util.a.a(activity))));
        this.f421a.addProperty("jumpTime", Long.valueOf(GlobalStats.jumpTime));
        this.f421a.addProperty("lastValidTime", Long.valueOf(GlobalStats.lastValidTime));
        this.f421a.addProperty("lastValidPage", GlobalStats.lastValidPage);
        this.f421a.addProperty("loadType", "pop");
    }

    @Override // com.taobao.monitor.impl.processor.pageload.e.b
    public void onActivityStarted(Activity activity) {
        n();
        this.f = TimeUtils.currentTimeMillis();
        b(activity);
        this.g = this.f;
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f421a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STARTED, map);
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        long[] jArr = this.f423b;
        jArr[0] = jArrA[0];
        jArr[1] = jArrA[1];
        this.f421a.stage("loadStartTime", this.f);
        long jCurrentTimeMillis = TimeUtils.currentTimeMillis();
        this.f421a.addProperty("pageInitDuration", Long.valueOf(jCurrentTimeMillis - this.f));
        this.f421a.stage("renderStartTime", jCurrentTimeMillis);
        long jCurrentTimeMillis2 = TimeUtils.currentTimeMillis();
        this.f421a.addProperty("interactiveDuration", Long.valueOf(jCurrentTimeMillis2 - this.f));
        this.f421a.addProperty("loadDuration", Long.valueOf(jCurrentTimeMillis2 - this.f));
        this.f421a.stage("interactiveTime", jCurrentTimeMillis2);
        this.f421a.addProperty("displayDuration", Long.valueOf(TimeUtils.currentTimeMillis() - this.f));
        this.f421a.stage("displayedTime", this.f);
    }

    @Override // com.taobao.monitor.impl.processor.pageload.e.b
    public void onActivityStopped(Activity activity) {
        this.h += TimeUtils.currentTimeMillis() - this.g;
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f421a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STOPPED, map);
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        long[] jArr = this.f423b;
        jArr[0] = jArrA[0] - jArr[0];
        jArr[1] = jArrA[1] - jArr[1];
        this.f421a.addProperty("totalVisibleDuration", Long.valueOf(this.h));
        this.f421a.addProperty("errorCode", 0);
        this.f421a.addStatistic("totalRx", Long.valueOf(this.f423b[0]));
        this.f421a.addStatistic("totalTx", Long.valueOf(this.f423b[1]));
        o();
    }

    @Override // com.taobao.monitor.impl.trace.f.a
    public void onLowMemory() {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f421a.event("onLowMemory", map);
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, MotionEvent motionEvent, long j) {
        if (activity == this.d && this.o) {
            this.f421a.stage("firstInteractiveTime", j);
            this.f421a.addProperty("firstInteractiveDuration", Long.valueOf(j - this.f));
            this.o = false;
        }
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void o() {
        this.f421a.stage("procedureEndTime", TimeUtils.currentTimeMillis());
        this.f421a.addStatistic("gcCount", Integer.valueOf(this.l));
        this.f421a.addStatistic("fps", this.f422b.toString());
        this.f421a.addStatistic("jankCount", Integer.valueOf(this.c));
        this.b.removeListener(this);
        this.a.removeListener(this);
        this.f424c.removeListener(this);
        this.f425d.removeListener(this);
        this.f421a.end();
        super.o();
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void b(int i) {
        if (this.f422b.size() < 60) {
            this.f422b.add(Integer.valueOf(i));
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
                this.f421a.event("keyEvent", map);
            }
        }
    }
}
