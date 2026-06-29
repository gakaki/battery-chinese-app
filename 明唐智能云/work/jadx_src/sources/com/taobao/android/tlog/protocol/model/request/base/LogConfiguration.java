package com.taobao.android.tlog.protocol.model.request.base;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class LogConfiguration {
    private Map<String, RollingFileAppender> appenders;
    private Boolean destroy;
    private Boolean enable;
    private Map<String, Logger> loggers;
}
