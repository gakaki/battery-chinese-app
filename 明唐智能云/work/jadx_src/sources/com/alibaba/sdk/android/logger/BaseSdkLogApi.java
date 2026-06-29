package com.alibaba.sdk.android.logger;

import com.alibaba.sdk.android.logger.a.a;
import com.alibaba.sdk.android.logger.b.b;
import com.alibaba.sdk.android.logger.b.c;
import com.alibaba.sdk.android.logger.b.e;
import com.alibaba.sdk.android.logger.b.f;
import com.alibaba.sdk.android.logger.b.g;
import com.alibaba.sdk.android.logger.b.h;
import com.alibaba.sdk.android.logger.interceptor.InterceptorManager;

/* JADX INFO: loaded from: classes.dex */
public class BaseSdkLogApi {
    private g a;
    private InterceptorManager d;
    private a c = new a();
    private b e = new b();
    private e b = new e(this.e);

    public BaseSdkLogApi(String str, boolean z) {
        this.a = new g(str);
        InterceptorManager interceptorManager = new InterceptorManager(new com.alibaba.sdk.android.logger.interceptor.a(new h(this.c)), new com.alibaba.sdk.android.logger.interceptor.b(this.b));
        this.d = interceptorManager;
        interceptorManager.a(new c(this.b));
        if (z) {
            this.e.a(LogLevel.DEBUG);
            this.d.a(new com.alibaba.sdk.android.logger.b.a());
        }
    }

    public void addILogger(ILogger iLogger) {
        this.b.b(iLogger);
    }

    public <T> void addObjectFormat(Class<T> cls, IObjectLogFormat<T> iObjectLogFormat) {
        this.c.a(cls, iObjectLogFormat);
    }

    public void enable(boolean z) {
        this.e.a(z);
    }

    public LogBuilder getLogBuilder(Object obj) {
        return new LogBuilder(this.d, obj, this.a);
    }

    public ILog getLogger(Object obj) {
        return new f(this.a.a(obj), this.d);
    }

    public void removeILogger(ILogger iLogger) {
        this.b.c(iLogger);
    }

    public void setILogger(ILogger iLogger) {
        this.b.a(iLogger);
    }

    public void setLevel(LogLevel logLevel) {
        this.e.a(logLevel);
    }
}
