package com.ali.telescope.api;

import android.app.Application;
import com.ali.telescope.base.plugin.INameConverter;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.data.AppConfig;
import com.ali.telescope.data.DeviceInfoManager;
import com.ali.telescope.data.beans.AppParam;
import com.ali.telescope.interfaces.OnAccurateBootListener;
import com.ali.telescope.interfaces.TelescopeErrReporter;
import com.ali.telescope.interfaces.TelescopeEventData;
import com.ali.telescope.internal.c.a;
import com.ali.telescope.internal.c.b;
import com.ali.telescope.internal.c.c;
import com.ali.telescope.internal.report.ErrReporterListener;
import com.ali.telescope.internal.report.ErrorReportManager;
import com.ali.telescope.internal.report.ReportManager;
import com.ali.telescope.internal.report.SendManager;
import com.ali.telescope.util.StrictRuntime;
import com.ali.telescope.util.TelescopeLog;
import com.aliyun.ams.emas.push.notification.f;
import com.taobao.accs.common.Constants;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class Telescope {
    private static Telescope instance;
    private Application application;
    private c tcontext = null;

    public interface OnDesignatedActivityName {
    }

    private Telescope(Application application) {
        this.application = null;
        this.application = application;
    }

    public static void start(TelescopeConfig telescopeConfig) {
        try {
            telescopeConfig.checkValid();
            instance = new Telescope(telescopeConfig.application);
            TelescopeLog.sLogLevel = telescopeConfig.logLevel;
            StrictRuntime.sStrict = telescopeConfig.isStrictMode;
            instance.init(telescopeConfig);
            telescopeConfig.recycle();
        } catch (Throwable th) {
            th.printStackTrace();
            StrictRuntime.onHandle("init", "build failed! check your init params.", th);
        }
    }

    public void notifyPluginConfigUpdate(String str) {
        a.a(str, this.application);
    }

    private boolean init(TelescopeConfig telescopeConfig) throws Throwable {
        initAppConfig(telescopeConfig);
        DeviceInfoManager.instance().init(this.application);
        loadPluginData(telescopeConfig);
        this.tcontext = new c();
        if (telescopeConfig.nameConverter != null) {
            instance.tcontext.a(telescopeConfig.nameConverter);
        } else {
            instance.tcontext.a(INameConverter.DEFAULT_CONVERTR);
        }
        initSuperlog();
        ErrorReportManager.initContext(telescopeConfig.application);
        addTelescopeErrorReporter(new ErrReporterListener());
        b.a(this.application, this.tcontext);
        Map<String, com.ali.telescope.internal.c.a.a> mapA = a.a();
        b.a(mapA);
        updateAwbPlugin(mapA);
        return true;
    }

    private void updateAwbPlugin(Map<String, com.ali.telescope.internal.c.a.a> map) {
        com.ali.telescope.internal.c.a.a aVar;
        if (!com.ali.telescope.internal.a.a || (aVar = map.get(PluginIDContant.KEY_MAINTHREADBLOCKPLUGIN)) == null) {
            return;
        }
        boolean z = aVar.d;
    }

    private void initAppConfig(TelescopeConfig telescopeConfig) {
        AppParam appParam = new AppParam();
        appParam.appKey = telescopeConfig.appKey;
        appParam.versionName = telescopeConfig.appVersion;
        appParam.packageName = telescopeConfig.packageName;
        appParam.utdid = TelescopeConfig.utdid;
        AppParam.imei = TelescopeConfig.imei;
        AppParam.imsi = TelescopeConfig.imsi;
        AppParam.channel = TelescopeConfig.channel;
        appParam.isAliyunos = telescopeConfig.isAliyunos;
        AppConfig.init(appParam);
    }

    private void loadPluginData(TelescopeConfig telescopeConfig) throws Throwable {
        a.a(this.application, telescopeConfig.appVersion);
    }

    private void initSuperlog() {
        com.ali.telescope.internal.b.a.b().post(new Runnable() { // from class: com.ali.telescope.api.Telescope.1
            @Override // java.lang.Runnable
            public void run() {
                HashMap<String, String> map = new HashMap<>();
                if (AppConfig.isAliyunos.booleanValue()) {
                    map.put(f.APP_ID, AppConfig.appKey + "@aliyunos");
                } else {
                    map.put(f.APP_ID, AppConfig.appKey + "@android");
                }
                map.put("appKey", AppConfig.appKey);
                map.put("appVersion", AppConfig.versionName);
                map.put(Constants.KEY_PACKAGE_NAME, AppConfig.packageName);
                map.put("utdid", AppConfig.utdid);
                HashMap<String, String> map2 = new HashMap<>();
                map2.put("isRooted", String.valueOf(DeviceInfoManager.instance().getIsRooted()));
                map2.put("isEmulator", String.valueOf(DeviceInfoManager.instance().isEmulator()));
                map2.put("mobileBrand", String.valueOf(DeviceInfoManager.instance().getMobileBrand()));
                map2.put("mobileModel", String.valueOf(DeviceInfoManager.instance().getMobileModel()));
                map2.put("apiLevel", String.valueOf(DeviceInfoManager.instance().getApiLevel()));
                map2.put("storeTotalSize", String.valueOf(DeviceInfoManager.instance().getStoreTotalSize()));
                map2.put("deviceTotalMemory", String.valueOf(DeviceInfoManager.instance().getDeviceTotalMemory()));
                map2.put("memoryThreshold", String.valueOf(DeviceInfoManager.instance().getMemoryThreshold()));
                map2.put("cpuModel", String.valueOf(DeviceInfoManager.instance().getCpuModel()));
                map2.put("cpuBrand", String.valueOf(DeviceInfoManager.instance().getCpuBrand()));
                map2.put("cpuArch", String.valueOf(DeviceInfoManager.instance().getCpuArch()));
                map2.put("cpuProcessCount", String.valueOf(DeviceInfoManager.instance().getCpuProcessCount()));
                map2.put("cpuFreqArray", Arrays.toString(DeviceInfoManager.instance().getCpuFreqArray()));
                map2.put("cpuMaxFreq", String.valueOf(DeviceInfoManager.instance().getCpuMaxFreq()));
                map2.put("cpuMinFreq", String.valueOf(DeviceInfoManager.instance().getCpuMinFreq()));
                map2.put("gpuMaxFreq", String.valueOf(DeviceInfoManager.instance().getGpuMaxFreq()));
                map2.put("screenWidth", String.valueOf(DeviceInfoManager.instance().getScreenWidth()));
                map2.put("screenHeight", String.valueOf(DeviceInfoManager.instance().getScreenHeight()));
                map2.put("screenDensity", String.valueOf(DeviceInfoManager.instance().getScreenDensity()));
                ReportManager.getInstance().initSuperLog(Telescope.this.application, map, map2);
                if (SendManager.SEND_TOOL_SWITCH == 0) {
                    SendManager.initRestAPI(Telescope.this.application);
                }
            }
        });
    }

    public static void addOnAccurateBootListener(OnAccurateBootListener onAccurateBootListener) {
        Telescope telescope = instance;
        if (telescope == null) {
            return;
        }
        telescope.tcontext.addOnAccurateBootListener(onAccurateBootListener);
    }

    public static void addTelescopeErrorReporter(TelescopeErrReporter telescopeErrReporter) {
        if (telescopeErrReporter != null) {
            ErrorReportManager.addTelescopeErrorReporter(telescopeErrReporter);
        }
    }

    public static void addTelescopeEventDataListener(TelescopeEventData telescopeEventData) {
        if (telescopeEventData != null) {
            SendManager.addListener(telescopeEventData);
        }
    }

    public static class TelescopeConfig {
        public static String channel = null;
        public static String imei = null;
        public static String imsi = null;
        public static String utdid = "undefined";
        public INameConverter nameConverter;
        private int logLevel = 1;
        private boolean isStrictMode = false;
        private Application application = null;
        public String appKey = null;
        private String appVersion = "";
        public String packageName = null;
        public Boolean isAliyunos = false;

        public TelescopeConfig logLevel(int i) {
            this.logLevel = i;
            return this;
        }

        public TelescopeConfig application(Application application) {
            this.application = application;
            return this;
        }

        public TelescopeConfig strictMode(boolean z) {
            this.isStrictMode = z;
            return this;
        }

        public TelescopeConfig appKey(String str) {
            this.appKey = str;
            return this;
        }

        public TelescopeConfig appVersion(String str) {
            this.appVersion = str;
            return this;
        }

        public TelescopeConfig packageName(String str) {
            this.packageName = str;
            return this;
        }

        public TelescopeConfig nameConverter(INameConverter iNameConverter) {
            this.nameConverter = iNameConverter;
            return this;
        }

        public TelescopeConfig imsi(String str) {
            imsi = str;
            return this;
        }

        public TelescopeConfig imei(String str) {
            imei = str;
            return this;
        }

        public TelescopeConfig channel(String str) {
            channel = str;
            return this;
        }

        public TelescopeConfig utdid(String str) {
            utdid = str;
            return this;
        }

        public TelescopeConfig isAliyunos(Boolean bool) {
            this.isAliyunos = bool;
            return this;
        }

        public void checkValid() throws RuntimeException {
            if (this.application == null || this.appKey == null || this.appVersion == null || this.packageName == null || this.nameConverter == null || channel == null) {
                throw new RuntimeException("You must set application!");
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void recycle() {
            this.application = null;
            this.logLevel = 1;
            this.isStrictMode = false;
        }
    }

    public static void reportTaskStart(String str) {
        c cVar;
        Telescope telescope = instance;
        if (telescope == null || (cVar = telescope.tcontext) == null) {
            return;
        }
        cVar.getBeanReport().send(new com.ali.telescope.internal.plugins.h.c(str, System.currentTimeMillis(), true));
    }

    public static void reportTaskEnd(String str) {
        c cVar;
        Telescope telescope = instance;
        if (telescope == null || (cVar = telescope.tcontext) == null) {
            return;
        }
        cVar.getBeanReport().send(new com.ali.telescope.internal.plugins.h.c(str, System.currentTimeMillis(), false));
    }
}
