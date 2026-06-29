package com.alibaba.ha.adapter.service.crash;

import com.alibaba.ha.adapter.service.activity.ActivityNameManager;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CrashActivityCallBack implements JavaCrashListener {
    public final String activityNameKey = "_controller";
    public final String activityListKey = "_controllers";

    @Override // com.alibaba.ha.adapter.service.crash.JavaCrashListener
    public Map<String, Object> onCrashCaught(Thread thread, Throwable th) {
        String lastActivity = ActivityNameManager.getInstance().getLastActivity();
        String activityList = ActivityNameManager.getInstance().getActivityList();
        HashMap map = new HashMap();
        if (lastActivity != null) {
            map.put("_controller", lastActivity);
        }
        if (activityList != null) {
            map.put("_controllers", activityList);
        }
        return map;
    }
}
