package com.alibaba.ha.adapter.service.watch;

import com.alibaba.ha.adapter.service.activity.ActivityNameManager;
import com.xiaomi.mipush.sdk.Constants;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class WatchActivityPathCallBack implements WatchListener {
    @Override // com.alibaba.ha.adapter.service.watch.WatchListener
    public Map<String, String> onListener(Map<String, Object> map) {
        return null;
    }

    @Override // com.alibaba.ha.adapter.service.watch.WatchListener
    public void onWatch(Map<String, Object> map) {
    }

    @Override // com.alibaba.ha.adapter.service.watch.WatchListener
    public Map<String, String> onCatch() {
        String activityList = ActivityNameManager.getInstance().getActivityList();
        HashMap map = new HashMap();
        try {
            if (activityList != null) {
                map.put("_controller_path", activityList);
            } else {
                map.put("_controller_path", Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return map;
    }
}
