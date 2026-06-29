package com.alibaba.sdk.android.push.g;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.util.Log;
import anet.channel.AwcnConfig;
import anet.channel.strategy.dispatch.AmdcRuntimeInfo;
import anet.channel.strategy.dispatch.DispatchConstants;
import anet.channel.util.AppLifecycle;
import anetwork.channel.http.NetworkSdkSetting;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import com.alibaba.sdk.android.ams.common.util.StringUtil;
import com.alibaba.sdk.android.error.ErrorCode;
import com.alibaba.sdk.android.push.CommonCallback;
import com.alibaba.sdk.android.push.PushControlService;
import com.alibaba.sdk.android.push.common.util.AppInfoUtil;
import com.aliyun.ams.emas.push.IReportPushArrive;
import com.taobao.accs.ACCSClient;
import com.taobao.accs.AccsClientConfig;
import com.taobao.accs.AccsException;
import com.taobao.accs.AccsState;
import com.taobao.accs.ConnectionListener;
import com.taobao.agoo.IRegister;
import com.taobao.agoo.TaobaoRegister;
import com.ut.device.UTDevice;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.util.HashMap;
import org.apache.commons.net.ftp.FTPReply;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static AmsLogger e = AmsLogger.getLogger("MPS:AppRegister");
    private static a f = null;
    private static final IntentFilter g = new IntentFilter("android.net.conn.CONNECTIVITY_CHANGE");
    private static final IntentFilter h = new IntentFilter("android.intent.action.USER_PRESENT");
    volatile HandlerThreadC0038a<d> a;
    private final b i = new b();
    volatile boolean b = false;
    volatile boolean c = false;
    volatile boolean d = true;

    /* JADX INFO: renamed from: com.alibaba.sdk.android.push.g.a$a, reason: collision with other inner class name */
    class HandlerThreadC0038a<Token> extends HandlerThread {
        Handler a;
        Handler b;
        c<Token> c;
        volatile int d;
        int e;
        private Token g;

        public HandlerThreadC0038a() {
            super("ConnectionWorker");
            this.d = 0;
            this.e = 0;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public e a(Token token) {
            Context contextB = com.alibaba.sdk.android.ams.common.a.a.b();
            long jCurrentTimeMillis = System.currentTimeMillis();
            try {
                try {
                    try {
                        if (!com.alibaba.sdk.android.push.common.util.c.a(contextB.getApplicationContext())) {
                            this.e = 2;
                            e eVar = new e(com.alibaba.sdk.android.push.common.a.d.a);
                            long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                            try {
                                a.e.i("connState=" + this.e + ";estimatedTime=" + jCurrentTimeMillis2 + ";response=" + eVar.a(), null, 1);
                            } catch (Exception e) {
                                a.e.e("ut log error", e);
                            }
                            return eVar;
                        }
                        if (this.e == 0) {
                            a.e.d("is debug：" + com.alibaba.sdk.android.push.common.a.b.e());
                            if (com.alibaba.sdk.android.push.common.a.b.e()) {
                                a.this.j();
                                a.this.i();
                            }
                            a(contextB);
                        }
                        if (com.alibaba.sdk.android.ams.common.a.a.h() && !com.alibaba.sdk.android.ams.common.a.a.c() && !com.alibaba.sdk.android.push.notification.e.a(contextB)) {
                            long jElapsedRealtime = SystemClock.elapsedRealtime();
                            while (!com.alibaba.sdk.android.push.notification.e.a(contextB) && SystemClock.elapsedRealtime() - jElapsedRealtime < com.heytap.mcssdk.constant.a.q) {
                                Thread.sleep(1000L);
                                a.e.d("wait for app come to foreground");
                            }
                            try {
                                if (!com.alibaba.sdk.android.push.notification.e.a(contextB)) {
                                    AwcnConfig.setIpv6Enable(false);
                                    a.e.d("APP is background, disable ipv6 test");
                                }
                            } catch (Throwable unused) {
                            }
                        }
                        if (this.e == 1) {
                            a.e.d("accs init.");
                            e eVarB = b(contextB);
                            long jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis;
                            if (eVarB != null) {
                                try {
                                    a.e.i("connState=" + this.e + ";estimatedTime=" + jCurrentTimeMillis3 + ";response=" + eVarB.a(), null, 1);
                                } catch (Exception e2) {
                                    a.e.e("ut log error", e2);
                                }
                            }
                            return eVarB;
                        }
                        if (this.e == 2) {
                            a.e.d("accs connected.setBindStop.");
                            System.currentTimeMillis();
                            return null;
                        }
                        a.e.e("cant entry this block...");
                        e eVar2 = new e(com.alibaba.sdk.android.push.common.a.d.l);
                        long jCurrentTimeMillis4 = System.currentTimeMillis() - jCurrentTimeMillis;
                        try {
                            a.e.i("connState=" + this.e + ";estimatedTime=" + jCurrentTimeMillis4 + ";response=" + eVar2.a(), null, 1);
                        } catch (Exception e3) {
                            a.e.e("ut log error", e3);
                        }
                        return eVar2;
                    } catch (Throwable th) {
                        System.currentTimeMillis();
                        throw th;
                    }
                } catch (Throwable th2) {
                    a.e.d("Catch RuntimeException: " + th2.getMessage());
                    e eVar3 = new e(com.alibaba.sdk.android.push.common.a.d.k.copy().msg(th2.getMessage()).detail(Log.getStackTraceString(th2)).build());
                    long jCurrentTimeMillis5 = System.currentTimeMillis() - jCurrentTimeMillis;
                    try {
                        a.e.i("connState=" + this.e + ";estimatedTime=" + jCurrentTimeMillis5 + ";response=" + eVar3.a(), null, 1);
                    } catch (Exception e4) {
                        a.e.e("ut log error", e4);
                    }
                    return eVar3;
                }
            } catch (com.alibaba.sdk.android.push.b.f e5) {
                a.e.d("Catch StopProcessException: " + e5.a() + " stack:" + Log.getStackTraceString(e5));
                e eVar4 = new e(e5.a());
                long jCurrentTimeMillis6 = System.currentTimeMillis() - jCurrentTimeMillis;
                try {
                    a.e.i("connState=" + this.e + ";estimatedTime=" + jCurrentTimeMillis6 + ";response=" + eVar4.a(), null, 1);
                } catch (Exception e6) {
                    a.e.e("ut log error", e6);
                }
                return eVar4;
            }
        }

        private void a(Context context) throws com.alibaba.sdk.android.push.b.f {
            a.e.d("load utdid: " + UTDevice.getUtdid(context));
            com.alibaba.sdk.android.ams.common.b.b bVarA = com.alibaba.sdk.android.ams.common.b.c.a();
            String strC = bVarA.c();
            a.e.d("vip init.");
            String strB = bVarA.b();
            if (!StringUtil.isEmpty(strB) && !StringUtil.isBlank(strC) && strC.equals(UTDevice.getUtdid(context))) {
                AmsLogger.getImportantLogger().i("Got deviceId from preference: " + strB);
                this.e = 1;
                return;
            }
            if (!com.alibaba.sdk.android.push.common.util.a.a(context)) {
                throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.j);
            }
            String strC2 = c();
            AmsLogger.getImportantLogger().i("Got deviceId from remote server: " + strC2);
            if (StringUtil.isEmpty(strC2)) {
                throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.g.copy().msg("获取设备ID失败").detail("getDeviceIdFromServer").build());
            }
            bVarA.a(strC2);
            bVarA.b(UTDevice.getUtdid(context));
            this.e = 1;
            AmsLogger.getImportantLogger().i("vip init success");
        }

        private e b(Context context) {
            String stateByKey;
            a.e.d("initAccsChannel...");
            NetworkSdkSetting.init(context.getApplicationContext());
            com.alibaba.sdk.android.ams.common.b.b bVarA = com.alibaba.sdk.android.ams.common.b.c.a();
            String strA = bVarA.a();
            String strD = bVarA.d();
            AmsLogger.getImportantLogger().i("register agoo appkey:" + strA);
            final com.alibaba.sdk.android.push.f.b bVar = new com.alibaba.sdk.android.push.f.b();
            final e[] eVarArr = {null};
            try {
                a.e.d("init aliyun accs. context:" + context.getPackageName() + " -- appkey:" + strA);
                ACCSClient.getAccsClient("AliyunPush").cleanLocalBindInfo();
                AppLifecycle.onForeground();
                TaobaoRegister.register(context.getApplicationContext(), "AliyunPush", strA, strD, "aliyun", new IRegister() { // from class: com.alibaba.sdk.android.push.g.a.a.2
                    @Override // com.taobao.agoo.IRegister, com.taobao.agoo.ICallback
                    public void onFailure(String str, String str2) {
                        AmsLogger.getImportantLogger().i("agoo errorcode:" + str + ";errorMsg:" + str2);
                        eVarArr[0] = new e(com.alibaba.sdk.android.push.common.a.d.a(str, str2).detail("register").build());
                        bVar.a();
                    }

                    @Override // com.taobao.agoo.IRegister
                    public void onSuccess(String str) {
                        AmsLogger.getImportantLogger().i("agoo init success.");
                        HandlerThreadC0038a.this.e = 2;
                        eVarArr[0] = new e(com.alibaba.sdk.android.push.common.a.d.a);
                        bVar.a();
                    }
                });
            } catch (Throwable th) {
                a.e.e("accs config failed", th);
                eVarArr[0] = new e(com.alibaba.sdk.android.push.common.a.d.k.copy().msg(th.getMessage()).detail(Log.getStackTraceString(th)).build());
                bVar.a();
            }
            if (!com.alibaba.sdk.android.push.common.util.c.a(context.getApplicationContext())) {
                a.this.d = true;
                a.e.d("not main process");
                return new e(com.alibaba.sdk.android.push.common.a.d.n);
            }
            a.e.d("lock" + bVar.toString());
            bVar.a(FTPReply.FILE_STATUS_OK);
            if (eVarArr[0] == null) {
                try {
                    stateByKey = AccsState.getInstance().getStateByKey(AccsState.RECENT_ERRORS);
                } catch (Exception unused) {
                    stateByKey = "accs time out";
                }
                eVarArr[0] = new e(com.alibaba.sdk.android.push.common.a.d.o.copy().msg(stateByKey).detail("connected:" + a.this.c()).build());
            }
            AmsLogger.getImportantLogger().d("register agoo result " + eVarArr[0].a());
            return eVarArr[0];
        }

        private String c() {
            com.alibaba.sdk.android.ams.common.b.b bVarA = com.alibaba.sdk.android.ams.common.b.c.a();
            String strI = com.alibaba.sdk.android.ams.common.a.a.i();
            Context contextB = com.alibaba.sdk.android.ams.common.a.a.b();
            HttpURLConnection httpURLConnection = null;
            try {
                try {
                    HashMap map = new HashMap();
                    map.put("appKey", bVarA.a());
                    map.put("deviceId", UTDevice.getUtdid(contextB));
                    map.put("version", "3.7.7");
                    map.put("utdid", UTDevice.getUtdid(contextB));
                    map.put("os", "2");
                    map.put("package", com.alibaba.sdk.android.ams.common.a.a.k());
                    try {
                        HttpURLConnection httpURLConnectionA = com.alibaba.sdk.android.ams.common.util.a.a(strI, com.alibaba.sdk.android.ams.common.util.c.a(map), "POST");
                        if (httpURLConnectionA == null) {
                            a.e.e("failed to loadConfigFromRemote!");
                            throw new com.alibaba.sdk.android.push.common.util.a.a(com.alibaba.sdk.android.push.common.a.d.p.copy().msg("getDeviceId创建请求连接失败").build());
                        }
                        String strA = i.a(com.alibaba.sdk.android.push.common.util.a.d.CONFIG.a(), httpURLConnectionA);
                        if (httpURLConnectionA != null) {
                            httpURLConnectionA.disconnect();
                        }
                        return strA;
                    } catch (IOException e) {
                        throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.p.copy().msg(e.getMessage()).detail(Log.getStackTraceString(e)).build());
                    }
                } catch (Throwable th) {
                    if (0 != 0) {
                        httpURLConnection.disconnect();
                    }
                    throw th;
                }
            } catch (com.alibaba.sdk.android.push.b.f e2) {
                throw e2;
            } catch (Throwable th2) {
                a.e.w("loadConfigFromRemote failed! error:", th2);
                throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.k.copy().msg(th2.getMessage()).detail(Log.getStackTraceString(th2)).build());
            }
        }

        public synchronized void a() {
            this.d = 0;
            if (!a.this.d || this.e != 2) {
                this.a.sendMessage(this.a.obtainMessage(1, this.g));
            }
        }

        public void a(c<Token> cVar) {
            this.c = cVar;
        }

        public synchronized boolean a(e eVar) {
            if (this.e == 2 || this.d >= 5) {
                return false;
            }
            a.e.d("init retry:" + this.d);
            this.d = this.d + 1;
            this.a.sendMessageDelayed(this.a.obtainMessage(2, this.g), (long) (((int) Math.pow(3.0d, (double) this.d)) * 5000));
            return true;
        }

        public void b() {
            this.a.removeMessages(1);
            this.a.removeMessages(2);
        }

        @Override // android.os.HandlerThread
        protected void onLooperPrepared() {
            this.b = new Handler(Looper.getMainLooper());
            this.a = new Handler() { // from class: com.alibaba.sdk.android.push.g.a.a.1
                @Override // android.os.Handler
                public void handleMessage(Message message) {
                    final e eVarA;
                    if (message.what == 1 || message.what == 2) {
                        final Object obj = message.obj;
                        a.e.d("Looping handleMessage: " + message.what);
                        if (message.what == 1) {
                            removeMessages(2);
                        }
                        if (a.this.d || (eVarA = HandlerThreadC0038a.this.a(obj)) == null) {
                            return;
                        }
                        if (!HandlerThreadC0038a.this.a(eVarA) || HandlerThreadC0038a.this.d <= 1) {
                            HandlerThreadC0038a.this.b.post(new Runnable() { // from class: com.alibaba.sdk.android.push.g.a.a.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    HandlerThreadC0038a.this.c.a((Token) obj, eVarA);
                                }
                            });
                        }
                    }
                }
            };
            a.e.d("Looping Prepared.");
            a.this.b = true;
            a();
        }
    }

    class b extends BroadcastReceiver {
        b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent != null) {
                if ("android.net.conn.CONNECTIVITY_CHANGE".equals(intent.getAction())) {
                    if (intent.getBooleanExtra("noConnectivity", false)) {
                        a.e.e("Network has lost");
                        return;
                    } else if (a.this.d || !a.this.b) {
                        return;
                    }
                } else if (!"android.intent.action.USER_PRESENT".equals(intent.getAction()) || !com.alibaba.sdk.android.push.common.util.a.a(context) || a.this.d || !a.this.b) {
                    return;
                }
                a.this.a.a();
            }
        }
    }

    private a() {
    }

    public static a a() {
        if (f == null) {
            synchronized (a.class) {
                if (f == null) {
                    f = new a();
                }
            }
        }
        return f;
    }

    private void b(boolean z, long j) {
        Context contextB = com.alibaba.sdk.android.ams.common.a.a.b();
        final com.alibaba.sdk.android.ams.common.b.b bVarA = com.alibaba.sdk.android.ams.common.b.c.a();
        String strA = bVarA.a();
        AmsLogger.getImportantLogger().i("init agoo config appkey:" + strA);
        String strD = bVarA.d();
        DispatchConstants.setAmdcServerDomain(new String[]{com.alibaba.sdk.android.ams.common.a.a.g(), com.alibaba.sdk.android.ams.common.a.a.g(), com.alibaba.sdk.android.ams.common.a.a.g()});
        if (com.alibaba.sdk.android.ams.common.a.a.h()) {
            try {
                AwcnConfig.setWifiInfoEnable(false);
            } catch (Throwable unused) {
            }
            try {
                AwcnConfig.setCarrierInfoEnable(false);
            } catch (Throwable unused2) {
            }
            try {
                AmdcRuntimeInfo.setForceHttps(true);
            } catch (Throwable unused3) {
            }
        }
        try {
            AwcnConfig.setAccsSessionCreateForbiddenInBg(false);
        } catch (Throwable unused4) {
        }
        try {
            TaobaoRegister.setEnv(contextB, 0);
            AccsClientConfig accsClientConfigBuild = new AccsClientConfig.Builder().setAppKey(strA).setAppSecret(strD).setTag("AliyunPush").setInappHost(com.alibaba.sdk.android.ams.common.a.a.e()).setChannelHost(com.alibaba.sdk.android.ams.common.a.a.f()).setAccsHeartbeatEnable(true).setConfigEnv(0).loopChannelStart(z).loopChannelInterval(j).build();
            TaobaoRegister.setAccsConfigTag(contextB, "AliyunPush");
            ACCSClient.init(contextB, accsClientConfigBuild);
            TaobaoRegister.setReportPushArrive(new IReportPushArrive() { // from class: com.alibaba.sdk.android.push.g.a.1
                @Override // com.aliyun.ams.emas.push.IReportPushArrive
                public void reportPushArrive(Context context, String str, int i) {
                    com.alibaba.sdk.android.push.d.a aVarA = com.alibaba.sdk.android.push.d.a.a(context);
                    if (aVarA != null) {
                        aVarA.a(bVarA.b(), str, i);
                    }
                }
            });
        } catch (AccsException e2) {
            e2.printStackTrace();
        }
    }

    private void h() {
        Context contextB = com.alibaba.sdk.android.ams.common.a.a.b();
        if (com.alibaba.sdk.android.push.common.util.c.a(contextB)) {
            try {
                contextB.registerReceiver(this.i, g);
                contextB.registerReceiver(this.i, h);
            } catch (Exception e2) {
                e.e("Fail to register broad", e2);
            }
        }
        if (AppInfoUtil.isChannelProcess(contextB)) {
            com.alibaba.sdk.android.push.c.a.a(contextB);
            com.alibaba.sdk.android.push.c.a.a().b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() throws com.alibaba.sdk.android.push.b.f {
        String channelServiceData = AppInfoUtil.getChannelServiceData(com.alibaba.sdk.android.ams.common.a.a.b(), 1);
        int iLastIndexOf = channelServiceData.lastIndexOf(":");
        if (-1 == iLastIndexOf) {
            throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.t);
        }
        String strSubstring = channelServiceData.substring(iLastIndexOf);
        if (StringUtil.isEmpty(strSubstring) || !strSubstring.equals(com.alibaba.sdk.android.push.common.a.b.d())) {
            throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.r);
        }
        String strE = com.alibaba.sdk.android.ams.common.b.c.a().e();
        if (StringUtil.isEmpty(strE) || strE.length() > 32) {
            throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.s);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() throws com.alibaba.sdk.android.push.b.f {
        for (com.alibaba.sdk.android.push.common.a.a aVar : com.alibaba.sdk.android.push.common.a.a.values()) {
            if (!AppInfoUtil.isComponentExists(com.alibaba.sdk.android.ams.common.a.a.b(), aVar.a(), aVar.b())) {
                if (aVar.c()) {
                    throw new com.alibaba.sdk.android.push.b.f(com.alibaba.sdk.android.push.common.a.d.u.copy().msg(aVar.a() + "未配置").build());
                }
                e.w("未配置" + aVar.a() + "; 建议配置,可有效提高推送到达率");
            }
        }
    }

    public synchronized void a(final CommonCallback commonCallback) {
        if (this.c) {
            AmsLogger.getImportantLogger().d("Already startReg, skip.");
            if (commonCallback != null) {
                commonCallback.onFailed(com.alibaba.sdk.android.push.common.a.d.y.getCode(), com.alibaba.sdk.android.push.common.a.d.y.getMsg());
            }
            return;
        }
        this.c = true;
        h();
        this.d = false;
        if (this.a != null) {
            try {
                if (Build.VERSION.SDK_INT >= 18) {
                    this.a.quitSafely();
                } else {
                    this.a.quit();
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        this.a = new HandlerThreadC0038a<>();
        this.a.a(new c<d>() { // from class: com.alibaba.sdk.android.push.g.a.2
            @Override // com.alibaba.sdk.android.push.g.c
            public void a(d dVar, e eVar) {
                if (eVar.a().getCode().equals(com.alibaba.sdk.android.push.common.a.d.a.getCode())) {
                    synchronized (a.class) {
                        a.this.d = true;
                        a.this.b = false;
                        a.this.a.b();
                        a.this.a.quit();
                    }
                }
                com.alibaba.sdk.android.push.g.b.a(commonCallback, eVar);
            }
        });
        this.a.start();
        e.d("getLooper called.");
    }

    public void a(final PushControlService.ConnectionChangeListener connectionChangeListener) {
        try {
            ACCSClient.getAccsClient("AliyunPush").addConnectionListener(new ConnectionListener() { // from class: com.alibaba.sdk.android.push.g.a.3
                @Override // com.taobao.accs.ConnectionListener
                public void onConnect() {
                    connectionChangeListener.onConnect();
                }

                @Override // com.taobao.accs.ConnectionListener
                public void onDisconnect(int i, String str) {
                    ErrorCode errorCodeBuild = com.alibaba.sdk.android.push.common.a.d.a(i, str).build();
                    connectionChangeListener.onDisconnect(errorCodeBuild.getCode(), errorCodeBuild.getMsg());
                }
            });
        } catch (AccsException e2) {
            e2.printStackTrace();
        }
    }

    public void a(boolean z, long j) {
        b(z, j);
    }

    public void b() {
        b(false, 0L);
    }

    public boolean c() {
        try {
            return ACCSClient.getAccsClient("AliyunPush").isConnected();
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    public void d() {
        try {
            ACCSClient.getAccsClient("AliyunPush").reconnect();
        } catch (AccsException e2) {
            e2.printStackTrace();
        }
    }

    public void e() {
        TaobaoRegister.reset();
        this.c = false;
    }

    public void f() {
        try {
            ACCSClient.getAccsClient("AliyunPush").disconnect();
        } catch (AccsException e2) {
            e2.printStackTrace();
        }
    }
}
