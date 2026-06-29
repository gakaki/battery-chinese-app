package com.alibaba.sdk.android.logger.interceptor;

import com.alibaba.sdk.android.logger.ILogger;
import com.alibaba.sdk.android.logger.LogLevel;

/* JADX INFO: loaded from: classes.dex */
public class b implements c {
    private ILogger a;

    public b(ILogger iLogger) {
        this.a = iLogger;
    }

    @Override // com.alibaba.sdk.android.logger.interceptor.c
    public void a(InterceptorManager interceptorManager, int i, LogLevel logLevel, String str, String str2) {
        this.a.print(logLevel, str, str2);
    }
}
