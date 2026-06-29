package com.taobao.accs.utl;

import com.alibaba.sdk.android.logger.BaseSdkLogApi;
import com.alibaba.sdk.android.logger.ILog;
import com.alibaba.sdk.android.logger.ILogger;
import com.alibaba.sdk.android.logger.LogLevel;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class AccsLogger {

    /* JADX INFO: compiled from: Taobao */
    private static class a {
        private static final BaseSdkLogApi a = new BaseSdkLogApi("EMASNAccs", false);

        private a() {
        }
    }

    public static void enable(boolean z) {
        a.a.enable(z);
    }

    public static void setLevel(LogLevel logLevel) {
        a.a.setLevel(logLevel);
    }

    public static void setILogger(ILogger iLogger) {
        a.a.setILogger(iLogger);
    }

    public static void addILogger(ILogger iLogger) {
        a.a.addILogger(iLogger);
    }

    public static void removeILogger(ILogger iLogger) {
        a.a.removeILogger(iLogger);
    }

    public static ILog getLogger(Object obj) {
        return a.a.getLogger(obj);
    }
}
