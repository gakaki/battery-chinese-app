package com.taobao.monitor.impl.logger;

/* JADX INFO: loaded from: classes2.dex */
public class DataLoggerUtils {
    private static IDataLogger dataLogger;

    public static void log(String str, Object... objArr) {
        IDataLogger iDataLogger = dataLogger;
        if (iDataLogger != null) {
            iDataLogger.log(str, objArr);
        }
    }

    public static void setDataLogger(IDataLogger iDataLogger) {
        dataLogger = iDataLogger;
    }
}
