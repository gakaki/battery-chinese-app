package com.alibaba.ha.adapter.plugin;

import android.app.Application;
import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.ha.adapter.AliHaAdapter;
import com.alibaba.ha.adapter.Plugin;
import com.alibaba.ha.adapter.service.RandomService;
import com.alibaba.ha.adapter.service.godeye.GodEyeAppAllInfoListener;
import com.alibaba.ha.adapter.service.godeye.GodEyeOnAccurateBootListener;
import com.alibaba.ha.adapter.service.telescope.TelescopeService;
import com.alibaba.ha.protocol.AliHaParam;
import com.alibaba.ha.protocol.AliHaPlugin;
import com.alibaba.motu.tbrest.utils.AppUtils;
import com.alibaba.motu.tbrest.utils.DeviceUtils;
import com.taobao.android.tlog.message.TLogMessage;
import com.taobao.android.tlog.uploader.TLogUploader;
import com.taobao.tao.log.LogLevel;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.godeye.GodeyeInitializer;
import com.taobao.tao.log.monitor.DefaultTLogMonitorImpl;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class TLogPlugin implements AliHaPlugin {
    public AtomicBoolean enabling = new AtomicBoolean(false);

    @Override // com.alibaba.ha.protocol.AliHaPlugin
    public String getName() {
        return Plugin.tlog.name();
    }

    @Override // com.alibaba.ha.protocol.AliHaPlugin
    public void start(AliHaParam aliHaParam) {
        Application application = aliHaParam.application;
        Context context = aliHaParam.context;
        String str = aliHaParam.appKey;
        String str2 = aliHaParam.appId;
        String randomNum = aliHaParam.appSecret;
        String str3 = aliHaParam.appVersion;
        String str4 = aliHaParam.userNick;
        String utdid = DeviceUtils.getUtdid(context);
        if (context == null || str == null || str3 == null) {
            Log.e(AliHaAdapter.TAG, "param is unlegal, tlog plugin start failure ");
            return;
        }
        LogLevel logLevel = LogLevel.W;
        String myProcessNameByAppProcessInfo = AppUtils.getMyProcessNameByAppProcessInfo(context);
        if (myProcessNameByAppProcessInfo == null) {
            myProcessNameByAppProcessInfo = "DEFAULT";
        }
        String str5 = myProcessNameByAppProcessInfo;
        if (TextUtils.isEmpty(randomNum) && (randomNum = new RandomService().getRandomNum()) == null) {
            randomNum = "8951ae070be6560f4fc1401e90a83a4e";
        }
        String str6 = randomNum;
        Log.i(AliHaAdapter.TAG, "init tlog, appKey is " + str + " appVersion is " + str3 + " logLevel is " + logLevel + " namePrefix is " + str5);
        if (this.enabling.compareAndSet(false, true)) {
            try {
                TLogInitializer.getInstance().builder(context, logLevel, "logs", str5, str, str3).setApplication(application).setSecurityKey(str6).setUserNick(str4).setUtdid(utdid).setAppId(str2).init();
                TLogInitializer.getInstance().settLogMonitor(new DefaultTLogMonitorImpl());
                TLogInitializer.getInstance().setLogUploader(new TLogUploader());
                TLogInitializer.getInstance().setMessageSender(new TLogMessage());
                TelescopeService.addOnAccurateBootListener(new GodEyeOnAccurateBootListener());
                GodeyeInitializer.getInstance().registGodEyeAppListener(new GodEyeAppAllInfoListener());
            } catch (Exception e) {
                Log.e(AliHaAdapter.TAG, "param is unlegal, tlog plugin start failure ", e);
            }
        }
    }
}
