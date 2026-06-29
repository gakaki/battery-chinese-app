package io.dcloud.api.custom.base;

import io.dcloud.sdk.core.DCloudAOLManager;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class UniAdPrivacyConfig {
    private DCloudAOLManager.PrivacyConfig a;

    public UniAdPrivacyConfig(DCloudAOLManager.PrivacyConfig privacyConfig) {
        this.a = privacyConfig;
    }

    public boolean isAdult() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isAdult();
    }

    public boolean isCanGetAndroidId() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanGetAndroidId();
    }

    public boolean isCanGetIP() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanGetIP();
    }

    public boolean isCanGetInstallAppList() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanGetInstallAppList();
    }

    public boolean isCanGetMacAddress() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanGetMacAddress();
    }

    public boolean isCanGetOAID() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanGetOAID();
    }

    public boolean isCanGetRunningApps() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanGetRunningApps();
    }

    public boolean isCanUseLocation() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanUseLocation();
    }

    public boolean isCanUsePhoneState() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanUsePhoneState();
    }

    public boolean isCanUseSensor() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanUseSensor();
    }

    public boolean isCanUseSimOperator() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanUseSimOperator();
    }

    public boolean isCanUseStorage() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanUseStorage();
    }

    public boolean isCanUseWifiState() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isCanUseWifiState();
    }

    public boolean isGDTAgreeStrategy() {
        DCloudAOLManager.PrivacyConfig privacyConfig = this.a;
        if (privacyConfig == null) {
            return true;
        }
        return privacyConfig.isGDTAgreeStrategy();
    }
}
