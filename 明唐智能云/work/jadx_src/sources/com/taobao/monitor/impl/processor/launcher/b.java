package com.taobao.monitor.impl.processor.launcher;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import androidx.fragment.app.Fragment;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.ali.alihadeviceevaluator.AliHAHardware;
import com.ali.ha.fulltrace.dump.DumpManager;
import com.ali.ha.fulltrace.event.DisplayedEvent;
import com.ali.ha.fulltrace.event.FirstDrawEvent;
import com.ali.ha.fulltrace.event.FirstInteractionEvent;
import com.ali.ha.fulltrace.event.LauncherUsableEvent;
import com.ali.ha.fulltrace.event.OpenAppFromURL;
import com.ali.ha.fulltrace.event.StartUpBeginEvent;
import com.ali.ha.fulltrace.event.StartUpEndEvent;
import com.taobao.android.tlog.protocol.Constants;
import com.taobao.application.common.IAppLaunchListener;
import com.taobao.monitor.impl.data.GlobalStats;
import com.taobao.monitor.impl.data.h;
import com.taobao.monitor.impl.processor.pageload.ProcedureManagerSetter;
import com.taobao.monitor.impl.processor.pageload.e;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.b;
import com.taobao.monitor.impl.trace.d;
import com.taobao.monitor.impl.trace.e;
import com.taobao.monitor.impl.trace.f;
import com.taobao.monitor.impl.trace.i;
import com.taobao.monitor.impl.trace.j;
import com.taobao.monitor.impl.trace.k;
import com.taobao.monitor.impl.trace.m;
import com.taobao.monitor.impl.trace.n;
import com.taobao.monitor.impl.util.TimeUtils;
import com.taobao.monitor.impl.util.TopicUtils;
import com.taobao.monitor.procedure.IProcedure;
import com.taobao.monitor.procedure.ProcedureConfig;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.taobao.monitor.procedure.ProcedureManagerProxy;
import com.umeng.umcrash.UMCrash;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: compiled from: LauncherProcessor.java */
/* JADX INFO: loaded from: classes2.dex */
public class b extends com.taobao.monitor.impl.processor.a implements h<Activity>, e.a, b.a, d.a, e.a, f.a, i.a, k, m.a, n.a {
    public static volatile String c = "COLD";
    public static boolean isBackgroundLaunch = false;
    private IDispatcher a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private IProcedure f403a;
    IAppLaunchListener b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private IDispatcher f404b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private HashMap<String, Integer> f405b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private List<Integer> f406b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private int f407c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private IDispatcher f408c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private List<String> f409c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private long[] f410c;
    private Activity d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private IDispatcher f411d;

    /* JADX INFO: renamed from: d, reason: collision with other field name */
    private String f412d;
    private IDispatcher e;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    private String f413e;
    private IDispatcher f;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    private String f414f;
    private IDispatcher g;
    private IDispatcher h;
    private long i;

    /* JADX INFO: renamed from: i, reason: collision with other field name */
    private boolean f415i;
    private int l;
    private int n;
    private int o;

    /* JADX INFO: renamed from: o, reason: collision with other field name */
    private boolean f416o;
    private int p;
    private int q;
    private int r;

    /* JADX INFO: renamed from: r, reason: collision with other field name */
    private boolean f417r;
    private int s;

    /* JADX INFO: renamed from: s, reason: collision with other field name */
    private boolean f418s;
    private int t;

    /* JADX INFO: renamed from: t, reason: collision with other field name */
    private boolean f419t;
    private int u;

    /* JADX INFO: renamed from: u, reason: collision with other field name */
    private boolean f420u;
    private volatile boolean v;

