package com.alibaba.ha.adapter.plugin;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.ha.adapter.AliHaAdapter;
import com.alibaba.ha.adapter.Plugin;
import com.alibaba.ha.protocol.AliHaParam;
import com.alibaba.ha.protocol.AliHaPlugin;
import com.alibaba.sdk.android.networkmonitor.NetworkMonitorManager;

/* JADX INFO: loaded from: classes.dex */
public class NetworkMonitorPlugin implements AliHaPlugin {
    public String mRsaPublishKey;

    @Override // com.alibaba.ha.protocol.AliHaPlugin
    public String getName() {
        return Plugin.networkmonitor.name();
    }

    public void setRsaPublishKey(String str) {
        this.mRsaPublishKey = str;
    }

    @Override // com.alibaba.ha.protocol.AliHaPlugin
    public void start(AliHaParam aliHaParam) {
        Context context = aliHaParam.context;
        String str = aliHaParam.appId;
        String str2 = aliHaParam.appKey;
        String str3 = aliHaParam.appVersion;
        String str4 = aliHaParam.channel;
        String str5 = aliHaParam.userNick;
        if (context == null || str == null || str2 == null || str3 == null || TextUtils.isEmpty(this.mRsaPublishKey)) {
            Log.w(AliHaAdapter.TAG, "param is unlegal, networkmonitor plugin start failure ");
            return;
        }
        try {
            NetworkMonitorManager.getInstance().init(context.getApplicationContext(), str, str2, str3, str4, str5, this.mRsaPublishKey);
        } catch (Throwable th) {
            Log.w(AliHaAdapter.TAG, "init networkmonitor failed. ", th);
        }
    }
}
