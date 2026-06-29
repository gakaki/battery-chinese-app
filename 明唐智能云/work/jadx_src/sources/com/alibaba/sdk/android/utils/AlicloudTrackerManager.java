package com.alibaba.sdk.android.utils;

import android.app.Application;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.sdk.android.utils.crashdefend.SDKMessageCallback;
import com.taobao.accs.common.Constants;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class AlicloudTrackerManager {
    private static AlicloudTrackerManager a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private c f295a = new c();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.alibaba.sdk.android.utils.crashdefend.b f296a;
    private Map<String, AlicloudTracker> c;

    private AlicloudTrackerManager(Application application) {
        this.f296a = null;
        HashMap map = new HashMap(4);
        map.put("kVersion", "1.1.4");
        map.put(Constants.KEY_PACKAGE_NAME, application.getPackageName());
        this.f295a.a(application, map);
        this.c = new HashMap();
        this.f296a = com.alibaba.sdk.android.utils.crashdefend.b.a(application, this.f295a);
    }

    public static synchronized AlicloudTrackerManager getInstance(Application application) {
        if (application == null) {
            return null;
        }
        if (a == null) {
            a = new AlicloudTrackerManager(application);
        }
        return a;
    }

    public AlicloudTracker getTracker(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            Log.e("AlicloudTrackerManager", "sdkId or sdkVersion is null");
            return null;
        }
        String str3 = str + str2;
        if (this.c.containsKey(str3)) {
            return this.c.get(str3);
        }
        AlicloudTracker alicloudTracker = new AlicloudTracker(this.f295a, str, str2);
        this.c.put(str3, alicloudTracker);
        return alicloudTracker;
    }

    public boolean registerCrashDefend(String str, String str2, int i, int i2, SDKMessageCallback sDKMessageCallback) {
        if (this.f296a == null) {
            return false;
        }
        com.alibaba.sdk.android.utils.crashdefend.c cVar = new com.alibaba.sdk.android.utils.crashdefend.c();
        cVar.f305a = str;
        cVar.f307b = str2;
        cVar.a = i;
        cVar.b = i2;
        return this.f296a.m147a(cVar, sDKMessageCallback);
    }

    public void unregisterCrashDefend(String str, String str2) {
        this.f296a.d(str, str2);
    }
}