    public b() {
        super(false);
        this.d = null;
        this.f409c = new ArrayList(4);
        this.f406b = new ArrayList();
        this.f407c = 0;
        this.l = 0;
        this.f420u = false;
        this.f405b = new HashMap<>();
        this.f414f = c;
        this.v = false;
        this.b = com.taobao.application.common.impl.b.a().m209a();
        this.f416o = true;
        this.f417r = true;
        this.f418s = true;
        this.f419t = true;
        this.f415i = false;
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void n() {
        super.n();
        this.f410c = com.taobao.monitor.impl.data.f.a.a();
        new com.taobao.application.common.data.c().a(this.f414f);
        IProcedure launcherProcedure = ProcedureManagerProxy.PROXY.getLauncherProcedure();
        this.f403a = launcherProcedure;
        if (launcherProcedure == null || !launcherProcedure.isAlive()) {
            IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(TopicUtils.getFullTopic("/startup"), new ProcedureConfig.Builder().setIndependent(false).setUpload(true).setParentNeedStats(true).setParent(null).build());
            this.f403a = iProcedureCreateProcedure;
            iProcedureCreateProcedure.begin();
            ProcedureManagerSetter.instance().setCurrentLauncherProcedure(this.f403a);
        }
        this.f403a.stage("procedureStartTime", TimeUtils.currentTimeMillis());
        this.a = a("ACTIVITY_EVENT_DISPATCHER");
        this.f404b = a("APPLICATION_LOW_MEMORY_DISPATCHER");
        this.e = a("ACTIVITY_USABLE_VISIBLE_DISPATCHER");
        this.f408c = a("ACTIVITY_FPS_DISPATCHER");
        this.f411d = a("APPLICATION_GC_DISPATCHER");
        this.f = a("APPLICATION_BACKGROUND_CHANGED_DISPATCHER");
        this.g = a("NETWORK_STAGE_DISPATCHER");
        this.h = a("IMAGE_STAGE_DISPATCHER");
        this.f404b.addListener(this);
        this.f408c.addListener(this);
        this.f411d.addListener(this);
        this.a.addListener(this);
        this.e.addListener(this);
        this.f.addListener(this);
        this.g.addListener(this);
        this.h.addListener(this);
        j.b.addListener(this);
        p();
        StartUpBeginEvent startUpBeginEvent = new StartUpBeginEvent();
        startUpBeginEvent.firstInstall = GlobalStats.isFirstInstall;
        startUpBeginEvent.launchType = c;
        startUpBeginEvent.isBackgroundLaunch = isBackgroundLaunch;
        DumpManager.getInstance().append(startUpBeginEvent);
        isBackgroundLaunch = false;
    }

    private void p() {
        this.i = "COLD".equals(c) ? GlobalStats.launchStartTime : TimeUtils.currentTimeMillis();
        this.f403a.addProperty("errorCode", 1);
        this.f403a.addProperty("launchType", c);
        this.f403a.addProperty("isFirstInstall", Boolean.valueOf(GlobalStats.isFirstInstall));
        this.f403a.addProperty("isFirstLaunch", Boolean.valueOf(GlobalStats.isFirstLaunch));
        this.f403a.addProperty("installType", GlobalStats.installType);
        this.f403a.addProperty("oppoCPUResource", GlobalStats.oppoCPUResource);
        this.f403a.addProperty("leaveType", DispatchConstants.OTHER);
        this.f403a.addProperty("lastProcessStartTime", Long.valueOf(GlobalStats.lastProcessStartTime));
        this.f403a.addProperty("systemInitDuration", Long.valueOf(GlobalStats.launchStartTime - GlobalStats.processStartTime));
        this.f403a.stage("processStartTime", GlobalStats.processStartTime);
        this.f403a.stage("launchStartTime", GlobalStats.launchStartTime);
    }

    public void a(Activity activity, Bundle bundle, long j) {
        String strB = com.taobao.monitor.impl.util.a.b(activity);
        this.f413e = com.taobao.monitor.impl.util.a.a(activity);
        if (!this.f420u) {
            this.d = activity;
            n();
            this.f403a.addProperty("systemRecovery", false);
            if ("COLD".equals(c) && this.f413e.equals(GlobalStats.lastTopActivity)) {
                this.f403a.addProperty("systemRecovery", true);
                this.f412d = this.f413e;
                this.f409c.add(strB);
            }
            Intent intent = activity.getIntent();
            if (intent != null) {
                String dataString = intent.getDataString();
                if (!TextUtils.isEmpty(dataString)) {
                    this.f403a.addProperty("schemaUrl", dataString);
                    OpenAppFromURL openAppFromURL = new OpenAppFromURL();
                    openAppFromURL.url = dataString;
                    openAppFromURL.time = j;
                    DumpManager.getInstance().append(openAppFromURL);
                }
            }
            this.f403a.addProperty("firstPageName", strB);
            this.f403a.stage("firstPageCreateTime", j);
            this.f414f = c;
            c = "HOT";
            this.f420u = true;
        }
        if (this.f409c.size() < 10 && TextUtils.isEmpty(this.f412d)) {
            this.f409c.add(strB);
        }
        if (TextUtils.isEmpty(this.f412d) && (PageList.isWhiteListEmpty() || PageList.inWhiteList(this.f413e))) {
            this.f412d = this.f413e;
        }
        HashMap map = new HashMap(2);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        map.put("pageName", strB);
        this.f403a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_CREATED, map);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.taobao.monitor.impl.processor.pageload.e.a
    public void a(Activity activity, long j) {
        HashMap map = new HashMap(2);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        map.put("pageName", com.taobao.monitor.impl.util.a.b(activity));
        this.f403a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STARTED, map);
    }

