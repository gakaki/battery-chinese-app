package com.alibaba.sdk.android.push.b;

import android.content.Context;
import android.graphics.Bitmap;
import anet.channel.util.ALog;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import com.alibaba.sdk.android.crashdefend.CrashDefendApi;
import com.alibaba.sdk.android.crashdefend.CrashDefendCallback;
import com.alibaba.sdk.android.error.ErrorCode;
import com.alibaba.sdk.android.logger.LogLevel;
import com.alibaba.sdk.android.push.CloudPushService;
import com.alibaba.sdk.android.push.CommonCallback;
import com.alibaba.sdk.android.push.notification.CPushMessage;
import com.alibaba.sdk.android.sender.AlicloudSender;
import com.alibaba.sdk.android.sender.SdkInfo;
import com.taobao.accs.ACCSClient;
import com.taobao.accs.utl.AccsLogger;

/* JADX INFO: loaded from: classes.dex */
public class b implements CloudPushService {
    private static b a = new b();
    private a b;
    private Context c;
    private boolean d = true;

    public static b a() {
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(final Context context, final CommonCallback commonCallback) {
        AmsLogger.getImportantLogger().i("call register");
        com.alibaba.sdk.android.push.g.a.a().a(new CommonCallback() { // from class: com.alibaba.sdk.android.push.b.b.23
            @Override // com.alibaba.sdk.android.push.CommonCallback
            public void onFailed(String str, String str2) {
                commonCallback.onFailed(str, str2);
            }

            @Override // com.alibaba.sdk.android.push.CommonCallback
            public void onSuccess(String str) {
                commonCallback.onSuccess(str);
                b.this.b.b(context);
            }
        });
        com.alibaba.sdk.android.push.d.a.a(context).a(com.alibaba.sdk.android.ams.common.b.c.a().a());
        b();
        a(context, com.alibaba.sdk.android.ams.common.b.c.a().a(), com.alibaba.sdk.android.ams.common.b.c.a().d());
    }

    private synchronized void a(Context context, String str, String str2) {
        com.alibaba.sdk.android.push.a.a.a().a(context, str, str2, "3.7.7");
        com.alibaba.sdk.android.push.a.a.a().a(new com.alibaba.sdk.android.push.a.b() { // from class: com.alibaba.sdk.android.push.b.b.25
            @Override // com.alibaba.sdk.android.push.a.b
            public void a(boolean z) {
                com.alibaba.sdk.android.push.d.a.a().a(z);
            }
        });
    }

    private boolean a(String str, CommonCallback commonCallback, Runnable runnable) {
        if (this.c == null) {
            AmsLogger.getImportantLogger().e("please call PushServiceFactory.init first");
            if (commonCallback != null) {
                ErrorCode errorCodeBuild = com.alibaba.sdk.android.push.common.a.d.w.copy().detail(str).build();
                commonCallback.onFailed(errorCodeBuild.getCode(), errorCodeBuild.getMsg());
            }
            return false;
        }
        c();
        if (this.d) {
            if (runnable == null) {
                return true;
            }
            runnable.run();
            return true;
        }
        AmsLogger.getImportantLogger().e("push disabled");
        if (commonCallback != null) {
            ErrorCode errorCodeBuild2 = com.alibaba.sdk.android.push.common.a.d.v.copy().detail(str).build();
            commonCallback.onFailed(errorCodeBuild2.getCode(), errorCodeBuild2.getMsg());
        }
        return false;
    }

    private void b() {
        SdkInfo sdkInfo = new SdkInfo();
        sdkInfo.setSdkId("push");
        sdkInfo.setSdkVersion("3.7.7");
        sdkInfo.setAppKey(com.alibaba.sdk.android.ams.common.b.c.a().a());
        if (com.alibaba.sdk.android.ams.common.a.a.a() != null) {
            AlicloudSender.asyncSend(com.alibaba.sdk.android.ams.common.a.a.a(), sdkInfo);
        } else {
            AlicloudSender.asyncSend(com.alibaba.sdk.android.ams.common.a.a.b(), sdkInfo);
        }
    }

    private void c() {
        if (this.b != null || this.c == null) {
            return;
        }
        this.b = new a(this.c);
    }

    public void a(Context context) {
        AmsLogger.getImportantLogger().i("Initialize Mobile Push service...");
        this.c = context;
        if (this.b == null) {
            this.b = new a(context);
        }
        CrashDefendApi.registerCrashDefendSdk(context, "push", "3.7.7", 10, 5, new CrashDefendCallback() { // from class: com.alibaba.sdk.android.push.b.b.1
            @Override // com.alibaba.sdk.android.crashdefend.CrashDefendCallback
            public void onSdkClosed(int i) {
                AmsLogger.getImportantLogger().e("crash limit exceeds, close forever");
                b.this.d = false;
            }

            @Override // com.alibaba.sdk.android.crashdefend.CrashDefendCallback
            public void onSdkStart(int i, int i2, int i3) {
                b.this.d = true;
            }

            @Override // com.alibaba.sdk.android.crashdefend.CrashDefendCallback
            public void onSdkStop(int i, int i2, int i3, long j) {
                AmsLogger.getImportantLogger().e("crash limit exceeds");
                b.this.d = false;
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void addAlias(final String str, final CommonCallback commonCallback) {
        a("addAlias", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.2
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b(str, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void bindAccount(final String str, final CommonCallback commonCallback) {
        a("bindAccount", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.26
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(str, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void bindPhoneNumber(final String str, final CommonCallback commonCallback) {
        a("bindPhoneNumber", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.21
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.d(str, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void bindTag(final int i, final String[] strArr, final String str, final CommonCallback commonCallback) {
        a("bindTag", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.28
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(i, strArr, str, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void checkPushChannelStatus(final CommonCallback commonCallback) {
        a("checkPushChannelStatus", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.17
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.f(commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void clearNotifications() {
        a("clearNotifications", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.14
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b();
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void clickMessage(final CPushMessage cPushMessage) {
        a("clickMessage", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.19
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(cPushMessage);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void closeDoNotDisturbMode() {
        a("closeDoNotDisturbMode", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.7
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(false);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void dismissMessage(final CPushMessage cPushMessage) {
        a("dismissMessage", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.18
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b(cPushMessage);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public String getDeviceId() {
        if (a("getDeviceId", (CommonCallback) null, (Runnable) null)) {
            return this.b.a();
        }
        return null;
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public String getUTDeviceId() {
        if (a("getUTDeviceId", (CommonCallback) null, (Runnable) null)) {
            return this.b.a(this.c);
        }
        return null;
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void listAliases(final CommonCallback commonCallback) {
        a("listAlias", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.4
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b(commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void listTags(final int i, final CommonCallback commonCallback) {
        a("listTags", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.30
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(i, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void onAppStart() {
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public synchronized void register(final Context context, final CommonCallback commonCallback) {
        if (context != null) {
            a("register", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.12
                @Override // java.lang.Runnable
                public void run() {
                    ALog.setUseTlog(false);
                    ACCSClient.changeNetworkSdkLoggerToAccs();
                    b.this.a(context, commonCallback);
                }
            });
            return;
        }
        AmsLogger.getImportantLogger().e("context null");
        if (commonCallback != null) {
            ErrorCode errorCodeBuild = com.alibaba.sdk.android.push.common.a.d.q.copy().detail("register context null").build();
            commonCallback.onFailed(errorCodeBuild.getCode(), errorCodeBuild.getMsg());
        }
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void register(Context context, String str, String str2, CommonCallback commonCallback) {
        if (commonCallback != null) {
            ErrorCode errorCodeBuild = com.alibaba.sdk.android.push.common.a.d.x.copy().msg("请使用PushServiceFactory.init(Context appContext, String appKey, String appSecret)动态设置appKey appSecret").build();
            commonCallback.onFailed(errorCodeBuild.getCode(), errorCodeBuild.getMsg());
        }
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void removeAlias(final String str, final CommonCallback commonCallback) {
        a(com.taobao.agoo.a.a.a.JSON_CMD_REMOVEALIAS, commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.3
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.c(str, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setAppSecret(final String str) {
        a("setAppSecret", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.13
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.c(str);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setAppkey(final String str) {
        a("setAppKey", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.11
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b(str);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setDebug(final boolean z) {
        a("setDebug", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.24
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b(z);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setDoNotDisturb(final int i, final int i2, final int i3, final int i4, final CommonCallback commonCallback) {
        a("setDoNotDisturb", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.6
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(i, i2, i3, i4, commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setLogLevel(final int i) {
        a("setLogLevel", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.5
            @Override // java.lang.Runnable
            public void run() {
                AmsLogger.log_level = i;
                int i2 = 0;
                ALog.setUseTlog(false);
                ACCSClient.changeNetworkSdkLoggerToAccs();
                int i3 = i;
                if (i3 == -1) {
                    AccsLogger.enable(false);
                    i2 = 5;
                } else {
                    if (i3 != 0 && i3 != 2 && i3 != 1) {
                        return;
                    }
                    AccsLogger.enable(true);
                    int i4 = i;
                    if (i4 == 0) {
                        AccsLogger.setLevel(LogLevel.WARN);
                        i2 = 3;
                    } else {
                        if (i4 == 1) {
                            AccsLogger.setLevel(LogLevel.INFO);
                            ALog.setLevel(2);
                            return;
                        }
                        AccsLogger.setLevel(LogLevel.DEBUG);
                    }
                }
                ALog.setLevel(i2);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setNotificationLargeIcon(final Bitmap bitmap) {
        a("setNotificationLargeIcon", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.9
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(bitmap);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setNotificationSmallIcon(final int i) {
        a("setNotificationSmallIcon", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.10
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(i);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setNotificationSoundFilePath(final String str) {
        a("setNotificationSoundFilePath", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.8
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(str);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void setPushIntentService(final Class cls) {
        a("setPushIntentService", (CommonCallback) null, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.20
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(cls);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void turnOffPushChannel(final CommonCallback commonCallback) {
        a("turnOffPushChannel", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.16
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.d(commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void turnOnPushChannel(final CommonCallback commonCallback) {
        a("turnOnPushChannel", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.15
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.e(commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void unbindAccount(final CommonCallback commonCallback) {
        a("unbindAccount", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.27
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.a(commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void unbindPhoneNumber(final CommonCallback commonCallback) {
        a("unbindPhoneNumber", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.22
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.c(commonCallback);
            }
        });
    }

    @Override // com.alibaba.sdk.android.push.CloudPushService
    public void unbindTag(final int i, final String[] strArr, final String str, final CommonCallback commonCallback) {
        a("unBindTag", commonCallback, new Runnable() { // from class: com.alibaba.sdk.android.push.b.b.29
            @Override // java.lang.Runnable
            public void run() {
                b.this.b.b(i, strArr, str, commonCallback);
            }
        });
    }
}
