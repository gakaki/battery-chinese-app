package io.dcloud.sdk.core;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.webkit.WebView;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class DCloudAOLManager {

    /* JADX INFO: renamed from: a */
    private static String f7080a = "";

    /* JADX INFO: renamed from: b */
    protected static AOLLoader f7081b;

    /* JADX INFO: renamed from: c */
    protected static AtomicBoolean f7082c = new AtomicBoolean(false);

    /* JADX INFO: renamed from: d */
    private static AtomicBoolean f7083d = new AtomicBoolean(false);

    public static class InitConfig {

        /* JADX INFO: renamed from: a */
        private String f7084a;

        /* JADX INFO: renamed from: b */
        private String f7085b;

        /* JADX INFO: renamed from: c */
        private String f7086c;

        /* JADX INFO: renamed from: d */
        private String f7087d;

        /* JADX INFO: renamed from: e */
        private boolean f7088e = false;

        public String getAdId() {
            return this.f7085b;
        }

        public String getAppId() {
            return this.f7084a;
        }

        public String getName() {
            return this.f7087d;
        }

        public String getVersion() {
            return this.f7086c;
        }

        public boolean isDebug() {
            return this.f7088e;
        }

        public InitConfig setAdId(String str) {
            this.f7085b = str;
            return this;
        }

        public InitConfig setAppId(String str) {
            this.f7084a = str;
            return this;
        }

        public void setDebug(boolean z) {
            this.f7088e = z;
        }

        public InitConfig setName(String str) {
            this.f7087d = str;
            return this;
        }

        public InitConfig setVersion(String str) {
            this.f7086c = str;
            return this;
        }
    }

    public static abstract class PrivacyConfig {
        public boolean isAdult() {
            return true;
        }

        public boolean isCanGetAndroidId() {
            return true;
        }

        public boolean isCanGetIP() {
            return true;
        }

        public boolean isCanGetInstallAppList() {
            return true;
        }

        public boolean isCanGetMacAddress() {
            return true;
        }

        public boolean isCanGetOAID() {
            return true;
        }

        public boolean isCanGetRunningApps() {
            return true;
        }

        public boolean isCanUseLocation() {
            return true;
        }

        public boolean isCanUsePhoneState() {
            return true;
        }

        public boolean isCanUseStorage() {
            return true;
        }

        public boolean isCanUseWifiState() {
            return true;
        }

        public boolean isGDTAgreeStrategy() {
            return true;
        }
    }

    public static String getVersion() {
        return f7080a;
    }

    public static void init(Context context, InitConfig initConfig) {
        if (context == null || initConfig == null) {
            throw new NullPointerException("context or config is null");
        }
        if (((context instanceof Activity) || (context instanceof Application)) && !f7082c.get()) {
            f7082c.set(true);
            if (f7081b == null) {
                C2482a c2482aM6616d = C2482a.m6616d();
                c2482aM6616d.m6622b(context);
                c2482aM6616d.m6620a(initConfig);
                f7081b = c2482aM6616d;
                c2482aM6616d.m6624e();
                c2482aM6616d.m6618a(context);
            }
        }
    }

    public static boolean isInit() {
        return f7082c.get();
    }

    public static void updatePrivacyConfig(Context context, JSONObject jSONObject) {
        if (jSONObject == null) {
            throw new RuntimeException("config is null");
        }
        f7081b.updatePrivacyConfig(context, jSONObject);
    }

    public static void initWebViewWithMultiProcess(Context context) {
        if (Build.VERSION.SDK_INT >= 28) {
            for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses()) {
                if (runningAppProcessInfo.pid == Process.myPid()) {
                    if (runningAppProcessInfo.processName.equals(context.getPackageName())) {
                        WebView.setDataDirectorySuffix(runningAppProcessInfo.processName);
                        return;
                    }
                    return;
                }
            }
        }
    }

    public static void setPersonalAd(Context context, boolean z) {
        AOLLoader aOLLoader = f7081b;
        if (aOLLoader != null) {
            aOLLoader.setPersonalAOL(context, z);
        }
    }

    public static boolean getPersonalAd(Context context) {
        AOLLoader aOLLoader = f7081b;
        if (aOLLoader == null) {
            return false;
        }
        return aOLLoader.getPersonalAOL(context);
    }

    public static void setPrivacyConfig(PrivacyConfig privacyConfig) {
        AOLLoader aOLLoader = f7081b;
        if (aOLLoader == null) {
            throw new RuntimeException("please init first");
        }
        if (privacyConfig != null) {
            aOLLoader.setPrivacyConfig(privacyConfig);
            return;
        }
        throw new RuntimeException("config is null");
    }
}
