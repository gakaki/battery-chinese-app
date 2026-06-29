package com.alibaba.ha.adapter;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.ha.adapter.plugin.CrashReporterPlugin;
import com.alibaba.ha.adapter.plugin.NetworkMonitorPlugin;
import com.alibaba.ha.adapter.plugin.factory.PluginFactory;
import com.alibaba.ha.adapter.service.activity.AdapterActivityLifeCycle;
import com.alibaba.ha.adapter.service.apm.APMService;
import com.alibaba.ha.adapter.service.appstatus.AppStatusRegHelper;
import com.alibaba.ha.adapter.service.appstatus.Event1010Handler;
import com.alibaba.ha.adapter.service.crash.CrashService;
import com.alibaba.ha.adapter.service.telescope.TelescopeService;
import com.alibaba.ha.adapter.service.tlog.TLogService;
import com.alibaba.ha.core.AliHaCore;
import com.alibaba.ha.protocol.AliHaParam;
import com.alibaba.ha.protocol.AliHaPlugin;
import com.alibaba.motu.tbrest.SendService;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class AliHaAdapter {
    public static final String TAG = "AliHaAdapter";
    public static final String mHAOSSBucketName = "emasha-online";
    public static final String mHATLogHost = "tlog-emas.aliyuncs.com";
    public static final String mUniversalHost = "adash-emas.cn-hangzhou.aliyuncs.com";
    public Context context;
    public List<Plugin> plugins;

    public AliHaAdapter() {
        this.plugins = new ArrayList();
        this.context = null;
    }

    public static class InstanceCreater {
        public static AliHaAdapter instance = new AliHaAdapter();
    }

    public static synchronized AliHaAdapter getInstance() {
        return InstanceCreater.instance;
    }

    public void addPlugin(Plugin plugin) {
        if (plugin == null || this.plugins.contains(plugin)) {
            return;
        }
        Log.w(TAG, "plugin add to list success, plugin name is " + plugin.name());
        this.plugins.add(plugin);
        if (Plugin.tlog.equals(plugin) && !this.plugins.contains(Plugin.telescope)) {
            this.plugins.add(Plugin.telescope);
        }
        if (Plugin.crashreporter.equals(plugin)) {
            if (!this.plugins.contains(Plugin.telescope)) {
                this.plugins.add(Plugin.telescope);
            }
            if (!this.plugins.contains(Plugin.watch)) {
                this.plugins.add(Plugin.watch);
            }
            if (!this.plugins.contains(Plugin.bizErrorReporter)) {
                this.plugins.add(Plugin.bizErrorReporter);
            }
        }
        if (!Plugin.apm.equals(plugin) || this.plugins.contains(Plugin.networkmonitor)) {
            return;
        }
        this.plugins.add(Plugin.networkmonitor);
    }

    public void removePlugin(Plugin plugin) {
        if (plugin != null) {
            Log.w(TAG, "plugin remove from list success, plugin name is " + plugin.name());
            this.plugins.remove(plugin);
        }
    }

    public Boolean startWithPlugins(AliHaConfig aliHaConfig, List<Plugin> list) {
        if (!isLegal(aliHaConfig).booleanValue()) {
            return false;
        }
        if (list != null && list.size() > 0) {
            this.plugins.addAll(list);
            if (this.plugins.contains(Plugin.tlog) || this.plugins.contains(Plugin.crashreporter)) {
                addPlugin(Plugin.telescope);
            }
            if (this.plugins.contains(Plugin.crashreporter)) {
                addPlugin(Plugin.watch);
                addPlugin(Plugin.bizErrorReporter);
            }
        }
        return start(aliHaConfig);
    }

    private Boolean startWithPlugin(AliHaConfig aliHaConfig, Plugin plugin) {
        if (!isLegal(aliHaConfig).booleanValue()) {
            return false;
        }
        AliHaParam aliHaParamBuildParam = buildParam(aliHaConfig);
        AliHaPlugin aliHaPluginCreatePlugin = PluginFactory.createPlugin(plugin);
        if (aliHaPluginCreatePlugin == null) {
            return false;
        }
        AliHaCore.getInstance().startWithPlugin(aliHaParamBuildParam, aliHaPluginCreatePlugin);
        return true;
    }

    public boolean startCrashReport(AliHaConfig aliHaConfig) {
        addPlugin(Plugin.crashreporter);
        addPlugin(Plugin.telescope);
        addPlugin(Plugin.watch);
        addPlugin(Plugin.bizErrorReporter);
        return start(aliHaConfig).booleanValue();
    }

    public Boolean start(AliHaConfig aliHaConfig) {
        if (!isLegal(aliHaConfig).booleanValue()) {
            return false;
        }
        openPublishEmasHa();
        AliHaParam aliHaParamBuildParam = buildParam(aliHaConfig);
        try {
            if (this.plugins.contains(Plugin.crashreporter)) {
                AliHaCore.getInstance().startWithPlugin(aliHaParamBuildParam, new CrashReporterPlugin());
            } else {
                SendService.getInstance().init(aliHaParamBuildParam.context, aliHaParamBuildParam.appId, aliHaParamBuildParam.appKey, aliHaParamBuildParam.appVersion, aliHaParamBuildParam.channel, aliHaParamBuildParam.userNick);
                SendService.getInstance().appSecret = aliHaParamBuildParam.appSecret;
                Log.i(TAG, "init send service success, appId is " + aliHaParamBuildParam.appId + " appKey is " + aliHaParamBuildParam.appKey + " appVersion is " + aliHaParamBuildParam.appVersion + " channel is " + aliHaParamBuildParam.channel + " userNick is " + aliHaParamBuildParam.userNick);
            }
            if (this.plugins.contains(Plugin.ut)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.ut));
            } else {
                printPluginAdded(Plugin.ut.name());
            }
            if (this.plugins.contains(Plugin.bizErrorReporter)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.bizErrorReporter));
            } else {
                printPluginAdded(Plugin.bizErrorReporter.name());
            }
            if (this.plugins.contains(Plugin.onlineMonitor)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.onlineMonitor));
            } else {
                printPluginAdded(Plugin.onlineMonitor.name());
            }
            if (this.plugins.contains(Plugin.telescope)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.telescope));
            } else {
                printPluginAdded(Plugin.telescope.name());
            }
            if (this.plugins.contains(Plugin.tlog)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.tlog));
                TLogService.changeRasPublishKey(aliHaConfig.rsaPublicKey);
            } else {
                printPluginAdded(Plugin.tlog.name());
            }
            if (this.plugins.contains(Plugin.watch)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.watch));
            } else {
                printPluginAdded(Plugin.watch.name());
            }
            if (this.plugins.contains(Plugin.apm)) {
                AliHaCore.getInstance().registPlugin(PluginFactory.createPlugin(Plugin.apm));
            }
            if (this.plugins.contains(Plugin.networkmonitor)) {
                AliHaPlugin aliHaPluginCreatePlugin = PluginFactory.createPlugin(Plugin.networkmonitor);
                if (aliHaPluginCreatePlugin instanceof NetworkMonitorPlugin) {
                    ((NetworkMonitorPlugin) aliHaPluginCreatePlugin).setRsaPublishKey(aliHaConfig.rsaPublicKey);
                }
                AliHaCore.getInstance().registPlugin(aliHaPluginCreatePlugin);
            }
            AliHaCore.getInstance().start(aliHaParamBuildParam);
            if (Build.VERSION.SDK_INT >= 14) {
                aliHaParamBuildParam.application.registerActivityLifecycleCallbacks(new AdapterActivityLifeCycle());
            } else {
                Log.w(TAG, String.format("build version %s not suppert, registerActivityLifecycleCallbacks failed", Integer.valueOf(Build.VERSION.SDK_INT)));
            }
            initAppStatus(aliHaConfig);
            return true;
        } catch (Exception e) {
            Log.e(TAG, "start plugin error ", e);
            return false;
        }
    }

    private String getBizId() {
        String str = this.plugins.contains(Plugin.crashreporter) ? "ha-crash" : "";
        if (this.plugins.contains(Plugin.apm)) {
            if (str.length() != 0) {
                str = str + "_";
            }
            str = str + "ha-apm";
        }
        if (!this.plugins.contains(Plugin.tlog)) {
            return str;
        }
        if (str.length() != 0) {
            str = str + "_";
        }
        return str + "ha-tlog";
    }

    private void initAppStatus(AliHaConfig aliHaConfig) {
        String bizId = getBizId();
        if (bizId == null || aliHaConfig == null) {
            return;
        }
        AppStatusRegHelper.registeActivityLifecycleCallbacks(aliHaConfig.application);
        HashMap map = new HashMap();
        map.put("_aliyun_biz_id", bizId);
        Event1010Handler event1010Handler = Event1010Handler.getInstance();
        event1010Handler.init(aliHaConfig.application, map);
        AppStatusRegHelper.registerAppStatusCallbacks(event1010Handler);
    }

    private AliHaParam buildParam(AliHaConfig aliHaConfig) {
        AliHaParam aliHaParam = new AliHaParam();
        aliHaParam.application = aliHaConfig.application;
        aliHaParam.context = aliHaConfig.context;
        aliHaParam.appKey = aliHaConfig.appKey;
        aliHaParam.appSecret = aliHaConfig.appSecret;
        if (aliHaConfig.isAliyunos.booleanValue()) {
            aliHaParam.appId = aliHaParam.appKey + "@aliyunos";
        } else {
            aliHaParam.appId = aliHaParam.appKey + "@android";
        }
        aliHaParam.appVersion = aliHaConfig.appVersion;
        aliHaParam.channel = aliHaConfig.channel;
        aliHaParam.userNick = aliHaConfig.userNick;
        return aliHaParam;
    }

    private Boolean isLegal(AliHaConfig aliHaConfig) {
        if (aliHaConfig == null) {
            Log.e(TAG, "config is null ");
            return false;
        }
        if (aliHaConfig.application == null) {
            Log.e(TAG, "application is null ");
            return false;
        }
        if (aliHaConfig.context == null) {
            Log.e(TAG, "context is null ");
            return false;
        }
        if (aliHaConfig.appKey == null || aliHaConfig.appSecret == null || aliHaConfig.appVersion == null) {
            Log.e(TAG, "config is unlegal, ha plugin start failure  appKey is " + aliHaConfig.appKey + " appVersion is " + aliHaConfig.appVersion + " appSecret is " + aliHaConfig.appSecret);
            return false;
        }
        if (this.plugins.contains(Plugin.tlog) && TextUtils.isEmpty(aliHaConfig.rsaPublicKey)) {
            Log.e(TAG, "rsaPublicKey is empty ");
            return false;
        }
        this.context = aliHaConfig.context;
        return true;
    }

    private void printPluginAdded(String str) {
        Log.w(TAG, "plugin " + str + " in plugin list, add success! ");
    }

    public void openDebug(Boolean bool) {
        TLogService.OpenDebug(bool);
        APMService.openDebug(bool);
    }

    public void updateVersion(String str) {
        CrashService.updateApppVersion(str);
    }

    public void updateUserNick(String str) {
        CrashService.updateUserNick(str);
    }

    public void updateChannel(String str) {
        CrashService.updateChannel(str);
    }

    public void changeHost(String str) {
        if (str != null) {
            CrashService.changeHost(str);
            SendService.getInstance().changeHost(str);
        }
    }

    private void changeTLogHost() {
        TLogService.changeHost(mHATLogHost);
    }

    private void changeTLogBucketName() {
        TLogService.changeBucketName(mHAOSSBucketName);
    }

    public void setBootPath(String[] strArr, long j) {
        TelescopeService.setBootPath(strArr, j);
    }

    public void openHttp(Boolean bool) {
        if (bool != null) {
            SendService.getInstance().openHttp = bool;
        }
    }

    public void openPublishEmasHa() {
        changeHost(mUniversalHost);
        changeTLogHost();
        changeTLogBucketName();
    }

    public void changeAppSecretKey(String str) {
        if (str != null) {
            SendService.getInstance().appSecret = str;
        }
    }
}
