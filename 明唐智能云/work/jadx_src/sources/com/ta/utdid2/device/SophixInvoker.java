package com.ta.utdid2.device;

import android.app.Application;
import com.alibaba.sdk.android.utils.AMSDevReporter;
import com.taobao.sophix.SophixManager;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class SophixInvoker {
    private static final String TAG = "SophixInvoker";

    public static void invokeAlicloudReport(Application application) {
        HashMap map = new HashMap();
        map.put(AMSDevReporter.AMSSdkExtInfoKeyEnum.AMS_EXTINFO_KEY_VERSION.toString(), SophixManager.VERSION);
        AMSDevReporter.asyncReport(application, AMSDevReporter.AMSSdkTypeEnum.AMS_HOTFIX, map);
        com.taobao.sophix.e.d.a(TAG, "device is active.", new Object[0]);
    }
}
