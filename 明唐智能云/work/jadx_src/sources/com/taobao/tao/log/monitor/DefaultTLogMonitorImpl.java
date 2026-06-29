package com.taobao.tao.log.monitor;

import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public class DefaultTLogMonitorImpl implements TLogMonitor {
    private static String TAG = "TLOG_MONITOR";

    @Override // com.taobao.tao.log.monitor.TLogMonitor
    public void stageInfo(String str, String str2, String str3) {
        Log.w(TAG, str + ":" + str2 + ":" + str3);
    }

    @Override // com.taobao.tao.log.monitor.TLogMonitor
    public void stageError(String str, String str2, String str3) {
        Log.e(TAG, str + ":" + str2 + ":" + str3);
    }

    @Override // com.taobao.tao.log.monitor.TLogMonitor
    public void stageError(String str, String str2, Throwable th) {
        Log.e(TAG, str + ":" + str2, th);
    }
}
