package com.ali.ha.fulltrace;

import android.app.Application;
import com.ali.ha.fulltrace.dump.DumpManager;
import com.ali.ha.fulltrace.upload.UploadManager;
import com.aliyun.ams.emas.push.notification.f;
import com.taobao.android.tlog.protocol.Constants;
import com.taobao.tao.log.TLogConstant;
import com.umeng.analytics.pro.d;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class FulltraceLauncher {
    public static void init(final Application application, HashMap<String, String> map) {
        FTHeader.appVersion = map.get("appVersion");
        FTHeader.appBuild = map.get(Constants.KEY_APP_BUILD);
        FTHeader.appId = map.get(f.APP_ID);
        FTHeader.appKey = map.get("appKey");
        FTHeader.channel = map.get("channel");
        FTHeader.utdid = map.get("utdid");
        FTHeader.userId = map.get(TLogConstant.PERSIST_USER_ID);
        FTHeader.userNick = map.get("userNick");
        FTHeader.ttid = map.get(com.taobao.accs.common.Constants.KEY_TTID);
        FTHeader.apmVersion = map.get("apmVersion");
        FTHeader.brand = map.get("brand");
        FTHeader.deviceModel = map.get("deviceModel");
        FTHeader.clientIp = map.get("clientIp");
        FTHeader.os = map.get("os");
        FTHeader.osVersion = map.get("osVersion");
        FTHeader.processName = map.get("processName");
        FulltraceGlobal.instance().dumpHandler().post(new Runnable() { // from class: com.ali.ha.fulltrace.FulltraceLauncher.1
            @Override // java.lang.Runnable
            public void run() {
                HashMap<String, String> map2 = new HashMap<>();
                map2.put("appVersion", FTHeader.appVersion);
                map2.put(Constants.KEY_APP_BUILD, FTHeader.appBuild);
                map2.put(f.APP_ID, FTHeader.appId);
                map2.put("appKey", FTHeader.appKey);
                map2.put("channel", FTHeader.channel);
                map2.put("utdid", FTHeader.utdid);
                map2.put(TLogConstant.PERSIST_USER_ID, FTHeader.userId);
                map2.put("userNick", FTHeader.userNick);
                map2.put(com.taobao.accs.common.Constants.KEY_TTID, FTHeader.ttid);
                map2.put("apmVersion", FTHeader.apmVersion);
                map2.put(d.aw, FTHeader.session);
                map2.put("processName", FTHeader.processName);
                HashMap<String, String> map3 = new HashMap<>();
                map3.put("brand", FTHeader.brand);
                map3.put("deviceModel", FTHeader.deviceModel);
                map3.put("clientIp", FTHeader.clientIp);
                map3.put("os", FTHeader.os);
                map3.put("osVersion", FTHeader.osVersion);
                DumpManager.getInstance().initTraceLog(application, map2, map3);
                UploadManager.getInstance().init(application);
            }
        });
    }
}
