package io.dcloud.sdk.poly.base.utils;

import io.dcloud.sdk.core.DCloudAOLManager;
import io.dcloud.sdk.core.util.Const;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class PrivacyManager {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile PrivacyManager f855c;
    private DCloudAOLManager.PrivacyConfig a;
    private final Map b = new HashMap();

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public static class a extends DCloudAOLManager.PrivacyConfig {
        private boolean isAllowPrivacy = true;

        public abstract String getAndroidId();

        public abstract String[] getImeis();

        public abstract String getImsi();

        public String getMacAddress() {
            return null;
        }

        public abstract boolean isAllowPrivacy();
    }

    private PrivacyManager() {
    }

    public static PrivacyManager getInstance() {
        if (f855c == null) {
            synchronized (PrivacyManager.class) {
                if (f855c == null) {
                    f855c = new PrivacyManager();
                }
            }
        }
        return f855c;
    }

    public String[] a() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig instanceof a) {
            return ((a) privacyConfig).getImeis();
        }
        return null;
    }

    public String b() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        return privacyConfig instanceof a ? ((a) privacyConfig).getImsi() : "";
    }

    public String c() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        return privacyConfig instanceof a ? ((a) privacyConfig).getAndroidId() : "";
    }

    public boolean d() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig instanceof a) {
            return ((a) privacyConfig).isAllowPrivacy();
        }
        return true;
    }

    public boolean e() {
        return this.a != null;
    }

    public Map<String, Boolean> getPrivacyMap() {
        return this.b;
    }

    public void updateConfig(DCloudAOLManager.PrivacyConfig privacyConfig) {
        this.a = privacyConfig;
        this.b.put(Const.PrivacyType.IS_ADULT, Boolean.valueOf(privacyConfig.isAdult()));
        this.b.put(Const.PrivacyType.IS_CAN_USE_PHONE_STATE, Boolean.valueOf(privacyConfig.isCanUsePhoneState()));
        this.b.put(Const.PrivacyType.IS_CAN_USE_STORAGE, Boolean.valueOf(privacyConfig.isCanUseStorage()));
        this.b.put(Const.PrivacyType.IS_CAN_USE_LOCATION, Boolean.valueOf(privacyConfig.isCanUseLocation()));
        this.b.put(Const.PrivacyType.IS_CAN_USE_WIFI_STATE, Boolean.valueOf(privacyConfig.isCanUseWifiState()));
        this.b.put(Const.PrivacyType.IS_CAN_GET_INSTALL_APP_LIST, Boolean.valueOf(privacyConfig.isCanGetInstallAppList()));
        this.b.put(Const.PrivacyType.IS_CAN_GET_RUNNING_APPS, Boolean.valueOf(privacyConfig.isCanGetRunningApps()));
        this.b.put(Const.PrivacyType.IS_CAN_GET_MAC, Boolean.valueOf(privacyConfig.isCanGetMacAddress()));
        this.b.put(Const.PrivacyType.IS_CAN_GET_ANDROID_ID, Boolean.valueOf(privacyConfig.isCanGetAndroidId()));
    }
}
