package io.dcloud.sdk.poly.base.utils;

import io.dcloud.sdk.core.DCloudAOLManager;
import io.dcloud.sdk.core.util.Const;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class PrivacyManager {

    /* JADX INFO: renamed from: a */
    private static volatile PrivacyManager f7204a;

    /* JADX INFO: renamed from: b */
    private DCloudAOLManager.PrivacyConfig f7205b;

    /* JADX INFO: renamed from: c */
    private final Map<String, Boolean> f7206c = new HashMap();

    /* JADX INFO: renamed from: io.dcloud.sdk.poly.base.utils.PrivacyManager$a */
    public static class C2663a extends DCloudAOLManager.PrivacyConfig {
        private boolean isAllowPrivacy = true;

        public String getAndroidId() {
            return null;
        }

        public String[] getImeis() {
            return null;
        }

        public String getImsi() {
            return null;
        }

        public String getMacAddress() {
            return null;
        }

        public boolean isAllowPrivacy() {
            return this.isAllowPrivacy;
        }
    }

    private PrivacyManager() {
    }

    /* JADX INFO: renamed from: a */
    public String[] m7462a() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.f7205b;
        if (privacyConfig instanceof C2663a) {
            return ((C2663a) privacyConfig).getImeis();
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    public String m7463b() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.f7205b;
        return privacyConfig instanceof C2663a ? ((C2663a) privacyConfig).getImsi() : "";
    }

    /* JADX INFO: renamed from: c */
    public String m7464c() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.f7205b;
        return privacyConfig instanceof C2663a ? ((C2663a) privacyConfig).getAndroidId() : "";
    }

    /* JADX INFO: renamed from: d */
    public boolean m7465d() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.f7205b;
        if (privacyConfig instanceof C2663a) {
            return ((C2663a) privacyConfig).isAllowPrivacy();
        }
        return true;
    }

    /* JADX INFO: renamed from: e */
    public boolean m7466e() {
        return this.f7205b != null;
    }

    public Map<String, Boolean> getPrivacyMap() {
        return this.f7206c;
    }

    public static PrivacyManager getInstance() {
        if (f7204a == null) {
            synchronized (PrivacyManager.class) {
                if (f7204a == null) {
                    f7204a = new PrivacyManager();
                }
            }
        }
        return f7204a;
    }

    public void updateConfig(DCloudAOLManager.PrivacyConfig privacyConfig) {
        this.f7205b = privacyConfig;
        this.f7206c.put(Const.PrivacyType.IS_ADULT, Boolean.valueOf(privacyConfig.isAdult()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_USE_PHONE_STATE, Boolean.valueOf(privacyConfig.isCanUsePhoneState()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_USE_STORAGE, Boolean.valueOf(privacyConfig.isCanUseStorage()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_USE_LOCATION, Boolean.valueOf(privacyConfig.isCanUseLocation()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_USE_WIFI_STATE, Boolean.valueOf(privacyConfig.isCanUseWifiState()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_GET_INSTALL_APP_LIST, Boolean.valueOf(privacyConfig.isCanGetInstallAppList()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_GET_RUNNING_APPS, Boolean.valueOf(privacyConfig.isCanGetRunningApps()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_GET_MAC, Boolean.valueOf(privacyConfig.isCanGetMacAddress()));
        this.f7206c.put(Const.PrivacyType.IS_CAN_GET_ANDROID_ID, Boolean.valueOf(privacyConfig.isCanGetAndroidId()));
    }
}
