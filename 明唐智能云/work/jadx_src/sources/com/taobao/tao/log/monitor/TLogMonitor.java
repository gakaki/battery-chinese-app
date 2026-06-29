package com.taobao.tao.log.monitor;

/* JADX INFO: loaded from: classes2.dex */
public interface TLogMonitor {
    void stageError(String str, String str2, String str3);

    void stageError(String str, String str2, Throwable th);

    void stageInfo(String str, String str2, String str3);
}
