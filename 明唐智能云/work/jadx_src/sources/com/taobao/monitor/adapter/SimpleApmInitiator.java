package com.taobao.monitor.adapter;

import android.app.Application;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.View;
import android.webkit.WebView;
import com.ali.alihadeviceevaluator.AliHAHardware;
import com.ali.ha.datahub.BizSubscriber;
import com.ali.ha.datahub.DataHub;
import com.ali.ha.fulltrace.FulltraceGlobal;
import com.ali.ha.fulltrace.FulltraceLauncher;
import com.aliyun.ams.emas.push.notification.f;
import com.taobao.accs.common.Constants;
import com.taobao.monitor.APMLauncher;
import com.taobao.monitor.adapter.b.c;
import com.taobao.monitor.impl.common.Global;
import com.taobao.monitor.impl.data.AbsWebView;
import com.taobao.monitor.impl.data.GlobalStats;
import com.taobao.monitor.impl.data.WebViewProxy;
import com.taobao.monitor.impl.logger.Logger;
import com.taobao.monitor.impl.processor.pageload.IProcedureManager;
import com.taobao.monitor.impl.processor.pageload.ProcedureManagerSetter;
import com.taobao.monitor.impl.util.TimeUtils;
import com.taobao.monitor.impl.util.TopicUtils;
import com.taobao.monitor.procedure.Header;
import com.taobao.monitor.procedure.IProcedure;
import com.taobao.monitor.procedure.ProcedureConfig;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.taobao.tao.log.TLogConstant;
import com.umeng.analytics.pro.d;
import java.io.Serializable;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleApmInitiator implements Serializable {
    private static final String TAG = "TBAPMAdapterLaunchers";
    private long apmStartTime = TimeUtils.currentTimeMillis();
    private long cpuStartTime = SystemClock.currentThreadTimeMillis();

    public void init(Application application, HashMap<String, Object> map) {
        if (!com.taobao.monitor.adapter.a.a.a) {
            Logger.i(TAG, "init start");
            com.taobao.monitor.adapter.a.a.open = true;
            initAPMFunction(application, map);
            initDeviceEvaluation(application);
            Logger.i(TAG, "init end");
            com.taobao.monitor.adapter.a.a.a = true;
        }
        Logger.i(TAG, "apmStartTime:", Long.valueOf(TimeUtils.currentTimeMillis() - this.apmStartTime));
    }

    public static void setDebug(boolean z) {
        Logger.setDebug(z);
    }

    private void initDeviceEvaluation(Application application) {
        AliHAHardware.getInstance().setUp(application, FulltraceGlobal.instance().dumpHandler());
        com.taobao.monitor.a.a.start(new Runnable() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.1
            @Override // java.lang.Runnable
            public void run() {
                AliHAHardware.getInstance().getOutlineInfo();
            }
        });
    }

    private void initAPMFunction(Application application, HashMap<String, Object> map) {
        Global.instance().setHandler(com.taobao.monitor.a.a().handler());
        initAPMLauncher(application, map);
        initTbRest(application);
        initFulltrace(application);
        initDataHub();
        initLauncherProcedure();
        initWebView();
    }

    private void initTbRest(Application application) {
        com.taobao.monitor.d.b.a().a(new c());
    }

    private void initDataHub() {
        DataHub.getInstance().init(new BizSubscriber() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.2
            @Override // com.ali.ha.datahub.BizSubscriber
            public void pub(final String str, final HashMap<String, String> map) {
                if ("splash".equals(str)) {
                    GlobalStats.hasSplash = true;
                }
                async(new Runnable() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        IProcedure iProcedureA = a.a();
                        if (iProcedureA != null) {
                            iProcedureA.addBiz(str, map);
                        }
                    }
                });
            }

            @Override // com.ali.ha.datahub.BizSubscriber
            public void pubAB(final String str, final HashMap<String, String> map) {
                async(new Runnable() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        IProcedure iProcedureA = a.a();
                        if (iProcedureA != null) {
                            iProcedureA.addBizAbTest(str, map);
                        }
                    }
                });
            }

            @Override // com.ali.ha.datahub.BizSubscriber
            public void onStage(final String str, final String str2, long j) {
                final long jCurrentTimeMillis = TimeUtils.currentTimeMillis();
                async(new Runnable() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.2.3
                    @Override // java.lang.Runnable
                    public void run() {
                        IProcedure iProcedureA = a.a();
                        if (iProcedureA != null) {
                            HashMap map = new HashMap();
                            map.put(str2, Long.valueOf(jCurrentTimeMillis));
                            iProcedureA.addBizStage(str, map);
                        }
                    }
                });
            }

            @Override // com.ali.ha.datahub.BizSubscriber
            public void setMainBiz(final String str, final String str2) {
                async(new Runnable() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.2.4
                    @Override // java.lang.Runnable
                    public void run() {
                        IProcedure iProcedureA = a.a();
                        if (iProcedureA != null) {
                            iProcedureA.addProperty("bizID", str);
                            if (TextUtils.isEmpty(str2)) {
                                return;
                            }
                            iProcedureA.addProperty("bizCode", str2);
                        }
                    }
                });
            }

            @Override // com.ali.ha.datahub.BizSubscriber
            public void onBizDataReadyStage() {
                IProcedure iProcedureA = a.a();
                if (iProcedureA != null) {
                    iProcedureA.stage("onBizDataReadyTime", TimeUtils.currentTimeMillis());
                }
            }

            private void async(Runnable runnable) {
                Global.instance().handler().post(runnable);
            }
        });
    }

    private void initWebView() {
        WebViewProxy.INSTANCE.setReal(new AbsWebView() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.3
            private String c;

            @Override // com.taobao.monitor.impl.data.AbsWebView, com.taobao.monitor.impl.data.IWebView
            public boolean isWebView(View view) {
                return view instanceof WebView;
            }

            @Override // com.taobao.monitor.impl.data.AbsWebView
            public int getProgress(View view) {
                WebView webView = (WebView) view;
                String url = webView.getUrl();
                if (!TextUtils.equals(this.c, url)) {
                    this.c = url;
                    return 0;
                }
                return webView.getProgress();
            }
        });
    }

    private void initLauncherProcedure() {
        IProcedure iProcedureCreateProcedure = ProcedureFactoryProxy.PROXY.createProcedure(TopicUtils.getFullTopic("/startup"), new ProcedureConfig.Builder().setIndependent(false).setUpload(true).setParentNeedStats(false).setParent(null).build());
        iProcedureCreateProcedure.begin();
        com.taobao.monitor.a.f337a.setLauncherProcedure(iProcedureCreateProcedure);
        IProcedure iProcedureCreateProcedure2 = ProcedureFactoryProxy.PROXY.createProcedure("/APMSelf", new ProcedureConfig.Builder().setIndependent(false).setUpload(false).setParentNeedStats(false).setParent(iProcedureCreateProcedure).build());
        iProcedureCreateProcedure2.begin();
        iProcedureCreateProcedure2.addProperty("isMainThread", Boolean.valueOf(Looper.getMainLooper().getThread() == Thread.currentThread()));
        iProcedureCreateProcedure2.addProperty("threadName", Thread.currentThread().getName());
        iProcedureCreateProcedure2.stage("taskStart", this.apmStartTime);
        iProcedureCreateProcedure2.stage("cpuStartTime", this.cpuStartTime);
        b.m211a();
        iProcedureCreateProcedure2.stage("taskEnd", TimeUtils.currentTimeMillis());
        iProcedureCreateProcedure2.stage("cpuEndTime", SystemClock.currentThreadTimeMillis());
        iProcedureCreateProcedure2.end();
    }

    private void initAPMLauncher(Application application, HashMap<String, Object> map) {
        com.taobao.monitor.b.a(application, map);
        APMLauncher.init(application, map);
        ProcedureManagerSetter.instance().setProxy(new IProcedureManager() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.4
            @Override // com.taobao.monitor.impl.processor.pageload.IProcedureManager
            public void setCurrentActivityProcedure(IProcedure iProcedure) {
                com.taobao.monitor.a.f337a.setCurrentActivityProcedure(iProcedure);
            }

            @Override // com.taobao.monitor.impl.processor.pageload.IProcedureManager
            public void setCurrentFragmentProcedure(IProcedure iProcedure) {
                com.taobao.monitor.a.f337a.setCurrentFragmentProcedure(iProcedure);
            }

            @Override // com.taobao.monitor.impl.processor.pageload.IProcedureManager
            public void setCurrentLauncherProcedure(IProcedure iProcedure) {
                com.taobao.monitor.a.f337a.setLauncherProcedure(iProcedure);
            }
        });
    }

    private void initFulltrace(final Application application) {
        com.taobao.monitor.a.a.start(new Runnable() { // from class: com.taobao.monitor.adapter.SimpleApmInitiator.5
            @Override // java.lang.Runnable
            public void run() {
                HashMap map = new HashMap();
                map.put("appVersion", Header.appVersion);
                map.put(d.aw, Header.session);
                map.put("apmVersion", Header.apmVersion);
                map.put(Constants.KEY_TTID, Header.ttid);
                map.put("userNick", Header.userNick);
                map.put(TLogConstant.PERSIST_USER_ID, Header.userId);
                map.put("osVersion", Header.osVersion);
                map.put("os", Header.os);
                map.put("appChannelVersion", Header.channel);
                map.put("deviceModel", Header.deviceModel);
                map.put("brand", Header.brand);
                map.put("utdid", Header.utdid);
                map.put("appKey", Header.appKey);
                map.put(f.APP_ID, Header.appId);
                map.put(com.taobao.android.tlog.protocol.Constants.KEY_APP_BUILD, Header.appBuild);
                map.put("processName", Header.processName);
                FulltraceLauncher.init(application, map);
            }
        });
    }
}