    @Override // com.taobao.monitor.impl.processor.pageload.e.a
    public void b(Activity activity, long j) {
        HashMap map = new HashMap(2);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        map.put("pageName", com.taobao.monitor.impl.util.a.b(activity));
        this.f403a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_RESUMED, map);
    }

    @Override // com.taobao.monitor.impl.processor.pageload.e.a
    public void c(Activity activity, long j) {
        HashMap map = new HashMap(2);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        map.put("pageName", com.taobao.monitor.impl.util.a.b(activity));
        this.f403a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_PAUSED, map);
    }

    @Override // com.taobao.monitor.impl.processor.pageload.e.a
    public void d(Activity activity, long j) {
        HashMap map = new HashMap(2);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        map.put("pageName", com.taobao.monitor.impl.util.a.b(activity));
        this.f403a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_STOPPED, map);
        if (activity == this.d) {
            o();
        }
    }

    @Override // com.taobao.monitor.impl.processor.pageload.e.a
    public void e(Activity activity, long j) {
        HashMap map = new HashMap(2);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
        map.put("pageName", com.taobao.monitor.impl.util.a.b(activity));
        this.f403a.event(Constants.AndroidJointPointKey.LIFECYCLE_KEY_ACTIVITY_DESTROYED, map);
        if (activity == this.d) {
            this.f417r = true;
            o();
        }
    }

    @Override // com.taobao.monitor.impl.trace.f.a
    public void onLowMemory() {
        HashMap map = new HashMap(1);
        map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(TimeUtils.currentTimeMillis()));
        this.f403a.event("onLowMemory", map);
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, MotionEvent motionEvent, long j) {
        if (!this.f416o || PageList.inBlackList(com.taobao.monitor.impl.util.a.a(activity))) {
            return;
        }
        if (TextUtils.isEmpty(this.f412d)) {
            this.f412d = com.taobao.monitor.impl.util.a.a(activity);
        }
        if (activity == this.d) {
            this.f403a.stage("firstInteractiveTime", j);
            this.f403a.addProperty("firstInteractiveDuration", Long.valueOf(j - this.i));
            this.f403a.addProperty("leaveType", "touch");
            this.f403a.addProperty("errorCode", 0);
            DumpManager.getInstance().append(new FirstInteractionEvent());
            this.f416o = false;
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public void a(Activity activity, long j) {
        if (this.f417r && activity == this.d) {
            this.f403a.addProperty("appInitDuration", Long.valueOf(j - this.i));
            this.f403a.stage("renderStartTime", j);
            DumpManager.getInstance().append(new FirstDrawEvent());
            this.f417r = false;
            this.b.onLaunchChanged(a(), 0);
        }
    }

    private int a() {
        return !this.f414f.equals("COLD") ? 1 : 0;
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Activity activity, float f, long j) {
        if (activity == this.d) {
            this.f403a.addProperty("onRenderPercent", Float.valueOf(f));
            this.f403a.addProperty("drawPercentTime", Long.valueOf(j));
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Activity activity, int i, int i2, long j) {
        if (this.f418s && activity == this.d && i == 2) {
            this.f403a.addProperty("errorCode", 0);
            this.f403a.addProperty("interactiveDuration", Long.valueOf(j - this.i));
            this.f403a.addProperty("launchDuration", Long.valueOf(j - this.i));
            this.f403a.addProperty("deviceLevel", Integer.valueOf(AliHAHardware.getInstance().getOutlineInfo().deviceLevel));
            this.f403a.addProperty("runtimeLevel", Integer.valueOf(AliHAHardware.getInstance().getOutlineInfo().runtimeLevel));
            this.f403a.addProperty("cpuUsageOfDevcie", Float.valueOf(AliHAHardware.getInstance().getCpuInfo().cpuUsageOfDevcie));
            this.f403a.addProperty("memoryRuntimeLevel", Integer.valueOf(AliHAHardware.getInstance().getMemoryInfo().runtimeLevel));
            this.f403a.addProperty("usableChangeType", Integer.valueOf(i2));
            this.f403a.stage("interactiveTime", j);
            LauncherUsableEvent launcherUsableEvent = new LauncherUsableEvent();
            launcherUsableEvent.duration = j - this.i;
            DumpManager.getInstance().append(launcherUsableEvent);
            this.b.onLaunchChanged(a(), 2);
            q();
            this.f418s = false;
        }
    }

    @Override // com.taobao.monitor.impl.data.h
    public void a(Activity activity, int i, long j) {
        if (this.f419t) {
            if (i == 2 && !PageList.inBlackList(this.f413e) && TextUtils.isEmpty(this.f412d)) {
                this.f412d = this.f413e;
            }
            if (activity == this.d && i == 2) {
                this.f403a.addProperty("displayDuration", Long.valueOf(j - this.i));
                this.f403a.stage("displayedTime", j);
                DumpManager.getInstance().append(new DisplayedEvent());
                this.b.onLaunchChanged(a(), 1);
                this.f419t = false;
            }
        }
    }

    @Override // com.taobao.monitor.impl.processor.a
    protected void o() {
        if (this.f415i) {
            return;
        }
        this.f415i = true;
        q();
        if (!TextUtils.isEmpty(this.f412d)) {
            this.f403a.addProperty("currentPageName", this.f412d.substring(this.f412d.lastIndexOf(".") + 1));
            this.f403a.addProperty("fullPageName", this.f412d);
        }
        this.f403a.addProperty("linkPageName", this.f409c.toString());
        this.f409c.clear();
        this.f403a.addProperty("hasSplash", Boolean.valueOf(GlobalStats.hasSplash));
        this.f403a.addStatistic("gcCount", Integer.valueOf(this.l));
        this.f403a.addStatistic("fps", this.f406b.toString());
        this.f403a.addStatistic("jankCount", Integer.valueOf(this.f407c));
        this.f403a.addStatistic("image", Integer.valueOf(this.n));
        this.f403a.addStatistic("imageOnRequest", Integer.valueOf(this.n));
        this.f403a.addStatistic("imageSuccessCount", Integer.valueOf(this.o));
        this.f403a.addStatistic("imageFailedCount", Integer.valueOf(this.p));
        this.f403a.addStatistic("imageCanceledCount", Integer.valueOf(this.q));
        this.f403a.addStatistic("network", Integer.valueOf(this.r));
        this.f403a.addStatistic("networkOnRequest", Integer.valueOf(this.r));
        this.f403a.addStatistic("networkSuccessCount", Integer.valueOf(this.s));
        this.f403a.addStatistic("networkFailedCount", Integer.valueOf(this.t));
        this.f403a.addStatistic("networkCanceledCount", Integer.valueOf(this.u));
        long[] jArrA = com.taobao.monitor.impl.data.f.a.a();
        this.f403a.addStatistic("totalRx", Long.valueOf(jArrA[0] - this.f410c[0]));
        this.f403a.addStatistic("totalTx", Long.valueOf(jArrA[1] - this.f410c[1]));
        this.f403a.stage("procedureEndTime", TimeUtils.currentTimeMillis());
        GlobalStats.hasSplash = false;
        this.f.removeListener(this);
        this.f404b.removeListener(this);
        this.f411d.removeListener(this);
        this.f408c.removeListener(this);
        this.a.removeListener(this);
        this.e.removeListener(this);
        this.h.removeListener(this);
        this.g.removeListener(this);
        j.b.removeListener(this);
        this.f403a.end();
        DumpManager.getInstance().append(new StartUpEndEvent());
        super.o();
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void b(int i) {
        if (this.f406b.size() < 200) {
            this.f406b.add(Integer.valueOf(i));
        }
    }

    @Override // com.taobao.monitor.impl.trace.i.a
    public void c(int i) {
        this.f407c += i;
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
            this.f403a.event("foreground2Background", map);
            o();
        }
    }

    private void q() {
        if (this.v) {
            return;
        }
        this.b.onLaunchChanged(!this.f414f.equals("COLD") ? 1 : 0, 4);
        this.v = true;
    }

    @Override // com.taobao.monitor.impl.trace.b.a
    public void a(Activity activity, KeyEvent keyEvent, long j) {
        if (!PageList.inBlackList(com.taobao.monitor.impl.util.a.a(activity)) && activity == this.d) {
            int action = keyEvent.getAction();
            int keyCode = keyEvent.getKeyCode();
            if (action == 0) {
                if (keyCode == 4 || keyCode == 3) {
                    if (TextUtils.isEmpty(this.f412d)) {
                        this.f412d = com.taobao.monitor.impl.util.a.a(activity);
                    }
                    if (keyCode == 3) {
                        this.f403a.addProperty("leaveType", "home");
                    } else {
                        this.f403a.addProperty("leaveType", "back");
                    }
                    HashMap map = new HashMap(2);
                    map.put(UMCrash.SP_KEY_TIMESTAMP, Long.valueOf(j));
                    map.put("key", Integer.valueOf(keyEvent.getKeyCode()));
                    this.f403a.event("keyEvent", map);
                }
            }
        }
    }

    @Override // com.taobao.monitor.impl.trace.m.a
    public void d(int i) {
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

    @Override // com.taobao.monitor.impl.trace.n.a
    public void e(int i) {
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

    @Override // com.taobao.monitor.impl.trace.k
    public void a(Activity activity, Fragment fragment, String str, long j) {
        int iValueOf;
        if (fragment == null || activity == null || activity != this.d) {
            return;
        }
        String str2 = fragment.getClass().getSimpleName() + "_" + str;
        Integer num = this.f405b.get(str2);
        if (num == null) {
            iValueOf = 0;
        } else {
            iValueOf = Integer.valueOf(num.intValue() + 1);
        }
        this.f405b.put(str2, iValueOf);
        this.f403a.stage(str2 + iValueOf, j);
    }
}
