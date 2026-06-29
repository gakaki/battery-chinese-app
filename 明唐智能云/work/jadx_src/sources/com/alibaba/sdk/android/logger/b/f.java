package com.alibaba.sdk.android.logger.b;

import com.alibaba.sdk.android.logger.ILog;
import com.alibaba.sdk.android.logger.LogLevel;
import com.alibaba.sdk.android.logger.interceptor.InterceptorManager;

/* JADX INFO: loaded from: classes.dex */
public class f implements ILog {
    private String a;
    private InterceptorManager b;

    public f(String str, InterceptorManager interceptorManager) {
        this.a = str;
        this.b = interceptorManager;
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void d(String str) {
        d(str);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void d(Object... objArr) {
        this.b.a(LogLevel.DEBUG, this.a, objArr);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void e(String str) {
        e(str);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void e(String str, Throwable th) {
        e(str, th);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void e(Object... objArr) {
        this.b.a(LogLevel.ERROR, this.a, objArr);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void i(String str) {
        i(str);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void i(Object... objArr) {
        this.b.a(LogLevel.INFO, this.a, objArr);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void w(String str) {
        w(str);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void w(String str, Throwable th) {
        w(str, th);
    }

    @Override // com.alibaba.sdk.android.logger.ILog
    public void w(Object... objArr) {
        this.b.a(LogLevel.WARN, this.a, objArr);
    }
}
